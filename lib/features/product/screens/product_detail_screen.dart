import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nearbuy/core/constants/colors.dart';
import 'package:nearbuy/core/models/product_model.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductModel product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: Stack(
        children: [
          /// MAIN CONTENT
          SingleChildScrollView(
            padding: EdgeInsets.only(bottom: 140.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// IMAGE + TOP ACTIONS
                Stack(
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: Image.network(
                        'https://lh3.googleusercontent.com/aida-public/AB6AXuDxWUT2lJTHjyJygsop79-JUFZsGam4D5Qxt8VgCjE1fACtHnaH0jiHrwURtOdfPhlF_2gKYD8mT4ZDdC9jH1kZqBSJ9xh2K3GjFFNwNu7JRvc1Tkpxs1dGlUjjlLt17BwTG3-Y4Ekmx76jmmu-DHcxzGOUemcy8pd-on17wZyiTg4LuSKgYjTFrvHVgb8ieJDWNb46TieXPMj250uNc7ErUtBKzYBVEDqpy4BubIuBUU1QmdSFArNb4_jZeIPY89vWRcy5eZ9e-T67',
                        fit: BoxFit.cover,
                      ),
                    ),

                    Positioned(
                      top: 40.h,
                      left: 16.w,
                      child: _circleButton(
                        icon: Icons.arrow_back,
                        onTap: () => Navigator.pop(context),
                      ),
                    ),

                    Positioned(
                      top: 40.h,
                      right: 16.w,
                      child: Row(
                        children: [
                          _circleButton(
                            icon: Icons.favorite,
                            color: Colors.red,
                            onTap: () {},
                          ),
                          SizedBox(width: 10.w),
                          _circleButton(icon: Icons.share, onTap: () {}),
                        ],
                      ),
                    ),
                  ],
                ),

                /// PRODUCT INFO CARD
                Container(
                  margin: EdgeInsets.all(16.w),
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(15),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Canon AE-1 Program Vintage 35mm",
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),

                      SizedBox(height: 12.h),

                      Row(
                        children: [
                          _tag("Used - Good"),
                          SizedBox(width: 8.w),
                          _iconTag(Icons.verified, "Trusted Trader"),
                        ],
                      ),

                      SizedBox(height: 16.h),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _stat(Icons.star, Colors.amber, "4.9", "32 trades"),
                          _stat(Icons.bolt, Colors.green, "98%", "Response"),
                          _stat(Icons.location_on, Colors.blue, "2 mi", ""),
                        ],
                      ),

                      SizedBox(height: 16.h),

                      Container(
                        padding: EdgeInsets.all(14.w),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Estimated Value",
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: Colors.grey,
                                  ),
                                ),
                                Text(
                                  "~ \$180.00",
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const Icon(Icons.info_outline, color: Colors.grey),
                          ],
                        ),
                      ),

                      SizedBox(height: 16.h),

                      Text(
                        "Classic Canon AE-1 Program in working condition. Light seals recently replaced. Comes with a 50mm f/1.8 lens. Slight wear on the bottom plate but purely cosmetic.",
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey.shade700,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),

                /// TRADE FOR SECTION
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Looking to trade for",
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      _tradeItem(
                        "Mechanical Keyboard",
                        "Keychron K2 or similar",
                      ),
                      _tradeItem(
                        "Sony WH-1000XM4",
                        "Noise cancelling headphones",
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          /// BOTTOM CTA
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                border: Border(top: BorderSide(color: Colors.grey.shade200)),
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 56.h,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.handshake, color: Colors.black),
                      label: const Text("Propose Trade"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryGreen,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18.r),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    "Protected by Secure Trade Guarantee",
                    style: TextStyle(fontSize: 11.sp, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ---------- INLINE UI HELPERS (still single widget file) ----------

  Widget _circleButton({
    required IconData icon,
    Color? color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(220),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color ?? Colors.black),
      ),
    );
  }

  Widget _tag(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _iconTag(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: kPrimaryGreen),
        SizedBox(width: 4.w),
        Text(
          text,
          style: TextStyle(fontSize: 12.sp, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _stat(IconData icon, Color color, String value, String label) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 18),
            SizedBox(width: 4.w),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        if (label.isNotEmpty)
          Text(
            label,
            style: TextStyle(fontSize: 11.sp, color: Colors.grey),
          ),
      ],
    );
  }

  Widget _tradeItem(String title, String subtitle) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 10),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56.w,
            height: 56.w,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(14.r),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                ),
              ],
            ),
          ),
          const Icon(Icons.swap_horiz, color: Colors.grey),
        ],
      ),
    );
  }
}
