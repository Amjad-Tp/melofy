import 'package:flutter/material.dart';
import 'package:melofy/functions/constants.dart';

class CustomContainer extends StatelessWidget {
  final double? height;
  final double? width;
  final Widget? child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BoxDecoration? decoration;
  final Alignment? alignment;

  const CustomContainer({
    super.key,
    this.height,
    this.width,
    this.child,
    this.padding,
    this.decoration,
    this.alignment,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: alignment,
      height: height,
      width: width,
      padding: padding ?? const EdgeInsets.all(10),
      margin: margin,
      decoration:
          decoration ??
          BoxDecoration(
            color: whiteColor,
            borderRadius: borderRadius10,
            // border: Border.all(color: blackColor),
          ),
      child: child,
    );
  }
}
