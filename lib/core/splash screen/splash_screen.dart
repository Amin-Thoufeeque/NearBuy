import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nearbuy/core/widgets/app_logo_widget.dart';
import 'package:nearbuy/features/auth/bloc/auth_bloc.dart';
import 'package:nearbuy/features/auth/screens/login_screen.dart';
import 'package:nearbuy/features/profile/screens/profile_photo_screen.dart';
import 'package:nearbuy/features/profile/screens/set_location_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<AuthBloc>().add(ValidateToken());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.isTokenValid) {
          print('isvalid');
          if (state.user!.locationName == null) {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => SetLocationScreen()),
              (route) => false,
            );
          } else {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => ProfilePhotoScreen()),
              (route) => false,
            );
          }
        } else {
          print('isNotvalid');
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => LoginScreen()),
            (route) => false,
          );
        }
      },
      child: const Scaffold(body: Center(child: AppLogoWidget())),
    );
  }
}
