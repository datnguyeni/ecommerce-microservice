package micro.vn.product_service.repository;

import micro.vn.product_service.entity.Promotion;

import java.util.List;

public interface PromotionRepository extends BaseRepository<Promotion> {

    List<Promotion> findAllByPromotionTypeAndStatusAndDeletedFalse(
            String promotionType, String status);

    List<Promotion> findAllByStatusAndDeletedFalse(String status);
}
