import 'package:easy_localization/easy_localization.dart';
import 'package:evently_project/core/dialog_utils.dart';
import 'package:evently_project/core/remote/network/Firestore.dart';
import 'package:evently_project/model/user_dm.dart';
import 'package:evently_project/ui/home/screen/home_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../../core/resources/AssetsManager.dart';
import '../../../core/resources/StringsManager.dart';
import '../../../core/resources/constants.dart';
import '../../../core/reusable_componets/custom_butten.dart';
import '../../../core/reusable_componets/custom_field.dart';
import '../../../core/reusable_componets/custom_switch.dart';
import '../../../themeprovide.dart';
import '../../forget_password/Screen/forget_password_screen.dart';

class RegisterScreen extends StatefulWidget {
  static const String routeName = "register";

  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  int selectedlanguage = 0;
  late TextEditingController emailcontroller;
  late TextEditingController passwordcontroller;
  late TextEditingController namecontroller;
  late TextEditingController repasscontroller;

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailcontroller = TextEditingController();
    passwordcontroller = TextEditingController();
    namecontroller = TextEditingController();
    repasscontroller = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailcontroller.dispose();
    passwordcontroller.dispose();
    namecontroller.dispose();
    repasscontroller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    if (context.locale.languageCode == "ar") {
      selectedlanguage = 1;
    }
    return Scaffold(
      appBar: AppBar(title: Text("register".tr())),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Image.asset(AssetsManager.logo),
                    SizedBox(height: 24),
                    CustomField(
                      hint: "name".tr(),
                      prefix: AssetsManager.person,
                      controller: namecontroller,
                      validation: (value) {
                        if (value == null || value.isEmpty) {
                          return "shouldempty".tr();
                        }
                        return null;
                      },
                      keyboard: TextInputType.name,
                    ),
                    SizedBox(height: 16),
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
                    CustomField(
                      keyboard: TextInputType.visiblePassword,
                      controller: repasscontroller,
                      hint: "repassword".tr(),
                      prefix: AssetsManager.lock,
                      ispassword: true,
                      validation: (value) {
                        if (value != passwordcontroller.text) {
                          return "Must be same";
                        }
                        return null; //password is correct
                      },
                    ),
                    SizedBox(height: 16),

                    Container(
                      width: double.infinity,
                      child: CustomButten("register".tr(), () {
                        if (formKey.currentState!.validate()) {
                          createAccount();
                        }
                        ; //true false
                      }),
                    ),
                    SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "alreadyHaveAccount".tr(),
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
                            "login".tr(),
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
                        SvgPicture.asset(
                          AssetsManager.us,
                          height: 30,
                          width: 30,
                        ),
                        //0
                        SvgPicture.asset(
                          AssetsManager.eg,
                          height: 30,
                          width: 30,
                        ),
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
      ),
    );
  }

  createAccount() async {//copy except var
    try {
      DialogUtils.showLoadingDialog(context);
     var credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailcontroller.text.trim(),
        password: passwordcontroller.text,
      );
await FirestoreManager.createUser(UserDM(
  id: credential.user?.uid,
  email: emailcontroller.text,
  name: namecontroller.text,
));
     Navigator.pop(context);//لو دخل catch كدا مش هينفذ line دا
      Navigator.pushNamedAndRemoveUntil(context, HomeScreen.routeNames,(route) => false,);//new هشيل backbutton in homescreen
    } on FirebaseAuthException catch (e) {
      Navigator.pop(context);//exception معين
      if (e.code == 'weak-password') {
        DialogUtils.showMessageDialog(context,  "passwordWeak".tr());
      } else if (e.code == 'email-already-in-use') {
        DialogUtils.showMessageDialog(context,  "email already exist".tr());
      }
      else{
        DialogUtils.showMessageDialog(context,  e.toString());

      }
    } catch (e) {//any exception
      print(e.toString());
      DialogUtils.showMessageDialog(context,  e.toString());

    }
  }
}
