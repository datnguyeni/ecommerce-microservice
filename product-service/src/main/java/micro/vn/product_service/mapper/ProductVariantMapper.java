package micro.vn.product_service.mapper;

import micro.vn.product_service.dto.response.ProductVariantResponse;
import micro.vn.product_service.entity.ProductVersion;
import micro.vn.product_service.entity.ProductVariant;
import micro.vn.product_service.entity.VariantAttribute;
import micro.vn.product_service.entity.VariantVersion;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring")
public interface ProductVariantMapper {
    @Mapping(target = "quantity", expression = "java(variant.getInventory() == null || variant.getInventory().isDeleted() ? 0 : variant.getInventory().getQuantityOnHand() - variant.getInventory().getQuantityReserved())")
    @Mapping(target = "productVersions", source = "product.versions")
    ProductVariantResponse toResponse(ProductVariant variant);

    ProductVariantResponse.ProductVersionResponse toResponse(ProductVersion version);

    @Mapping(target = "attributes", source = "attributes")
    ProductVariantResponse.VariantVersionResponse toResponse(VariantVersion version);

    ProductVariantResponse.AttributeResponse toResponse(VariantAttribute attribute);
}
