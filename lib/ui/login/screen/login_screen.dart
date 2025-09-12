import 'package:easy_localization/easy_localization.dart';
import 'package:evently_project/auth_helper.dart';
import 'package:evently_project/core/dialog_utils.dart';
import 'package:evently_project/core/resources/AssetsManager.dart';
import 'package:evently_project/core/resources/StringsManager.dart';
import 'package:evently_project/core/resources/constants.dart';
import 'package:evently_project/core/reusable_componets/custom_butten.dart';
import 'package:evently_project/core/reusable_componets/custom_field.dart';
import 'package:evently_project/ui/forget_password/Screen/forget_password_screen.dart';
import 'package:evently_project/ui/home/screen/home_screen.dart';
import 'package:evently_project/ui/register/screen/register_screen.dart';
import 'package:evently_project/model/user_dm.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

import '../../../core/reusable_componets/custom_switch.dart';
import '../../../themeprovide.dart';

class LoginScreen extends StatefulWidget {
  static const String routeName = "login";

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  int selectedlanguage = 0;

  late TextEditingController emailcontroller;
  late TextEditingController passwordcontroller;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  GoogleSignInService googleSignInService = GoogleSignInService();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailcontroller = TextEditingController();
    passwordcontroller = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailcontroller.dispose();
    passwordcontroller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    if (context.locale.languageCode == "ar") {
      selectedlanguage = 1;
    }
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Image.asset(AssetsManager.logo),
                  SizedBox(height: 24),
                  CustomField(
                    keyboard: TextInputType.emailAddress,
                    controller: emailcontroller,
                    hint: StringsManager.email.tr(),
                    prefix: AssetsManager.email,
                    validation: (value) {
                      if (value == null || value.isEmpty) {
                        return "shouldempty".tr();
                      }
                      if (!RegExp(emailRegex).hasMatch(value)) {
                        return "Email not valid";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  CustomField(
                    keyboard: TextInputType.visiblePassword,
                    controller: passwordcontroller,
                    hint: StringsManager.password.tr(),
                    prefix: AssetsManager.lock,
                    ispassword: true,
                    validation: (value) {
                      if (value == null || value.isEmpty) {
                        return "shouldempty".tr();
                      }
                      if (value.length < 0) {
                        return "Password must not be less than 8 charater";
                      }
                      return null; //password is correct
                    },
                  ),
                  SizedBox(height: 16),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          ForgetPasswordScreen.routeName,
                        );
                      },
                      child: Text(
                        "forgetPassword".tr(),
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontSize: 16,
                          decoration: TextDecoration.underline,
                          decorationColor: Theme.of(
                            context,
                          ).colorScheme.primary,
                          decorationThickness: 2,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                  Container(
                    width: double.infinity,
                    child: CustomButten("login".tr(), () {
                      signIn();
                    }),
                  ),
                  SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "dontHaveAccount".tr(),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            RegisterScreen.routeName,
                          );
                        },
                        child: Text(
                          "createaccount".tr(),
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(
                                fontSize: 16,
                                decoration: TextDecoration.underline,
                                decorationColor: Theme.of(
                                  context,
                                ).colorScheme.primary,
                                decorationThickness: 2,
                              ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () async {
                      UserDM? user = await googleSignInService
                          .signInWithGoogle();
                      if (user != null) {
                        Navigator.pushNamed(context, HomeScreen.routeNames);
                      }
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          AssetsManager.google,
                          height: 24,
                          width: 24,
                        ),
                        SizedBox(width: 10),
                        Text(StringsManager.loginwithgoogle),
                      ],
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 24),

                  CustomSwitch(
                    onChange: (value) {
                      setState(() {
                        selectedlanguage = value;
                        if (selectedlanguage == 1) {
                          context.setLocale(Locale("ar"));
                        } else {
                          context.setLocale(Locale("en"));
                        }
                      });
                    },
                    icons: [
                      SvgPicture.asset(AssetsManager.us, height: 30, width: 30),
                      //0
                      SvgPicture.asset(AssetsManager.eg, height: 30, width: 30),
                      //1
                    ],
                    current: selectedlanguage,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void signIn() async {
    if (formKey.currentState!.validate()) {
      try {
        DialogUtils.showLoadingDialog(context);
        var credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailcontroller.text.trim(),
          password: passwordcontroller.text,
        );
        Navigator.pop(context);
        Navigator.pushReplacementNamed(context, HomeScreen.routeNames);
      } on FirebaseAuthException catch (e) {
        Navigator.pop(context);
        if (e.code == 'user-not-found') {
          DialogUtils.showMessageDialog(
            context,
            'No user found for that email',
          );
          // dont forget translate
        } else if (e.code == 'Wrong - password') {
          DialogUtils.showMessageDialog(
            context,
            'Wrong password provider for that user',
          );
          // dont forget translate
        } else {
          DialogUtils.showMessageDialog(context, e.toString());
        }
      }
    }
  }
}
