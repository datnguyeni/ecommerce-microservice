package micro.vn.product_service.repository;

import micro.vn.product_service.entity.Category;

import java.util.List;
import java.util.Optional;

public interface CategoryRepository extends BaseRepository<Category> {

    Optional<Category> findBySlugAndDeletedFalse(String slug);

    List<Category> findAllByParent_IdAndDeletedFalse(String parentId);
}
