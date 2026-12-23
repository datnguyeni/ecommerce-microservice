package micro.vn.product_service.service.Impl;

import micro.vn.product_service.dto.request.ProductVariantFilter;
import micro.vn.product_service.entity.Product;
import micro.vn.product_service.repository.ProductRepository;
import micro.vn.product_service.service.ProductService;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ProductServiceImpl implements ProductService {


    private final ProductRepository productRepository;

    public ProductServiceImpl(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }


    @Override
    public List<Product> search(ProductVariantFilter productFilter) {
        return List.of();
    }
}
