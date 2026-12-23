package micro.vn.order_service.clients;

import micro.vn.order_service.dto.client.request.ProductFilter;
import micro.vn.order_service.dto.response.ProductVariantResponse;

import java.util.List;

public interface ProductClient {

    List<ProductVariantResponse> getProductsByIds(ProductFilter productFilter);

}
