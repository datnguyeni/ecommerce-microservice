package micro.vn.order_service.service;

import micro.vn.order_service.dto.request.CreateOrderRequest;
import micro.vn.order_service.dto.response.OrderResponse;

public interface OrderService {

    public OrderResponse createOrder(CreateOrderRequest request);
}
