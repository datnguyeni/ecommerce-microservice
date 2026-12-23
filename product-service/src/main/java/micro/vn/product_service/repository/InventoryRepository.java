package micro.vn.product_service.repository;

import micro.vn.product_service.entity.Inventory;

import java.util.Optional;

public interface InventoryRepository extends BaseRepository<Inventory> {

    Optional<Inventory> findByProductVariant_IdAndDeletedFalse(String productVariantId);
}
