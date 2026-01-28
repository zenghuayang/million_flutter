/// API常量
class ApiConstants {
  // 基础配置
  static const String baseUrl = 'https://api.example.com';
  static const String apiVersion = 'v1';
  static const String apiKey = 'your_api_key';

  // 连接超时
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;
  static const int sendTimeout = 30000;

  // 端点
  static const String authPath = '/auth';
  static const String loginPath = '/auth/login';
  static const String registerPath = '/auth/register';
  static const String logoutPath = '/auth/logout';
  static const String refreshTokenPath = '/auth/refresh';

  static const String userPath = '/users';
  static const String profilePath = '/users/profile';

  // Headers
  static const String contentType = 'application/json';
  static const String accept = 'application/json';
  static const String authorization = 'Authorization';
  static const String bearerPrefix = 'Bearer ';

  // 状态码
  static const int successCode = 200;
  static const int createdCode = 201;
  static const int noContentCode = 204;
  static const int badRequestCode = 400;
  static const int unauthorizedCode = 401;
  static const int forbiddenCode = 403;
  static const int notFoundCode = 404;
  static const int serverErrorCode = 500;
}
