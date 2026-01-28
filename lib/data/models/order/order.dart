import 'shipping_address.dart';

/// 订单状态枚举
enum OrderStatus {
  /// 待付款
  pending,

  /// 待发货
  processing,

  /// 待收货
  shipped,

  /// 已完成
  completed,

  /// 已取消
  cancelled,

  /// 退款中
  refunding,

  /// 已退款
  refunded,
}

/// 订单模型
class Order {
  /// 订单ID
  final String id;

  /// 订单号
  final String orderNo;

  /// 用户ID
  final String userId;

  /// 收货地址
  final ShippingAddress? address;

  /// 订单项列表
  final List<OrderItem> items;

  /// 商品总数
  final int totalQuantity;

  /// 商品总价
  final double subtotal;

  /// 运费
  final double shippingFee;

  /// 优惠金额
  final double discount;

  /// 实付金额
  final double totalAmount;

  /// 订单状态
  final OrderStatus status;

  /// 备注
  final String? remark;

  /// 支付时间
  final DateTime? paidAt;

  /// 发货时间
  final DateTime? shippedAt;

  /// 完成时间
  final DateTime? completedAt;

  /// 创建时间
  final DateTime createdAt;

  /// 更新时间
  final DateTime? updatedAt;

  Order({
    required this.id,
    required this.orderNo,
    required this.userId,
    this.address,
    required this.items,
    required this.totalQuantity,
    required this.subtotal,
    this.shippingFee = 0,
    this.discount = 0,
    required this.totalAmount,
    required this.status,
    this.remark,
    this.paidAt,
    this.shippedAt,
    this.completedAt,
    required this.createdAt,
    this.updatedAt,
  });

  /// 从JSON创建
  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String? ?? json['orderId'] as String? ?? '',
      orderNo: json['orderNo'] as String? ?? json['order_no'] as String? ?? '',
      userId: json['userId'] as String? ?? json['user_id'] as String? ?? '',
      address: json['address'] != null
          ? ShippingAddress.fromJson(json['address'] as Map<String, dynamic>)
          : null,
      items: (json['items'] as List?)
              ?.map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalQuantity: json['totalQuantity'] as int? ?? json['total_quantity'] as int? ?? 0,
      subtotal: (json['subtotal'] as num?)?.toDouble() ?? 0.0,
      shippingFee: (json['shippingFee'] as num?)?.toDouble() ?? 0.0,
      discount: (json['discount'] as num?)?.toDouble() ?? 0.0,
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,
      status: OrderStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => OrderStatus.pending,
      ),
      remark: json['remark'] as String?,
      paidAt: json['paidAt'] != null
          ? DateTime.parse(json['paidAt'] as String)
          : null,
      shippedAt: json['shippedAt'] != null
          ? DateTime.parse(json['shippedAt'] as String)
          : null,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderNo': orderNo,
      'userId': userId,
      if (address != null) 'address': address!.toJson(),
      'items': items.map((e) => e.toJson()).toList(),
      'totalQuantity': totalQuantity,
      'subtotal': subtotal,
      'shippingFee': shippingFee,
      'discount': discount,
      'totalAmount': totalAmount,
      'status': status.name,
      if (remark != null) 'remark': remark,
      if (paidAt != null) 'paidAt': paidAt!.toIso8601String(),
      if (shippedAt != null) 'shippedAt': shippedAt!.toIso8601String(),
      if (completedAt != null) 'completedAt': completedAt!.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  /// 是否可以取消
  bool get canCancel => status == OrderStatus.pending;

  /// 是否可以付款
  bool get canPay => status == OrderStatus.pending;

  /// 是否可以确认收货
  bool get canConfirm => status == OrderStatus.shipped;

  /// 是否可以退款
  bool get canRef =>
      status == OrderStatus.shipped || status == OrderStatus.completed;

  /// 获取状态文本
  String get statusText {
    switch (status) {
      case OrderStatus.pending:
        return '待付款';
      case OrderStatus.processing:
        return '待发货';
      case OrderStatus.shipped:
        return '待收货';
      case OrderStatus.completed:
        return '已完成';
      case OrderStatus.cancelled:
        return '已取消';
      case OrderStatus.refunding:
        return '退款中';
      case OrderStatus.refunded:
        return '已退款';
    }
  }
}

/// 订单项模型
class OrderItem {
  /// 订单项ID
  final String id;

  /// 订单ID
  final String orderId;

  /// 产品ID
  final String productId;

  /// 产品名称
  final String productName;

  /// 产品图片
  final String? productImage;

  /// 单价
  final double price;

  /// 数量
  final int quantity;

  /// 小计
  final double subtotal;

  OrderItem({
    required this.id,
    required this.orderId,
    required this.productId,
    required this.productName,
    this.productImage,
    required this.price,
    required this.quantity,
    required this.subtotal,
  });

  /// 从JSON创建
  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'] as String? ?? json['itemId'] as String? ?? '',
      orderId: json['orderId'] as String? ?? json['order_id'] as String? ?? '',
      productId: json['productId'] as String? ?? json['product_id'] as String? ?? '',
      productName: json['productName'] as String? ?? json['product_name'] as String? ?? '',
      productImage: json['productImage'] as String? ?? json['product_image'] as String?,
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      quantity: json['quantity'] as int? ?? 1,
      subtotal: (json['subtotal'] as num?)?.toDouble() ?? 0.0,
    );
  }

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderId': orderId,
      'productId': productId,
      'productName': productName,
      if (productImage != null) 'productImage': productImage,
      'price': price,
      'quantity': quantity,
      'subtotal': subtotal,
    };
  }
}
