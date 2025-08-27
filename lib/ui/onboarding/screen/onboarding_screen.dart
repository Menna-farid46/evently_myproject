import 'package:evently_project/core/resources/AssetsManager.dart';
import 'package:evently_project/model/onboarding_model/onboarding_model.dart';
import 'package:evently_project/ui/onboarding/widget/onboarding_widget.dart';
import 'package:evently_project/ui/start/screen/start_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../core/resources/constants.dart' as themeProvider;
import '../../../themeprovide.dart';

class OnboardingScreen extends StatefulWidget {
  static const String routeName = "onboarding";

  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController pagecontroller = PageController();
  int currentPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    final List<onboarding> onboalist = [
      onboarding(
        title: "Find Events That Inspire You",
        image: AssetsManager.screen2,
        Desc:
        "Dive into a world of events crafted to fit your unique interests. Whether you're into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.",
      ),
      onboarding(
        title: "Effortless Event Planning",
        image:themeProvider.themeMode == ThemeMode.dark
            ? AssetsManager.darkscreen1
            : AssetsManager.screen1,
        Desc:
        "Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we’ve got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.",
      ),
      onboarding(
        title: "Connect with Friends & Share Moments",
        image: themeProvider.themeMode == ThemeMode.dark
            ? AssetsManager.darkscreen2
            : AssetsManager.screen3,
        Desc:
        "Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.",
      ),
    ];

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
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Expanded(
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: PageView.builder(
                  scrollDirection: Axis.horizontal,
                  controller: pagecontroller,
                  itemCount: onboalist.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentPageIndex = index;
                    });
                  },
                  itemBuilder: (context, index) =>
                      OnboardingWidget(Onboarding: onboalist[index]),
                ),
              ),
            ),
            SizedBox(height: 37),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [


                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  child: IconButton(
                    onPressed: () {

                      if (currentPageIndex > 0) {
                      pagecontroller.previousPage(
                      duration: const Duration(milliseconds: 400),
                     curve: Curves.easeInOut);
                      }; },
                    icon: Icon(Icons.arrow_back),
                  ),
                ),


                SmoothPageIndicator(
                  controller: pagecontroller, // PageController
                  count: onboalist.length,
                  effect: ExpandingDotsEffect(
                    activeDotColor: Theme.of(context).colorScheme.primary,
                    dotHeight: 10,
                    dotColor: Theme.of(context).colorScheme.primary,
                    dotWidth: 10,
                  ), // your preferred effect
                  onDotClicked: (index) {},
                ),


                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  child: IconButton(
                    onPressed: () {
                      if (currentPageIndex == onboalist.length - 1) {
                        Navigator.pushReplacementNamed(context, StartScreen.routeName);
                      } else {
                        pagecontroller.nextPage(
                          duration: Duration(milliseconds: 500),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    icon: Icon(Icons.arrow_forward),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
