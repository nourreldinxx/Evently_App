import 'package:evently/core/app_images.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../../l10n/translations/app_localizations.dart';
import '../auth/login.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});
  static const String routeName = '/onboarding';

  @override
  Widget build(BuildContext context) {
    final List<PageViewModel> onBoardingPages = [
      PageViewModel(
        titleWidget: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0),
          child: Image.asset(AppImages.horizontalLogo),
        ),
        bodyWidget: Column(
          children: [
            Image.asset(
              AppImages.intro_2,
            ),
            const SizedBox(height: 60),
            Row(
              children: [
                Text(
                  AppLocalizations.of(context)!.intro1,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 50),
        Text(
          AppLocalizations.of(context)!.intro1Message,
          style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
      PageViewModel(
        titleWidget: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0),
          child: Image.asset(AppImages.horizontalLogo),
        ),
        bodyWidget: Column(
          children: [
            Image.asset(
              AppImages.intro_3,
            ),
            const SizedBox(height: 60),
            Row(
              children: [
                Text(
                  AppLocalizations.of(context)!.intro2,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 50),
            Text(
                AppLocalizations.of(context)!.intro2Message,
                style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
      PageViewModel(
        titleWidget: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0),
          child: Image.asset(AppImages.horizontalLogo),
        ),
        bodyWidget: Column(
          children: [
            Image.asset(
              AppImages.intro_4,
            ),
            const SizedBox(height: 60),
            Row(
              children: [
                Text(
                  AppLocalizations.of(context)!.intro3,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 50),
            Text(
                AppLocalizations.of(context)!.intro3Message,
                style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),

    ];

    return IntroductionScreen(
      pages: onBoardingPages,
      showNextButton: true,
      showBackButton: true,
      next: const  Icon(Icons.arrow_circle_right_outlined,size: 40,),
      done: const  Icon(Icons.arrow_circle_right_outlined,size: 40,),
      back: const Icon(Icons.arrow_circle_left_outlined,size: 40,),
      onDone: () {
        Navigator.pushReplacementNamed(context, Login.routeName);
      },
    );
  }
}