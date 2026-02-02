// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nearbuy/core/constants/colors.dart';
import 'package:nearbuy/core/services/location_service.dart';
import 'package:nearbuy/core/widgets/app_snackbar.dart';
import 'package:nearbuy/features/auth/bloc/auth_bloc.dart';
import 'package:nearbuy/features/home/screens/home_screen.dart';

class SetLocationScreen extends StatefulWidget {
  const SetLocationScreen({super.key});

  @override
  State<SetLocationScreen> createState() => _SetLocationScreenState();
}

class _SetLocationScreenState extends State<SetLocationScreen> {
  String? _locationName;
  double? latitude;
  double? longitude;
  bool _isFetchingLocation = false;

  Future<void> _fetchCurrentLocation() async {
    try {
      setState(() => _isFetchingLocation = true);

      final position = await LocationService.getCurrentPosition();
      final locationName = await LocationService.getLocationName(
        position.latitude,
        position.longitude,
      );

      if (!mounted) return;

      setState(() {
        _locationName = locationName;
        latitude = position.latitude;
        longitude = position.longitude;
        _isFetchingLocation = false;
      });

      debugPrint("Lat: ${position.latitude}");
      debugPrint("Lng: ${position.longitude}");
      debugPrint("Location: $locationName");

      // TODO:
      // Save location to bloc / provider
      // Send to backend
    } catch (e) {
      if (!mounted) return;

      setState(() => _isFetchingLocation = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Failed to fetch location"),
          backgroundColor: Colors.red.shade400,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8F6),
      body: SafeArea(
        child: Column(
          children: [
            /// Top Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Row(
                children: [
                  _circleButton(
                    icon: Icons.arrow_back_ios_new,
                    onTap: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  Text(
                    "Set Your Location",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  SizedBox(width: 40.w),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    /// Location Illustration
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 190.w,
                          height: 190.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                kPrimaryGreen.withAlpha(60),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                        Container(
                          width: 140.w,
                          height: 140.w,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha(20),
                                blurRadius: 30,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.location_on,
                            size: 64.sp,
                            color: kPrimaryGreen,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 32.h),

                    /// Title
                    Text(
                      "Find Traders Near You",
                      style: TextStyle(
                        fontSize: 26.sp,
                        fontWeight: FontWeight.w800,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 10.h),

                    Text(
                      "Enable location access to discover items and people available around you.",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.grey.shade600,
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 32.h),

                    /// Current Location Card
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(18.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(10),
                            blurRadius: 14,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 48.w,
                            height: 48.w,
                            decoration: BoxDecoration(
                              color: kPrimaryGreen.withAlpha(40),
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                            child: Icon(
                              Icons.location_on,
                              color: kPrimaryGreen,
                              size: 26.sp,
                            ),
                          ),

                          SizedBox(width: 14.w),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Your Location",
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: Colors.grey.shade600,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 4.h),

                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 300),
                                  child: _isFetchingLocation
                                      ? Text(
                                          "Detecting location...",
                                          key: const ValueKey("loading"),
                                          style: TextStyle(
                                            fontSize: 15.sp,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        )
                                      : Text(
                                          _locationName ?? "Location not set",
                                          key: const ValueKey("location"),
                                          style: TextStyle(
                                            fontSize: 15.sp,
                                            fontWeight: FontWeight.w700,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 16.h),

                    /// Use Current Location Button
                    GestureDetector(
                      onTap: _fetchCurrentLocation,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 14.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(10),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40.w,
                              height: 40.w,
                              decoration: BoxDecoration(
                                color: kPrimaryGreen.withAlpha(40),
                                borderRadius: BorderRadius.circular(14.r),
                              ),
                              child: Icon(
                                Icons.my_location,
                                color: kPrimaryGreen,
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Text(
                              "Use Current Location",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Spacer(),
                            const Icon(Icons.chevron_right, color: Colors.grey),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// Bottom CTA
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 28.h),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 56.h,
                    child: BlocListener<AuthBloc, AuthState>(
                      listener: (context, state) {
                        if (state.isError && state.failure != null) {
                          AppSnackBar.show(
                            context,
                            message: state.failure!.message,
                            isError: true,
                          );
                        }
                        if (!state.isLoading &&
                            !state.isError &&
                            state.user != null) {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (context) => HomeScreen(),
                            ),
                            (route) => false,
                          );
                        }
                      },
                      child: BlocBuilder<AuthBloc, AuthState>(
                        builder: (context, state) {
                          return ElevatedButton(
                            onPressed: _locationName == null
                                ? null
                                : () {
                                    if (latitude == null ||
                                        longitude == null ||
                                        _locationName == null) {
                                      AppSnackBar.show(
                                        context,
                                        message: "Your loction is empty!",
                                        isError: false,
                                      );
                                    } else {
                                      context.read<AuthBloc>().add(
                                        GetLocation(
                                          longitude: longitude!,
                                          latitude: latitude!,
                                          cityName: _locationName!,
                                        ),
                                      );
                                    }
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: kPrimaryGreen,
                              disabledBackgroundColor: kPrimaryGreen.withAlpha(
                                120,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              elevation: 6,
                              shadowColor: kPrimaryGreen.withAlpha(80),
                            ),
                            child: state.isLoading
                                ? SizedBox(
                                    height: 22.w,
                                    width: 22.w,
                                    child: const CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Color(0xFF141B0D),
                                    ),
                                  )
                                : Text(
                                    "Confirm Location",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF141B0D),
                                    ),
                                  ),
                          );
                        },
                      ),
                    ),
                  ),

                  SizedBox(height: 14.h),

                  Container(
                    width: 120.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: Colors.black.withAlpha(30),
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Reusable circular button
  Widget _circleButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.w,
        height: 40.w,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: Colors.black.withAlpha(15), blurRadius: 10),
          ],
        ),
        child: Icon(icon, size: 18),
      ),
    );
  }
}
