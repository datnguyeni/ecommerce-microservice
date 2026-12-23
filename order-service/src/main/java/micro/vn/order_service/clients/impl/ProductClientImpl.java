package micro.vn.order_service.clients.impl;

import micro.vn.order_service.clients.ProductClient;
import micro.vn.order_service.dto.client.request.ProductFilter;
import micro.vn.order_service.dto.response.BaseResponse;
import micro.vn.order_service.dto.response.ProductVariantResponse;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.stereotype.Component;
import org.springframework.web.reactive.function.client.WebClient;

import java.util.List;

@Component
public class ProductClientImpl implements ProductClient {
    private static final ParameterizedTypeReference<BaseResponse<List<ProductVariantResponse>>> RESPONSE_TYPE =
            new ParameterizedTypeReference<>() { };

    private final WebClient webClient; // blocking / non-blocking

    public ProductClientImpl(
            WebClient.Builder webClientBuilder,
            @Value("${services.product.url:http://localhost:8082}") String productServiceUrl) {
        this.webClient = webClientBuilder.baseUrl(productServiceUrl).build();
    }

    @Override
    public List<ProductVariantResponse> getProductsByIds(ProductFilter productFilter) {
        BaseResponse<List<ProductVariantResponse>> response = webClient.post()
                .uri("/v1/products/search")
                .bodyValue(productFilter)// parameter
                .retrieve()  // goi
                .bodyToMono(RESPONSE_TYPE) // convert ve dinh dang
                .block();
        return response == null || response.getData() == null ? List.of() : response.getData();
    }
}
