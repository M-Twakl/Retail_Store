import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AppFormField extends StatefulWidget {
  const AppFormField({
    super.key,
    required this.hintText,
    this.showEyeIcon = false,
    this.showSearchIcon = false,
    this.controller,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.keyboardType,
    this.textInputAction,
  });

  final String hintText;
  final bool showEyeIcon;
  final bool showSearchIcon;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  @override
  State<AppFormField> createState() => _AppFormFieldState();
}

class _AppFormFieldState extends State<AppFormField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.showEyeIcon;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onFieldSubmitted,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      obscureText: _obscureText,
      decoration: InputDecoration(
        prefixIcon: widget.showSearchIcon
            ? const Icon(Icons.search, color: AppColors.lightGrey)
            : null,
        suffixIcon: widget.showEyeIcon
            ? IconButton(
                onPressed: () => setState(() => _obscureText = !_obscureText),
                icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                  color: AppColors.primaryColor,
                ),
              )
            : null,
        hintText: widget.hintText,
        fillColor:
            isDark ? AppColors.darkFillFormField : AppColors.fillFormField,
        filled: true,
        hintStyle: TextStyle(
          color: isDark ? AppColors.darkTextSecondary : AppColors.formFieldText,
          fontSize: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.formFieldText),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: isDark ? Colors.white12 : AppColors.formFieldText,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.5),
        ),
      ),
    );
  }
}
