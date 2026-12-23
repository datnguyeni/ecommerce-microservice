package micro.vn.product_service.repository;

import micro.vn.product_service.entity.VariantVersion;

import java.util.List;
import java.util.Optional;

public interface VariantVersionRepository extends BaseRepository<VariantVersion> {

    Optional<VariantVersion> findByProductVariant_IdAndVersionNumberAndDeletedFalse(
            String productVariantId, Integer versionNumber);

    List<VariantVersion> findAllByProductVariant_IdAndDeletedFalse(String productVariantId);
}
