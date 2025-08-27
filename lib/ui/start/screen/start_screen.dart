import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:evently_project/core/resources/AssetsManager.dart';
import 'package:evently_project/core/resources/ColorsManager.dart';
import 'package:evently_project/core/resources/StringsManager.dart';
import 'package:evently_project/core/resources/constants.dart';
import 'package:evently_project/core/reusable_componets/custom_butten.dart';
import 'package:evently_project/core/reusable_componets/custom_switch.dart';
import 'package:evently_project/themeprovide.dart';
import 'package:evently_project/ui/login/screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class StartScreen extends StatefulWidget {
  static const String routeName = 'start';

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  int selectedlanguage = 0;

  int selectedtheme = 0;

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    if(themeProvider.themeMode==ThemeMode.dark){
      selectedtheme=1;
    }
    if(context.locale.languageCode=="ar"){
      selectedlanguage=1;
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Image.asset(
          AssetsManager.logobar,
          height: 50,
          fit: BoxFit.fitHeight,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Center(
                child: Image.asset(
                  themeProvider.themeMode == ThemeMode.dark
                      ? AssetsManager.startDark
                      : AssetsManager.startLight,
                  fit: BoxFit.fitHeight,
                ),
              ),
            ),
            SizedBox(height: 28),
            Text(
              "startTitle".tr(),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: ColorsManager.primarycolor,
              ),
            ),
            SizedBox(height: 28),
            Text(
              "startDesc".tr(),
              style: Theme.of(context).textTheme.bodySmall,
            ),

            SizedBox(height: 28),
            Row(
              children: [
                Expanded(
                  child: Text(
                    "language".tr(),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                CustomSwitch(
                  onChange: (value) {
                    setState(() {
                      selectedlanguage = value;
                      if(selectedlanguage==1){
                        context.setLocale(Locale("ar"));
                      }else{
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
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    "theme".tr(),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                CustomSwitch(
                  onChange: (value) {
                    setState(() {
                      selectedtheme = value;
                      if (selectedtheme == 1) {
                        themeProvider.changeTheme(ThemeMode.dark);
                      } else {
                        themeProvider.changeTheme(ThemeMode.light);
                      }
                    });
                  },
                  icons: [
                    SvgPicture.asset(
                      AssetsManager.sun,
                      height: 30,
                      width: 30,
                      colorFilter: ColorFilter.mode(
                        selectedtheme == 0
                            ? Theme.of(context).colorScheme.onPrimary
                            : ColorsManager.primarycolor,
                        BlendMode.srcIn,
                      ),
                    ),
                    //0
                    SvgPicture.asset(
                      AssetsManager.moon,
                      height: 30,
                      width: 30,
                      colorFilter: ColorFilter.mode(
                        selectedtheme == 1
                            ? Theme.of(context).colorScheme.onPrimary
                            : ColorsManager.primarycolor,
                        BlendMode.srcIn,
                      ),
                      //1
                    ),
                  ],
                  current: selectedtheme,
                ),
              ],
            ),
            Container(
              width: double.infinity,
              child: CustomButten( "letsstart".tr(), () {
                Navigator.pushReplacementNamed(context, LoginScreen.routeName);
              }),
            ),
          ],
        ),
      ),
    );
  }
}
