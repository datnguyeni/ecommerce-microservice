package micro.vn.order_service.dto.request;

import jakarta.validation.Valid;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

import java.math.BigDecimal;
import java.util.List;

public record CreateOrderRequest(
        @NotBlank @Size(max = 36) String accountId,
        @NotEmpty List<@Valid Item> items,
        @NotNull @Valid Address address,
        @Size(max = 1000) String note,
        @DecimalMin("0.00") BigDecimal shippingFee
) {
    public record Item(
            @NotBlank @Size(max = 36) String productVariantId,
            @NotNull @Min(1) Integer quantity,
            @DecimalMin("0.00") BigDecimal discountAmount
    ) {
    }

    public record Address(
            @NotBlank @Size(max = 150) String recipientName,
            @NotBlank @Size(max = 30) String phone,
            @Size(max = 100) String country,
            @NotBlank @Size(max = 150) String province,
            @NotBlank @Size(max = 150) String district,
            @Size(max = 150) String ward,
            @NotBlank @Size(max = 500) String addressLine,
            @Size(max = 20) String postalCode
    ) {
    }
}
