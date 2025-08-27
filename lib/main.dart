import 'package:easy_localization/easy_localization.dart';
import 'package:evently_project/core/remote/local/PrefsManager.dart';
import 'package:evently_project/core/resources/Appstyle.dart';
import 'package:evently_project/core/resources/ColorsManager.dart';
import 'package:evently_project/core/resources/constants.dart';
import 'package:evently_project/themeprovide.dart';
import 'package:evently_project/ui/forget_password/Screen/forget_password_screen.dart';
import 'package:evently_project/ui/home/screen/home_screen.dart';
import 'package:evently_project/ui/login/screen/login_screen.dart';
import 'package:evently_project/ui/onboarding/screen/onboarding_screen.dart';
import 'package:evently_project/ui/register/screen/register_screen.dart';
import 'package:evently_project/ui/splash/screen/splash_screen.dart';
import 'package:evently_project/ui/start/screen/start_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';


void main()async {
  WidgetsFlutterBinding.ensureInitialized();//vip
   await PrefsManager.init();
   await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(ChangeNotifierProvider(
      create: (context) => ThemeProvider()..initTheme(),//new
      child: EasyLocalization(
        path: "assets/translation",
          startLocale: Locale("en"),
          supportedLocales: [
            Locale("en"),
            Locale("ar")
          ],
          fallbackLocale: Locale("en"),
          child: const MyApp())));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvide=Provider.of<ThemeProvider>(context);
    return MaterialApp(
      title: 'Flutter Demo',
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,

      themeMode: themeProvide.themeMode,
      theme: AppStyles.lightTheme,
      darkTheme: AppStyles.darkTheme,

      debugShowCheckedModeBanner: false,
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (_) => SplashScreen(),
        StartScreen.routeName: (_) => StartScreen(),
        LoginScreen.routeName: (_) => LoginScreen(),
        ForgetPasswordScreen.routeName:(_)=>ForgetPasswordScreen(),
        RegisterScreen.routeName:(_)=>RegisterScreen(),
        OnboardingScreen.routeName:(_)=>OnboardingScreen(),
        HomeScreen.routeNames:(_)=>HomeScreen()
      },
    );
  }
}
