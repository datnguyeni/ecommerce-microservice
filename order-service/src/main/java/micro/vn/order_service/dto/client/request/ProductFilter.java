package micro.vn.order_service.dto.client.request;

import lombok.Getter;
import lombok.Setter;
import jakarta.validation.constraints.NotEmpty;

import java.util.List;

@Getter
@Setter
public class ProductFilter {
    @NotEmpty
    private List<String> ids;

}
