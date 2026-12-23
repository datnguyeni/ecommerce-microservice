package micro.vn.order_service.mapper;

import micro.vn.order_service.dto.request.CreateOrderRequest;
import micro.vn.order_service.dto.response.OrderResponse;
import micro.vn.order_service.dto.response.ProductVariantResponse;
import micro.vn.order_service.entity.OrderAddresses;
import micro.vn.order_service.entity.OrderItems;
import micro.vn.order_service.entity.Orders;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring")
public interface OrderMapper {
    @Mapping(target = "id", ignore = true)
    @Mapping(target = "order", ignore = true)
    @Mapping(target = "lineTotal", ignore = true)
    @Mapping(target = "productVariantId", source = "product.id")
    @Mapping(target = "productVersionId", source = "productVersion.id")
    @Mapping(target = "variantVersionId", source = "variantVersion.id")
    @Mapping(target = "productName", source = "productVersion.name")
    @Mapping(target = "variantName", source = "product.name")
    @Mapping(target = "sku", source = "product.sku")
    @Mapping(target = "quantity", source = "item.quantity")
    @Mapping(target = "unitPrice", source = "variantVersion.price")
    @Mapping(target = "discountAmount", source = "item.discountAmount",
            defaultExpression = "java(java.math.BigDecimal.ZERO)")
    OrderItems toEntity(ProductVariantResponse product,
                        ProductVariantResponse.ProductVersionResponse productVersion,
                        ProductVariantResponse.VariantVersionResponse variantVersion,
                        CreateOrderRequest.Item item);

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "order", ignore = true)
    @Mapping(target = "country", source = "country", defaultValue = "Vietnam")
    OrderAddresses toEntity(CreateOrderRequest.Address address);

    OrderResponse toResponse(Orders order);

    OrderResponse.Item toResponse(OrderItems item);

    OrderResponse.Address toResponse(OrderAddresses address);
}
