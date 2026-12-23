package micro.vn.product_service.service.Impl;

import lombok.RequiredArgsConstructor;
import micro.vn.product_service.dto.response.ProductVariantResponse;
import micro.vn.product_service.mapper.ProductVariantMapper;
import micro.vn.product_service.repository.ProductVariantRepository;
import micro.vn.product_service.service.ProductVariantService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ProductVariantServiceImpl implements ProductVariantService {

    private final ProductVariantRepository productVariantRepository;
    private final ProductVariantMapper productVariantMapper;


    @Override
    @Transactional(readOnly = true)
    public List<ProductVariantResponse> search(List<String> variantIds) {
        if (variantIds == null || variantIds.isEmpty()) {
            return List.of();
        }

        return productVariantRepository.findByIdInAndDeletedFalse(variantIds).stream()
                .map(productVariantMapper::toResponse)
                .toList();
    }
}
