package micro.vn.product_service.repository;

import micro.vn.product_service.entity.Product;
import micro.vn.product_service.entity.ProductVariant;

import java.util.List;
import java.util.Optional;

public interface ProductRepository extends BaseRepository<Product> {

    Optional<Product> findBySlugAndDeletedFalse(String slug);

    List<Product> findAllByCategory_IdAndDeletedFalse(String categoryId);

    List<Product> findAllByStatusAndDeletedFalse(String status);

    //List<Product> findAllByCategory_IdAndStatusAndDeletedFalse(String categoryId, String status);


}
