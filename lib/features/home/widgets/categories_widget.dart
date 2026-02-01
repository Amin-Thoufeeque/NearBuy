import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategorySection extends StatelessWidget {
  final categories = const [
    Icons.checkroom,
    Icons.smartphone,
    Icons.chair,
    Icons.sports_esports,
    Icons.menu_book,
  ];
  final categorynames = const [
    'Fashion',
    'Tech',
    'Furniture',
    'Gaming',
    'Books',
  ];

  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text(
            "Trade Categories",
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(height: 12.h),
        SizedBox(
          height: 90.h,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            scrollDirection: Axis.horizontal,
            itemBuilder: (_, i) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Column(
                children: [
                  Container(
                    width: 56.w,
                    height: 56.w,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(categories[i]),
                  ),
                  SizedBox(height: 6.h),
                  Text(categorynames[i], style: TextStyle(fontSize: 11.sp)),
                ],
              ),
            ),
            separatorBuilder: (_, __) => SizedBox(width: 12.w),
            itemCount: categories.length,
          ),
        ),
      ],
    );
  }
}
