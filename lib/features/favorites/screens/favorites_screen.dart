import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _topBar(),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: GridView.builder(
                  padding: EdgeInsets.only(top: 16.h, bottom: 100.h),
                  itemCount: _mockItems.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16.h,
                    crossAxisSpacing: 16.w,
                    childAspectRatio: 0.63,
                  ),
                  itemBuilder: (context, index) {
                    return FavoriteItemCard(item: _mockItems[index]);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- TOP BAR ----------------

  Widget _topBar() {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 20.h),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "My Favorites",
                  style: TextStyle(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  "${_mockItems.length} items saved",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.filter_list),
          ),
        ],
      ),
    );
  }
}

// ===================================================================
// ======================== ITEM CARD =================================
// ===================================================================

class FavoriteItemCard extends StatelessWidget {
  final FavoriteItem item;

  const FavoriteItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(12),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, // 🔑 IMPORTANT
        children: [
          /// IMAGE
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(18.r)),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Image.network(item.imageUrl, fit: BoxFit.cover),
                ),
              ),

              Positioned(
                top: 8.h,
                right: 8.w,
                child: Container(
                  padding: EdgeInsets.all(6.w),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.favorite,
                    color: Colors.red,
                    size: 16,
                  ),
                ),
              ),

              Positioned(
                bottom: 8.h,
                left: 8.w,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    "${item.distance} mi",
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),

          /// CONTENT (NO Expanded, NO Spacer)
          Padding(
            padding: EdgeInsets.all(10.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min, // 🔑 IMPORTANT
              children: [
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: 4.h),

                Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: Colors.amber),
                    SizedBox(width: 4.w),
                    Text(
                      "${item.rating} (${item.reviews})",
                      style: TextStyle(fontSize: 11.sp, color: Colors.grey),
                    ),
                  ],
                ),

                SizedBox(height: 8.h),

                /// BUTTON (natural height)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      elevation: 0,
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      minimumSize: Size.zero, // 🔑 disables forced height
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Text(
                      "Trade Item",
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ===================================================================
// ======================== MODEL + MOCK ==============================
// ===================================================================

class FavoriteItem {
  final String title;
  final String imageUrl;
  final double rating;
  final int reviews;
  final double distance;

  FavoriteItem({
    required this.title,
    required this.imageUrl,
    required this.rating,
    required this.reviews,
    required this.distance,
  });
}

final List<FavoriteItem> _mockItems = [
  FavoriteItem(
    title: "Nike Air Max 90",
    imageUrl:
        "https://lh3.googleusercontent.com/aida-public/AB6AXuC-m5U5FAkFKHrma56u4-UNdoiWIYghSd_Zf0cpw2OsnJ-6oHW608sJHlCMWNsk6HOWDZzS7J6jK4Qhqnj7u8FEzsVoGSw71c8fd0unYHvboXdjjL0yXlcA6dUJWtoEFhYpZobO7MPe-JOqITUis6a4I5TRLWVk7sPLfP4SgMzPgHtMOaBWbjwK5KYiMvQdWReovRrVNu5d6PgDQ8FVrTHa0SVjuaaEtLsAiJJTzr5BP3sIdWrArpjfwTk3x4mAWHhCYB3u0wJEJsDO",
    rating: 4.9,
    reviews: 28,
    distance: 0.8,
  ),
  FavoriteItem(
    title: "Minimalist Watch",
    imageUrl:
        "https://lh3.googleusercontent.com/aida-public/AB6AXuC_PfOUxSEXihCOFu0PyFObG5GWRANnWiETh2dEF_ZeHex0kfzVYHbHR-2TNMPdfG9xpNMV9-LUVxPz853E_fCt0UzbzmfZawXp5v8E_xw_rfEjJowmJlVl3nZ0beRFMDTncy1DxlIx1Q7X84ILj4rffOyMe-pBnwFRxeZTw-ezPxaKHAHN9fc0eQvv_2DKu8ulylG8uVJNDJ58fUccJy4esWVhciZEr5RIelkgJ6yo0ZiAjJVd0SH1f_Fvt1Rs-epAwEgP3uff5SV8",
    rating: 4.5,
    reviews: 12,
    distance: 1.2,
  ),
];
