import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nearbuy/core/constants/colors.dart';
import 'package:nearbuy/core/splash%20screen/splash_screen.dart';
import 'package:nearbuy/di/di.dart';
import 'package:nearbuy/features/auth/bloc/auth_bloc.dart';
import 'package:nearbuy/features/product/bloc/product_bloc.dart';

void main() {
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<AuthBloc>()),
        BlocProvider(create: (context) => getIt<ProductBloc>()),
      ],
      child: ScreenUtilInit(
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

            textTheme: GoogleFonts.plusJakartaSansTextTheme().apply(
              bodyColor: kTextPrimary,
              displayColor: kTextPrimary,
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
          home: const SplashScreen(),
        ),
      ),
    );
  }
}
