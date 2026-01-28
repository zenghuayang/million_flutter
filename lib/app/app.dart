import 'package:flutter/material.dart';
import '../shared/themes/app_theme.dart';

/// 主应用Widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      // TODO: 添加路由配置
      home: const _HomePage(),
    );
  }
}

/// 临时首页
class _HomePage extends StatelessWidget {
  const _HomePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter MVVM'),
      ),
      body: const Center(
        child: Text('Welcome to Flutter MVVM + Provider'),
      ),
    );
  }
}
