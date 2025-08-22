import 'package:flutter/material.dart';
import 'package:melofy/functions/constants.dart';

class CustomTextfield extends StatelessWidget {
  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final IconData? prefixIcon;
  final int? maxLength;
  final String? prefixText;
  final TextCapitalization? capitalization;
  const CustomTextfield({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.validator,
    this.keyboardType,
    this.prefixIcon,
    this.maxLength,
    this.prefixText,
    this.capitalization,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: magenta,
      controller: controller,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: fw500,
        color: whiteColor,
      ),
      keyboardType: keyboardType ?? TextInputType.text,
      maxLength: maxLength,
      textCapitalization: capitalization ?? TextCapitalization.words,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.all(12),
        labelText: labelText,
        hintText: hintText,
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, size: 20, color: greyColor)
            : null,

        labelStyle: TextStyle(
          color: whiteColor.withValues(alpha: .7),
          fontSize: 13,
        ),
        hintStyle: const TextStyle(color: greyColor),
        prefixText: prefixText,
        border: OutlineInputBorder(borderRadius: borderRadius10),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: magenta, width: 2),
          borderRadius: borderRadius10,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: magenta),
          borderRadius: borderRadius10,
        ),
      ),
      validator:
          validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return 'Required*';
            }
            return null;
          },
    );
  }
}
