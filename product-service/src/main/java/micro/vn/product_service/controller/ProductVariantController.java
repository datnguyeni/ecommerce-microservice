package micro.vn.product_service.controller;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import micro.vn.product_service.dto.request.ProductVariantFilter;
import micro.vn.product_service.dto.response.BaseResponse;
import micro.vn.product_service.dto.response.ProductVariantResponse;
import micro.vn.product_service.service.ProductVariantService;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequiredArgsConstructor
@RequestMapping("/v1/products")
public class ProductVariantController {
    private final ProductVariantService productVariantService;

    @PostMapping("/search")
    public BaseResponse<List<ProductVariantResponse>> search(
            @Valid @RequestBody ProductVariantFilter productFilter) {
        return BaseResponse.ofSuccess(productVariantService.search(productFilter.getIds()));
    }
}
