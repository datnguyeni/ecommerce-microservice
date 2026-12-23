package micro.vn.product_service.repository;

import micro.vn.product_service.entity.ProductVersion;

import java.util.List;
import java.util.Optional;

public interface ProductVersionRepository extends BaseRepository<ProductVersion> {

    Optional<ProductVersion> findByProduct_IdAndVersionNumberAndDeletedFalse(
            String productId, Integer versionNumber);

    List<ProductVersion> findAllByProduct_IdAndDeletedFalse(String productId);
}
