package micro.vn.product_service.repository;

import micro.vn.product_service.entity.VariantAttribute;

import java.util.List;
import java.util.Optional;

public interface VariantAttributeRepository extends BaseRepository<VariantAttribute> {

    List<VariantAttribute> findAllByVariantVersion_IdAndDeletedFalse(String variantVersionId);

    Optional<VariantAttribute> findByVariantVersion_IdAndAttributeNameAndDeletedFalse(
            String variantVersionId, String attributeName);
}
