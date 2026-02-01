import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nearbuy/features/home/widgets/categories_widget.dart';
import 'package:nearbuy/features/home/widgets/header_widget.dart';
import 'package:nearbuy/features/home/widgets/itemsgrid_widget.dart';
import 'package:nearbuy/features/home/widgets/promocard_widget.dart';
import 'package:nearbuy/features/home/widgets/searchbar_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 100.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Header(),
              SizedBox(height: 16.h),
              CustomSearchBar(),
              SizedBox(height: 16.h),
              PromoCard(),
              SizedBox(height: 24.h),
              CategorySection(),
              SizedBox(height: 24.h),
              ItemsSection(),
            ],
          ),
        ),
      ),
    );
  }
}
