package micro.vn.product_service.dto.response;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.List;

public record ProductVariantResponse(
        String id,
        String name,
        String sku,
        String status,
        Integer quantity,
        List<ProductVersionResponse> productVersions,
        List<VariantVersionResponse> versions
) {
    public record ProductVersionResponse(
            String id,
            Integer versionNumber,
            String name,
            String status,
            Instant effectiveFrom,
            Instant effectiveUntil
    ) {
    }

    public record VariantVersionResponse(
            String id,
            Integer versionNumber,
            BigDecimal price,
            String currency,
            String status,
            Instant effectiveFrom,
            Instant effectiveUntil,
            List<AttributeResponse> attributes
    ) {
    }

    public record AttributeResponse(String attributeName, String attributeValue) {
    }
}
