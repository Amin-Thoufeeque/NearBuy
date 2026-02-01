import 'package:flutter/material.dart';
import 'package:nearbuy/core/constants/colors.dart';

class AppLoader extends StatelessWidget {
  final double size;
  final double strokeWidth;
  final Color? color;

  const AppLoader({
    super.key,
    this.size = 24,
    this.strokeWidth = 3,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth,
        valueColor: AlwaysStoppedAnimation<Color>(
          color ?? const Color(0xFF192210), // default dark-on-green
        ),
        backgroundColor: kPrimaryGreen.withAlpha(40),
      ),
    );
  }
}
