package micro.vn.order_service.controller;

import jakarta.validation.Valid;
import micro.vn.order_service.clients.ProductClient;
import micro.vn.order_service.dto.client.request.ProductFilter;
import micro.vn.order_service.dto.request.CreateOrderRequest;
import micro.vn.order_service.dto.response.BaseResponse;
import micro.vn.order_service.dto.response.OrderResponse;
import micro.vn.order_service.dto.response.ProductVariantResponse;
import micro.vn.order_service.service.impl.OrderServiceImpl;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/v1/orders")
public class OrderController {
    private final OrderServiceImpl orderService;
    private final ProductClient productClient;

    public OrderController(OrderServiceImpl orderService, ProductClient productClient) {
        this.orderService = orderService;
        this.productClient = productClient;
    }

    @PostMapping
    public BaseResponse<OrderResponse> createOrder(
            @Valid @RequestBody CreateOrderRequest request) {
        return BaseResponse.ofCreated(orderService.createOrder(request));
    }

    @PostMapping("/products/search")
    public BaseResponse<List<ProductVariantResponse>> searchProducts(
            @Valid @RequestBody ProductFilter productFilter) {
        return BaseResponse.ofSuccess(productClient.getProductsByIds(productFilter));
    }
}
