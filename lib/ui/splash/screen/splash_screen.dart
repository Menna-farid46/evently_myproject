import 'package:evently_project/core/resources/AssetsManager.dart';
import 'package:evently_project/core/resources/ColorsManager.dart';
import 'package:evently_project/ui/home/screen/home_screen.dart';
import 'package:evently_project/ui/login/screen/login_screen.dart';
import 'package:evently_project/ui/onboarding/screen/onboarding_screen.dart';
import 'package:evently_project/ui/start/screen/start_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SplashScreen extends StatelessWidget {
  static const String routeName = 'splash';

  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(child: Image.asset(AssetsManager.logo))
          .animate(
        onComplete: (controller) {
          if(FirebaseAuth.instance.currentUser==null){
            Navigator.pushReplacementNamed(context, LoginScreen.routeName);
          }else{
            Navigator.pushReplacementNamed(context, HomeScreen.routeNames);
          }
        },
      )
          .scale(duration: Duration(seconds: 1))
          .slide(duration: Duration(seconds: 1)),
    );
  }
}
