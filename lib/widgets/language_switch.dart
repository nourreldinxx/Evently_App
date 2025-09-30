import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evently/core/app_images.dart';
import 'package:evently/core/providers/app_config_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LanguageSwitch extends StatefulWidget {
  const LanguageSwitch({super.key});

  @override
  State<LanguageSwitch> createState() => _LanguageSwitchState();
}

class _LanguageSwitchState extends State<LanguageSwitch> {
  late AppConfigProvider appConfigProvider;
  @override
  Widget build(BuildContext context) {
    appConfigProvider = Provider.of(context);
    return AnimatedToggleSwitch<String>.rolling(
        current: appConfigProvider.locale,
        values: ["en","ar"],
        onChanged: (value){
          appConfigProvider.changeLocale(value);
        },
        style: ToggleStyle(
          borderColor: Theme.of(context).colorScheme.primary,
          indicatorColor: Theme.of(context).colorScheme.primary,),
        indicatorIconScale: 1.8,
        iconBuilder: (value,bool selected ) {
          if (value == "en") {
            return Image.asset(AppImages.lr);
          }
          else{
            return Image.asset(AppImages.eg);
          }
        }


    );
  }
}
