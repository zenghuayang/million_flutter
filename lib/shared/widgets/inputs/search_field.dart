import 'package:flutter/material.dart';

/// 搜索框组件
class SearchField extends StatelessWidget {
  /// 控制器
  final TextEditingController? controller;

  /// 提示文本
  final String hintText;

  /// onChanged回调
  final ValueChanged<String>? onChanged;

  /// onSubmitted回调
  final ValueChanged<String>? onSubmitted;

  /// 清除回调
  final VoidCallback? onClear;

  /// 自动聚焦
  final bool autofocus;

  /// 是否只读
  final bool readOnly;

  const SearchField({
    super.key,
    this.controller,
    this.hintText = '搜索',
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.autofocus = false,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      autofocus: autofocus,
      readOnly: readOnly,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: const Icon(Icons.search),
        suffixIcon: controller != null && controller!.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  controller?.clear();
                  onClear?.call();
                },
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        filled: true,
        fillColor: Colors.grey[100],
      ),
    );
  }
}
