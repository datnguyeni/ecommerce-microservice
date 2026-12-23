package micro.vn.product_service.repository;

import micro.vn.product_service.entity.ProductVariant;

import java.util.List;
import java.util.Optional;

public interface ProductVariantRepository extends BaseRepository<ProductVariant> {

    Optional<ProductVariant> findBySkuAndDeletedFalse(String sku);

    Optional<ProductVariant> findByBarcodeAndDeletedFalse(String barcode);

   // List<ProductVariant> findAllByProduct_IdAndDeletedFalse(String productId);

    List<ProductVariant> findAllByStatusAndDeletedFalse(String status);

    //
    List<ProductVariant> findByIdInAndDeletedFalse(
            List<String> ids
    );

}
