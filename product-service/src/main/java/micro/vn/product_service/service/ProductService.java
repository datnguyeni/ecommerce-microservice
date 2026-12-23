package micro.vn.product_service.service;

import micro.vn.product_service.dto.request.ProductVariantFilter;
import micro.vn.product_service.entity.Product;

import java.util.List;

public interface ProductService {

    List<Product> search(ProductVariantFilter productFilter);

}
