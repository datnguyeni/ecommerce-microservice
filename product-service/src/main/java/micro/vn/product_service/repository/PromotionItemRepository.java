package micro.vn.product_service.repository;

import micro.vn.product_service.entity.PromotionItem;

import java.util.List;
import java.util.Optional;

public interface PromotionItemRepository extends BaseRepository<PromotionItem> {

    Optional<PromotionItem> findByPromotion_IdAndProductVariant_IdAndDeletedFalse(
            String promotionId, String productVariantId);

    List<PromotionItem> findAllByPromotion_IdAndDeletedFalse(String promotionId);

    List<PromotionItem> findAllByProductVariant_IdAndDeletedFalse(String productVariantId);
}
