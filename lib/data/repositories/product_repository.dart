import '../models/product/product.dart';
import '../models/product/category.dart';
import '../models/product/review.dart';
import '../models/api/paginated_response.dart';

/// 产品仓库
abstract class ProductRepository {
  /// 获取产品列表
  Future<PaginatedResponse<Product>> getProducts({
    String? categoryId,
    String? keyword,
    int page = 1,
    int pageSize = 20,
    String? sort,
  });

  /// 获取产品详情
  Future<Product> getProductDetail(String productId);

  /// 获取分类列表
  Future<List<Category>> getCategories();

  /// 获取分类下的产品
  Future<PaginatedResponse<Product>> getProductsByCategory(
    String categoryId, {
    int page = 1,
    int pageSize = 20,
  });

  /// 搜索产品
  Future<PaginatedResponse<Product>> searchProducts(
    String keyword, {
    int page = 1,
    int pageSize = 20,
  });

  /// 获取产品评价
  Future<PaginatedResponse<Review>> getProductReviews(
    String productId, {
    int page = 1,
    int pageSize = 20,
  });

  /// 提交产品评价
  Future<Review> submitReview(Review review);

  /// 获取热门产品
  Future<List<Product>> getHotProducts({int limit = 10});

  /// 获取推荐产品
  Future<List<Product>> getRecommendedProducts({int limit = 10});

  /// 获取新品
  Future<List<Product>> getNewProducts({int limit = 10});
}
