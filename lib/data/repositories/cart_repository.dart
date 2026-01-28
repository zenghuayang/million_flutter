import '../models/product/product.dart';

/// 购物车项模型
class CartItem {
  /// 购物车项ID
  final String id;

  /// 产品
  final Product product;

  /// 数量
  int quantity;

  /// 是否选中
  bool isSelected;

  CartItem({
    required this.id,
    required this.product,
    required this.quantity,
    this.isSelected = false,
  });

  /// 小计
  double get subtotal => product.price * quantity;

  /// 从JSON创建
  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] as String? ?? '',
      product: Product.fromJson(json['product'] as Map<String, dynamic>),
      quantity: json['quantity'] as int? ?? 1,
      isSelected: json['isSelected'] as bool? ?? json['is_selected'] as bool? ?? false,
    );
  }

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'product': product.toJson(),
      'quantity': quantity,
      'isSelected': isSelected,
    };
  }

  /// 复制并修改
  CartItem copyWith({
    String? id,
    Product? product,
    int? quantity,
    bool? isSelected,
  }) {
    return CartItem(
      id: id ?? this.id,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}

/// 购物车仓库
abstract class CartRepository {
  /// 获取购物车列表
  Future<List<CartItem>> getCartItems();

  /// 添加到购物车
  Future<CartItem> addToCart(String productId, {int quantity = 1});

  /// 从购物车移除
  Future<void> removeFromCart(String cartItemId);

  /// 更新购物车项数量
  Future<CartItem> updateQuantity(String cartItemId, int quantity);

  /// 设置选中状态
  Future<void> setSelected(String cartItemId, bool selected);

  /// 全选/取消全选
  Future<void> setAllSelected(bool selected);

  /// 清空购物车
  Future<void> clearCart();

  /// 获取购物车数量
  Future<int> getCartCount();

  /// 获取选中的购物车项
  Future<List<CartItem>> getSelectedItems();
}
