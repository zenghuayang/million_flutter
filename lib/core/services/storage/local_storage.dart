/// 本地存储服务 - SharedPreferences封装
class LocalStorage {
  /// 保存字符串
  Future<bool> setString(String key, String value) async {
    // TODO: 实现保存逻辑
    return true;
  }

  /// 获取字符串
  Future<String?> getString(String key) async {
    // TODO: 实现获取逻辑
    return null;
  }

  /// 保存整数
  Future<bool> setInt(String key, int value) async {
    // TODO: 实现保存逻辑
    return true;
  }

  /// 获取整数
  Future<int?> getInt(String key) async {
    // TODO: 实现获取逻辑
    return null;
  }

  /// 保存布尔值
  Future<bool> setBool(String key, bool value) async {
    // TODO: 实现保存逻辑
    return true;
  }

  /// 获取布尔值
  Future<bool?> getBool(String key) async {
    // TODO: 实现获取逻辑
    return null;
  }

  /// 保存双精度浮点数
  Future<bool> setDouble(String key, double value) async {
    // TODO: 实现保存逻辑
    return true;
  }

  /// 获取双精度浮点数
  Future<double?> getDouble(String key) async {
    // TODO: 实现获取逻辑
    return null;
  }

  /// 保存字符串列表
  Future<bool> setStringList(String key, List<String> value) async {
    // TODO: 实现保存逻辑
    return true;
  }

  /// 获取字符串列表
  Future<List<String>?> getStringList(String key) async {
    // TODO: 实现获取逻辑
    return null;
  }

  /// 移除键值
  Future<bool> remove(String key) async {
    // TODO: 实现移除逻辑
    return true;
  }

  /// 清空所有数据
  Future<bool> clear() async {
    // TODO: 实现清空逻辑
    return true;
  }

  /// 检查键是否存在
  Future<bool> containsKey(String key) async {
    // TODO: 实现检查逻辑
    return false;
  }
}
