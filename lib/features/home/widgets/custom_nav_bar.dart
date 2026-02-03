import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nearbuy/core/constants/colors.dart';
import 'package:nearbuy/features/ads/screens/add_ad_screen.dart';
import 'package:nearbuy/features/home/screens/main_screen.dart';

class CustomNavBar extends StatelessWidget {
  const CustomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: mainScreenNotifier,
      builder: (context, currentIndex, _) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            height: 72.h,
            margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 14.h),
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24.r),
              boxShadow: [
                BoxShadow(color: Colors.black.withAlpha(15), blurRadius: 20),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomNavbarTile(
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home,
                  label: "Home",
                  isSelected: currentIndex == 0,
                  onTap: () => mainScreenNotifier.value = 0,
                ),

                CustomNavbarTile(
                  icon: Icons.favorite_border,
                  activeIcon: Icons.favorite,
                  label: "Favorites",
                  isSelected: currentIndex == 1,
                  onTap: () => mainScreenNotifier.value = 1,
                ),

                /// ADD BUTTON
                AddAdButton(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AddAdScreen()),
                    );
                  },
                ),

                CustomNavbarTile(
                  icon: Icons.inventory_2_outlined,
                  activeIcon: Icons.inventory_2,
                  label: "My Ads",
                  isSelected: currentIndex == 2,
                  onTap: () => mainScreenNotifier.value = 2,
                ),

                CustomNavbarTile(
                  icon: Icons.person_outline,
                  activeIcon: Icons.person,
                  label: "Profile",
                  isSelected: currentIndex == 3,
                  onTap: () => mainScreenNotifier.value = 3,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class CustomNavbarTile extends StatelessWidget {
  const CustomNavbarTile({
    super.key,
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 60.w,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              size: 22.sp,
              color: isSelected ? kPrimaryGreen : Colors.grey,
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10.5.sp,
                fontWeight: FontWeight.w600,
                color: isSelected ? kPrimaryGreen : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AddAdButton extends StatelessWidget {
  const AddAdButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56.w,
        height: 56.w,
        decoration: BoxDecoration(
          color: Colors.black,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: Colors.black.withAlpha(30), blurRadius: 16),
          ],
        ),
        child: Icon(Icons.add, size: 28.sp, color: kPrimaryGreen),
      ),
    );
  }
}
