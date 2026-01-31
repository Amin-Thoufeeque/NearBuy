import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nearbuy/core/constants/colors.dart';

import 'package:nearbuy/presentation/screens/auth/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(390, 884),
      child: MaterialApp(
        title: 'NearBuy',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,

          colorScheme: ColorScheme.fromSeed(
            seedColor: kPrimaryGreen,
            primary: kPrimaryGreen,
            surface: Colors.white,
          ),

          scaffoldBackgroundColor: Colors.white,

          textTheme: const TextTheme(
            bodyLarge: TextStyle(color: kTextPrimary),
            bodyMedium: TextStyle(color: kTextPrimary),
            bodySmall: TextStyle(color: kTextPrimary),
            titleLarge: TextStyle(color: kTextPrimary),
            titleMedium: TextStyle(color: kTextPrimary),
            titleSmall: TextStyle(color: kTextPrimary),
            labelLarge: TextStyle(color: kTextPrimary),
          ),

          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: kTextPrimary,
            elevation: 0,
            centerTitle: true,
          ),

          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: kPrimaryGreen,
              foregroundColor: const Color(0xFF192210),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(16)),
              ),
            ),
          ),

          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.grey.shade100,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: kPrimaryGreen),
            ),
          ),
        ),
        home: const LoginScreen(),
      ),
    );
  }
}
