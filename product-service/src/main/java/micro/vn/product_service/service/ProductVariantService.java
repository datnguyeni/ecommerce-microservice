package micro.vn.product_service.service;

import micro.vn.product_service.dto.response.ProductVariantResponse;

import java.util.List;

public interface ProductVariantService {

    List<ProductVariantResponse> search(List<String> variantIds);

}
