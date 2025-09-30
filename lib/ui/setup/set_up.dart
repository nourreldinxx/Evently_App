import 'package:evently/core/app_images.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/widgets/language_switch.dart';
import 'package:evently/widgets/theme_switch.dart';
import 'package:flutter/material.dart';

import '../../l10n/translations/app_localizations.dart';
import '../onboarding/on_boarding.dart';


class SetUp extends StatefulWidget {
  const SetUp({super.key});

  static const String routeName = '/setup';

  @override
  State<SetUp> createState() => _SetUpState();
}

class _SetUpState extends State<SetUp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Image.asset(AppImages.horizontalLogo, height: 80)],
              ),
              Expanded(child: Image.asset(AppImages.intro_1)),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  AppLocalizations.of(context)!.personalizeYourExperience,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: AppColor.purple,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 25),
              Text(
                AppLocalizations.of(context)!.personalizeYourExperienceMessage,
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge,
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Text(
                    AppLocalizations.of(context)!.theme,
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(color: AppColor.purple),
                  ),
                  Spacer(),
                  ThemeSwitch()
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Text(
                    AppLocalizations.of(context)!.language,
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(color: AppColor.purple),
                  ),
                  Spacer(),
                  LanguageSwitch()
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        Navigator.pushNamed(context, OnBoarding.routeName);
                      },
                      child: Text(AppLocalizations.of(context)!.letsGo),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
