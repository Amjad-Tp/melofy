import 'package:flutter/material.dart';
import 'package:melofy/functions/constants.dart';

TextButton textButton({
  required VoidCallback navigation,
  required String buttonName,
  Color? backgroundColor,
  Color? foregroundColor,
  EdgeInsets? padding,
}) {
  return TextButton(
    onPressed: navigation,
    style: TextButton.styleFrom(
      backgroundColor: backgroundColor ?? magenta,
      foregroundColor: foregroundColor ?? whiteColor,
      shape: RoundedRectangleBorder(borderRadius: borderRadius10),
      padding: padding,
    ),
    child: Text(
      buttonName,
      style: const TextStyle(fontWeight: fw600, fontSize: 16),
    ),
  );
}
