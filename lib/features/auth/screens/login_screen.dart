import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nearbuy/core/constants/colors.dart';
import 'package:nearbuy/core/widgets/app_loader.dart';
import 'package:nearbuy/core/widgets/app_snackbar.dart';
import 'package:nearbuy/features/auth/bloc/auth_bloc.dart';
import 'package:nearbuy/features/auth/widgets/custom_auth_textfield.dart';
import 'package:nearbuy/features/auth/screens/signup_screen.dart';
import 'package:nearbuy/core/widgets/app_logo_widget.dart';
import 'package:nearbuy/core/widgets/custom_text_label.dart';
import 'package:nearbuy/features/home/screens/home_screen.dart';
import 'package:nearbuy/features/profile/screens/profile_photo_screen.dart';
import 'package:nearbuy/features/profile/screens/set_location_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.isError) {
            AppSnackBar.show(context, message: state.failure!.message);
          }
          if (!state.isError || !state.isError) {
            if (state.user!.profileImageUrl == null) {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => ProfilePhotoScreen()),
                (route) => false,
              );
            } else if (state.user!.locationName == null) {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => SetLocationScreen()),
                (route) => false,
              );
            } else {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => HomeScreen()),
                (route) => false,
              );
            }
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Center(
              child: SizedBox(
                width: 430.w,
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(height: 70.h),

                      /// Logo
                      Container(
                        padding: EdgeInsets.all(24.w),
                        decoration: BoxDecoration(
                          color: kPrimaryGreen.withAlpha(51),
                          shape: BoxShape.circle,
                        ),
                        child: AppLogoWidget(),
                      ),

                      /// Headings
                      SizedBox(height: 24.h),
                      Text(
                        "Welcome back!",
                        style: TextStyle(
                          fontSize: 32.sp,
                          fontWeight: FontWeight.w800,
                          color: kTextPrimary,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "Trade your items with the community.",
                        style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                      ),

                      /// Form
                      SizedBox(height: 32.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const CustomTextLabel(text: "Email"),
                            CustomAuthTextField(
                              hint: "example@email.com",
                              icon: Icons.mail_outline,
                              keyboardType: TextInputType.emailAddress,
                              controller: _emailController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Email is required";
                                }
                                if (!value.contains('@')) {
                                  return "Enter a valid email";
                                }
                                return null;
                              },
                            ),

                            SizedBox(height: 16.h),

                            const CustomTextLabel(text: "Password"),
                            CustomAuthTextField(
                              hint: "Enter your password",
                              icon: Icons.lock_outline,
                              obscure: true,
                              controller: _passwordController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Password is required";
                                }
                                if (value.length < 6) {
                                  return "Password must be at least 6 characters";
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),

                      /// Login Button
                      SizedBox(height: 28.h),
                      BlocBuilder<AuthBloc, AuthState>(
                        builder: (context, state) {
                          return Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: SizedBox(
                              width: double.infinity,
                              height: 56.h,
                              child: ElevatedButton(
                                onPressed: state.isLoading
                                    ? null
                                    : () {
                                        if (_formKey.currentState!.validate()) {
                                          context.read<AuthBloc>().add(
                                            LogIn(
                                              email: _emailController.text,
                                              password:
                                                  _passwordController.text,
                                            ),
                                          );
                                        }
                                      },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: kPrimaryGreen,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16.r),
                                  ),
                                  elevation: 5,
                                  shadowColor: kPrimaryGreen.withAlpha(77),
                                ),
                                child: state.isLoading
                                    ? AppLoader()
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "Login",
                                            style: TextStyle(
                                              fontSize: 18.sp,
                                              fontWeight: FontWeight.bold,
                                              color: const Color(0xFF192210),
                                            ),
                                          ),
                                          SizedBox(width: 8.w),
                                          const Icon(
                                            Icons.arrow_forward,
                                            color: Color(0xFF192210),
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                          );
                        },
                      ),

                      SizedBox(height: 32.h),

                      /// Footer
                      Padding(
                        padding: EdgeInsets.only(bottom: 24.h),
                        child: Text.rich(
                          TextSpan(
                            text: "Don't have an account? ",
                            style: const TextStyle(color: Colors.grey),
                            children: [
                              TextSpan(
                                text: "Sign Up",
                                style: TextStyle(
                                  color: kPrimaryGreen,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const SignUpScreen(),
                                      ),
                                    );
                                  },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
