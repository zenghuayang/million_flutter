import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// 自定义输入框组件
class AppTextField extends StatelessWidget {
  /// 控制器
  final TextEditingController? controller;

  /// 提示文本
  final String? hintText;

  /// 标签文本
  final String? labelText;

  /// 前缀图标
  final IconData? prefixIcon;

  /// 后缀图标
  final Widget? suffixIcon;

  /// 是否密码
  final bool isPassword;

  /// 是否只读
  final bool readOnly;

  /// 最大行数
  final int? maxLines;

  /// 最�行数
  final int? minLines;

  /// 最大长度
  final int? maxLength;

  /// 输入类型
  final TextInputType? keyboardType;

  /// 输入格式化
  final List<TextInputFormatter>? inputFormatters;

  /// 验证函数
  final String? Function(String?)? validator;

  /// onChanged回调
  final ValueChanged<String>? onChanged;

  /// onSubmitted回调
  final ValueChanged<String>? onSubmitted;

  /// onTap回调
  final VoidCallback? onTap;

  /// 焦点节点
  final FocusNode? focusNode;

  const AppTextField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.isPassword = false,
    this.readOnly = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.keyboardType,
    this.inputFormatters,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      obscureText: isPassword,
      readOnly: readOnly,
      maxLines: isPassword ? 1 : maxLines,
      minLines: minLines,
      maxLength: maxLength,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      validator: validator,
      onChanged: onChanged,
      onFieldSubmitted: onSubmitted,
      onTap: onTap,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        suffixIcon: suffixIcon,
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
            color: Colors.grey[300]!,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.error,
            width: 1,
          ),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
    );
  }
}
