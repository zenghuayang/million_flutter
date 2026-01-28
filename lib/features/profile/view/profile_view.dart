import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/profile_viewmodel.dart';

/// 个人资料页面
class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('个人中心'),
      ),
      body: Consumer<ProfileViewModel>(
        builder: (context, viewModel, child) {
          final user = viewModel.currentUser;

          if (user == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('未登录'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: 跳转到登录页面
                    },
                    child: const Text('去登录'),
                  ),
                ],
              ),
            );
          }

          return ListView(
            children: [
              // 用户信息卡片
              UserHeader(user: user),
              // 菜单列表
              _buildMenuItem(
                icon: Icons.edit,
                title: '编辑资料',
                onTap: () {
                  // TODO: 跳转到编辑资料页面
                },
              ),
              _buildMenuItem(
                icon: Icons.settings,
                title: '设置',
                onTap: () {
                  // TODO: 跳转到设置页面
                },
              ),
              _buildMenuItem(
                icon: Icons.logout,
                title: '退出登录',
                onTap: () {
                  _showLogoutDialog(context);
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('提示'),
        content: const Text('确定要退出登录吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<ProfileViewModel>().logout();
            },
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }
}

/// 用户信息头部
class UserHeader extends StatelessWidget {
  final dynamic user;

  const UserHeader({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 32,
            child: Text(user?.nickname?.substring(0, 1) ?? 'U'),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user?.nickname ?? '用户',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                user?.email ?? '',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
