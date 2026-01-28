import '../models/user/user.dart';

/// 用户仓库
abstract class UserRepository {
  /// 获取用户信息
  Future<User> getUserInfo(String userId);

  /// 更新用户信息
  Future<User> updateUserInfo(User user);

  /// 上传头像
  Future<String> uploadAvatar(String filePath);

  /// 关注用户
  Future<void> followUser(String userId);

  /// 取消关注
  Future<void> unfollowUser(String userId);

  /// 获取关注列表
  Future<List<User>> getFollowingList(String userId, {int page = 1, int pageSize = 20});

  /// 获取粉丝列表
  Future<List<User>> getFollowersList(String userId, {int page = 1, int pageSize = 20});

  /// 检查是否关注
  Future<bool> isFollowing(String userId);
}
