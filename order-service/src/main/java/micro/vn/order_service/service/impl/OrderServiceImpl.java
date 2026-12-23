package micro.vn.order_service.service.impl;

import micro.vn.order_service.clients.ProductClient;
import micro.vn.order_service.dto.client.request.ProductFilter;
import micro.vn.order_service.dto.request.CreateOrderRequest;
import micro.vn.order_service.dto.response.OrderResponse;
import micro.vn.order_service.dto.response.ProductVariantResponse;
import micro.vn.order_service.entity.OrderAddresses;
import micro.vn.order_service.entity.OrderItems;
import micro.vn.order_service.entity.OrderStatusHistories;
import micro.vn.order_service.entity.Orders;
import micro.vn.order_service.exception.AppException;
import micro.vn.order_service.exception.ErrorCode;
import micro.vn.order_service.mapper.OrderMapper;
import micro.vn.order_service.repository.OrdersRepository;
import micro.vn.order_service.service.OrderService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.Instant;
import java.time.ZoneOffset;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

@Service
public class OrderServiceImpl implements OrderService {
    private static final String PENDING = "PENDING";
    private static final DateTimeFormatter ORDER_NUMBER_TIME =
            DateTimeFormatter.ofPattern("yyyyMMddHHmmss").withZone(ZoneOffset.UTC);

    private final OrdersRepository ordersRepository;
    private final OrderMapper orderMapper;
    private final ProductClient productClient;

    public OrderServiceImpl(OrdersRepository ordersRepository, OrderMapper orderMapper,
                            ProductClient productClient) {
        this.ordersRepository = ordersRepository;
        this.orderMapper = orderMapper;
        this.productClient = productClient;
    }

    @Override
    @Transactional
    public OrderResponse createOrder(CreateOrderRequest request) {
        // Bước 1: lấy các productVariantId (loại ID trùng để gọi Product Service một lần).
        List<String> productVariantIds = request.items().stream()
                .map(CreateOrderRequest.Item::productVariantId)
                .distinct()
                .toList();

        // Bước 2: lấy thông tin variant từ Product Service và kiểm tra tồn tại/tồn kho.
        ProductFilter productFilter = new ProductFilter();
        productFilter.setIds(productVariantIds);

        Map<String, ProductVariantResponse> productsById = new HashMap<>();
        productClient.getProductsByIds(productFilter)
                .forEach(product -> productsById.put(product.id(), product));

        Map<String, Integer> requestedQuantityById = new HashMap<>();
        for (CreateOrderRequest.Item item : request.items()) {
            requestedQuantityById.merge(item.productVariantId(), item.quantity(), Integer::sum);
        }

        for (String productVariantId : productVariantIds) {
            ProductVariantResponse product = productsById.get(productVariantId);
            if (product == null) {
                throw new AppException(ErrorCode.PRODUCT_VARIANT_NOT_FOUND,
                        "Không tìm thấy productVariantId: " + productVariantId);
            }
            if (!"ACTIVE".equals(product.status())) {
                throw new AppException(ErrorCode.PRODUCT_VARIANT_UNAVAILABLE,
                        "Biến thể sản phẩm không hoạt động: " + productVariantId);
            }

            int availableQuantity = product.quantity() == null ? 0 : product.quantity();
            if (requestedQuantityById.get(productVariantId) > availableQuantity) {
                throw new AppException(ErrorCode.INSUFFICIENT_STOCK,
                        "Số lượng tồn kho không đủ cho productVariantId: " + productVariantId);
            }
        }

        // Bước 3: lấy version/giá hiện hành, tính tiền và tạo order snapshot.
        Orders order = new Orders();
        order.setAccountId(request.accountId());
        order.setOrderNumber("ORD-" + ORDER_NUMBER_TIME.format(Instant.now()) + "-"
                + UUID.randomUUID().toString().substring(0, 8).toUpperCase());
        order.setStatus(PENDING);
        order.setNote(request.note());
        order.setPlacedAt(Instant.now());

        BigDecimal subtotal = BigDecimal.ZERO;
        BigDecimal discountTotal = BigDecimal.ZERO;
        String orderCurrency = null;
        Instant now = Instant.now();

        for (CreateOrderRequest.Item item : request.items()) {
            ProductVariantResponse product = productsById.get(item.productVariantId());

            ProductVariantResponse.ProductVersionResponse productVersion = product.productVersions() == null
                    ? null
                    : product.productVersions().stream()
                    .filter(version -> isActiveAt(version.status(), version.effectiveFrom(),
                            version.effectiveUntil(), now))
                    .max(Comparator.comparing(ProductVariantResponse.ProductVersionResponse::versionNumber))
                    .orElse(null);

            ProductVariantResponse.VariantVersionResponse variantVersion = product.versions() == null
                    ? null
                    : product.versions().stream()
                    .filter(version -> isActiveAt(version.status(), version.effectiveFrom(),
                            version.effectiveUntil(), now))
                    .max(Comparator.comparing(ProductVariantResponse.VariantVersionResponse::versionNumber))
                    .orElse(null);

            if (productVersion == null || variantVersion == null || variantVersion.price() == null) {
                throw new AppException(ErrorCode.PRODUCT_VARIANT_UNAVAILABLE,
                        "Không tìm thấy product/variant version đang hoạt động: " + item.productVariantId());
            }

            if (orderCurrency == null) {
                orderCurrency = variantVersion.currency();
            } else if (!orderCurrency.equals(variantVersion.currency())) {
                throw new AppException(ErrorCode.INVALID_REQUEST,
                        "Các sản phẩm trong cùng order phải cùng currency");
            }

            BigDecimal itemSubtotal = variantVersion.price().multiply(BigDecimal.valueOf(item.quantity()));
            BigDecimal discount = item.discountAmount() == null ? BigDecimal.ZERO : item.discountAmount();
            if (discount.compareTo(itemSubtotal) > 0) {
                throw new AppException(ErrorCode.INVALID_REQUEST,
                        "discountAmount không được lớn hơn thành tiền của dòng hàng");
            }

            OrderItems orderItem = orderMapper.toEntity(product, productVersion, variantVersion, item);
            orderItem.setOrder(order);
            orderItem.setDiscountAmount(discount);
            orderItem.setLineTotal(itemSubtotal.subtract(discount));
            order.getItems().add(orderItem);

            subtotal = subtotal.add(itemSubtotal);
            discountTotal = discountTotal.add(discount);
        }

        BigDecimal shippingFee = request.shippingFee() == null ? BigDecimal.ZERO : request.shippingFee();
        order.setCurrency(orderCurrency == null ? "VND" : orderCurrency);
        order.setSubtotal(subtotal);
        order.setDiscountTotal(discountTotal);
        order.setShippingFee(shippingFee);
        order.setGrandTotal(subtotal.subtract(discountTotal).add(shippingFee));

        OrderAddresses address = orderMapper.toEntity(request.address());
        address.setOrder(order);
        order.setAddress(address);

        OrderStatusHistories history = new OrderStatusHistories();
        history.setOrder(order);
        history.setToStatus(PENDING);
        history.setReason("Order created");
        order.setStatusHistories(new ArrayList<>());
        order.getStatusHistories().add(history);

        return orderMapper.toResponse(ordersRepository.save(order));
    }

    private boolean isActiveAt(String status, Instant effectiveFrom, Instant effectiveUntil, Instant now) {
        return "ACTIVE".equals(status)
                && (effectiveFrom == null || !effectiveFrom.isAfter(now))
                && (effectiveUntil == null || effectiveUntil.isAfter(now));
    }
}
