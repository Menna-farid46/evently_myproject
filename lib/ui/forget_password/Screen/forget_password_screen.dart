import 'package:easy_localization/easy_localization.dart';
import 'package:evently_project/core/dialog_utils.dart';
import 'package:evently_project/core/resources/AssetsManager.dart';
import 'package:evently_project/core/reusable_componets/custom_butten.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../core/resources/StringsManager.dart';
import '../../../core/resources/constants.dart';
import '../../../core/reusable_componets/custom_field.dart';

class ForgetPasswordScreen extends StatefulWidget {
  static const String routeName="forgetpass";
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
   GlobalKey<FormState> formkey=GlobalKey<FormState>();
  late TextEditingController emailcontroller;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailcontroller=TextEditingController();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailcontroller.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("forgetPassword".tr()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Form(
            key: formkey,
            child: Column(
              children: [
                Image.asset(AssetsManager.forgetPass),
                SizedBox(height: 24,),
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
                SizedBox(height: 24,),
                Container(width: double.infinity,
                    child: CustomButten("repassword".tr(), (){
                      resetPassword();
                      //rsestpasswordfunction
                      //dont forget try catch
                    }))
              ],
            ),
          ),
        ),
      ),
    );
  }
  resetPassword() async {
    if(formkey.currentState!.validate()){
      try{
        DialogUtils.showLoadingDialog(context);
        await FirebaseAuth.instance.sendPasswordResetEmail(email: emailcontroller.text.trim());
        Navigator.pop(context);
      }on FirebaseAuthException catch(e){
        Navigator.pop(context);
        print(e.code);
        if(e.code=='user-not-found'){
          DialogUtils.showMessageDialog(context, 'User not found');
        }
      }
    }
  }
}
