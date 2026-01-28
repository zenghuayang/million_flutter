/// 购物车本地数据源
/// 用于本地缓存购物车数据
abstract class CartLocalDataSource {
  /// 保存购物车数据
  Future<void> saveCartItems(List<Map<String, dynamic>> items);

  /// 获取购物车数据
  Future<List<Map<String, dynamic>>> getCartItems();

  /// 添加购物车项
  Future<void> addCartItem(Map<String, dynamic> item);

  /// 更新购物车项
  Future<void> updateCartItem(String productId, Map<String, dynamic> item);

  /// 删除购物车项
  Future<void> removeCartItem(String productId);

  /// 清空购物车
  Future<void> clearCart();

  /// 获取购物车数量
  Future<int> getCartCount();
}
