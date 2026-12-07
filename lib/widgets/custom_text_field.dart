import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_text_styles.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.validator,
    this.isPassword = false,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String hint;
  final String? Function(String?) validator;
  final bool isPassword;
  final TextInputType? keyboardType;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscure = true;

  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(width: 2, color: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      keyboardType: widget.keyboardType,
      obscureText: widget.isPassword && _obscure,
      cursorColor: AppColors.blue,
      style: const TextStyle(fontSize: 16, color: AppColors.black),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.white,
        hintText: widget.hint,
        hintStyle: AppTextStyles.bodyLarge,
        contentPadding: const EdgeInsets.all(16),
        errorStyle: const TextStyle(fontSize: 12, color: AppColors.red),
        border: _border(AppColors.gray),
        enabledBorder: _border(AppColors.gray),
        focusedBorder: _border(AppColors.gray),
        errorBorder: _border(AppColors.red),
        focusedErrorBorder: _border(AppColors.red),
        suffixIcon: widget.isPassword
            ? IconButton(
          onPressed: () {
            setState(() {
              _obscure = !_obscure;
            });
          },
          icon: Icon(
            _obscure
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: AppColors.gray,
          ),
        )
            : null,
      ),
    );
  }
}