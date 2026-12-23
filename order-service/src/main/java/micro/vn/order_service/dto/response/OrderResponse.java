package micro.vn.order_service.dto.response;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.List;

public record OrderResponse(
        String id,
        String orderNumber,
        String accountId,
        String status,
        BigDecimal subtotal,
        BigDecimal discountTotal,
        BigDecimal shippingFee,
        BigDecimal grandTotal,
        String currency,
        String note,
        Instant placedAt,
        List<Item> items,
        Address address
) {
    public record Item(
            String productVariantId,
            String productVersionId,
            String variantVersionId,
            String productName,
            String variantName,
            String sku,
            Integer quantity,
            BigDecimal unitPrice,
            BigDecimal discountAmount,
            BigDecimal lineTotal
    ) {
    }

    public record Address(
            String recipientName,
            String phone,
            String country,
            String province,
            String district,
            String ward,
            String addressLine,
            String postalCode
    ) {
    }
}
