/// 产品远程数据源
abstract class ProductRemoteDataSource {
  /// 获取产品列表
  Future<Map<String, dynamic>> getProducts(Map<String, dynamic> params);

  /// 获取产品详情
  Future<Map<String, dynamic>> getProductDetail(String productId);

  /// 获取分类列表
  Future<List<dynamic>> getCategories();

  /// 搜索产品
  Future<Map<String, dynamic>> searchProducts(Map<String, dynamic> params);

  /// 获取产品评价
  Future<Map<String, dynamic>> getProductReviews(String productId, Map<String, dynamic> params);

  /// 提交产品评价
  Future<Map<String, dynamic>> submitReview(Map<String, dynamic> review);

  /// 获取热门产品
  Future<List<dynamic>> getHotProducts({int limit = 10});

  /// 获取推荐产品
  Future<List<dynamic>> getRecommendedProducts({int limit = 10});

  /// 获取新品
  Future<List<dynamic>> getNewProducts({int limit = 10});
}
