// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nearbuy/core/constants/colors.dart';
import 'package:nearbuy/core/services/cloudinary_service.dart';
import 'package:nearbuy/core/widgets/app_loader.dart';
import 'package:nearbuy/core/widgets/app_snackbar.dart';
import 'package:nearbuy/features/auth/bloc/auth_bloc.dart';
import 'package:nearbuy/features/home/screens/home_screen.dart';
import 'package:nearbuy/features/profile/screens/set_location_screen.dart';

class ProfilePhotoScreen extends StatefulWidget {
  final bool isUpdating;
  const ProfilePhotoScreen({super.key, this.isUpdating = false});

  @override
  State<ProfilePhotoScreen> createState() => _ProfilePhotoScreenState();
}

class _ProfilePhotoScreenState extends State<ProfilePhotoScreen> {
  final ImagePicker _picker = ImagePicker();

  XFile? _selectedImage;
  bool _isUploading = false;
  String? imageUrl;
  String? publicId;

  Future<void> _pickImage() async {
    try {
      final image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image == null) return;

      setState(() {
        _selectedImage = image;
      });
    } catch (e) {
      log(e.toString());

      AppSnackBar.show(context, message: "Cannot upload file");
    }
  }

  Future<void> uploadImage() async {
    try {
      setState(() {
        _isUploading = true;
      });
      final cloudinaryService = CloudinaryService();

      final result = await cloudinaryService.uploadProfileImage(
        _selectedImage!,
      );

      setState(() {
        _isUploading = false;
        imageUrl = result['url'];
        publicId = result['publicId'];
      });

      /// 🔥 Send result to Bloc / backend
      /// result["url"], result["publicId"]

      debugPrint("URL: ${result['url']}");
      debugPrint("PublicId: ${result['publicId']}");
    } catch (e) {
      log(e.toString());
      setState(() => _isUploading = false);
      AppSnackBar.show(context, message: "Cannot upload file");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Column(
          children: [
            /// Top bar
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
                    "Profile Setup",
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
                    /// Heading
                    Text(
                      "Upload Profile Photo",
                      style: TextStyle(
                        fontSize: 26.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "Add a photo so other traders can recognize you.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.grey.shade600,
                      ),
                    ),

                    SizedBox(height: 40.h),

                    /// Profile Image
                    Stack(
                      children: [
                        Container(
                          width: 180.w,
                          height: 180.w,
                          padding: EdgeInsets.all(4.w),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: kPrimaryGreen, width: 4),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha(20),
                                blurRadius: 20,
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            backgroundColor: Colors.grey.shade200,
                            backgroundImage: _selectedImage != null
                                ? FileImage(File(_selectedImage!.path))
                                : null,
                            child: _selectedImage == null
                                ? Icon(
                                    Icons.person,
                                    size: 80.sp,
                                    color: Colors.grey.shade400,
                                  )
                                : null,
                          ),
                        ),

                        /// Add photo button
                        Positioned(
                          bottom: 6,
                          right: 6,
                          child: GestureDetector(
                            onTap: _isUploading ? null : _pickImage,
                            child: Container(
                              width: 44.w,
                              height: 44.w,
                              decoration: BoxDecoration(
                                color: kPrimaryGreen,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: kPrimaryGreen.withAlpha(120),
                                    blurRadius: 12,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.add_a_photo,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            /// Bottom actions
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 32.h),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 56.h,
                    child: BlocConsumer<AuthBloc, AuthState>(
                      listener: (context, state) {
                        if (publicId != null && imageUrl != null) {
                          if (!state.isLoading && !state.isError) {
                            if (widget.isUpdating) {
                              Navigator.of(context).pop();
                            } else {
                              Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                  builder: (context) => HomeScreen(),
                                ),
                                (route) => false,
                              );
                            }
                          }
                          if (state.isError) {
                            AppSnackBar.show(
                              context,
                              message: state.failure!.message,
                            );
                          }
                        }
                      },
                      builder: (context, state) {
                        return ElevatedButton(
                          onPressed: _selectedImage == null
                              ? null
                              : () async {
                                  await uploadImage();
                                  if (!mounted) return;
                                  if (publicId != null && imageUrl != null) {
                                    context.read<AuthBloc>().add(
                                      UpdateProfilePic(
                                        imageUrl: imageUrl!,
                                        publicId: publicId!,
                                      ),
                                    );
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kPrimaryGreen,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            elevation: 6,
                            shadowColor: kPrimaryGreen.withAlpha(80),
                          ),
                          child: state.isLoading
                              ? AppLoader()
                              : Text(
                                  "Save and Continue",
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

                  SizedBox(height: 12.h),

                  TextButton(
                    onPressed: () {
                      if (widget.isUpdating) {
                        Navigator.of(context).pop();
                      } else {
                        if (context.read<AuthBloc>().state.user!.locationName ==
                            null) {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (context) => HomeScreen(),
                            ),
                            (route) => false,
                          );
                        } else {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (context) => SetLocationScreen(),
                            ),
                            (route) => false,
                          );
                        }
                      }
                    },
                    child: Text(
                      "Skip for now",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                      ),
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

  /// Reusable circle button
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
