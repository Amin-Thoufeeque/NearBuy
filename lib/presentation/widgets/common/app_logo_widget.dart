import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nearbuy/core/constants/colors.dart';

class AppLogoWidget extends StatelessWidget {
  const AppLogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64.w,
      height: 64.w,
      decoration: BoxDecoration(
        color: kPrimaryGreen,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(color: kPrimaryGreen.withAlpha(77), blurRadius: 20),
        ],
      ),
      child: const Icon(Icons.swap_horiz, size: 32, color: Color(0xFF192210)),
    );
  }
}
