import '../models/order/order.dart';
import '../models/order/shipping_address.dart';
import '../models/api/paginated_response.dart';

/// 订单仓库
abstract class OrderRepository {
  /// 创建订单
  Future<Order> createOrder({
    required List<String> cartItemIds,
    required String shippingAddressId,
    String? remark,
  });

  /// 获取订单列表
  Future<PaginatedResponse<Order>> getOrders({
    OrderStatus? status,
    int page = 1,
    int pageSize = 20,
  });

  /// 获取订单详情
  Future<Order> getOrderDetail(String orderId);

  /// 取消订单
  Future<void> cancelOrder(String orderId, String? reason);

  /// 确认收货
  Future<void> confirmOrder(String orderId);

  /// 申请退款
  Future<void> requestRefund(String orderId, String reason);

  /// 删除订单
  Future<void> deleteOrder(String orderId);

  /// 获取收货地址列表
  Future<List<ShippingAddress>> getAddresses();

  /// 添加收货地址
  Future<ShippingAddress> addAddress(ShippingAddress address);

  /// 更新收货地址
  Future<ShippingAddress> updateAddress(ShippingAddress address);

  /// 删除收货地址
  Future<void> deleteAddress(String addressId);

  /// 设置默认地址
  Future<void> setDefaultAddress(String addressId);
}
