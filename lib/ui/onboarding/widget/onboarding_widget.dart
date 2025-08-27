import 'package:evently_project/core/resources/AssetsManager.dart';
import 'package:evently_project/model/onboarding_model/onboarding_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../themeprovide.dart';

class OnboardingWidget extends StatelessWidget {
  final onboarding Onboarding;
OnboardingWidget({required this.Onboarding});
  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);

    return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image.asset(Onboarding.image, height: 357, width: 357),
          SizedBox(height: 39),
          Container(
            alignment: AlignmentDirectional.centerStart,
            child: Text(

              Onboarding.title,
              style: Theme.of(
                context,
              ).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 39),
          Text(Onboarding.Desc,
          style:  Theme.of(context).textTheme.bodySmall,),
        ],
      );
  }
}
