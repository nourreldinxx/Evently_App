import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evently/core/providers/app_config_provider.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeSwitch extends StatefulWidget {
  const ThemeSwitch({super.key});

  @override
  State<ThemeSwitch> createState() => _ThemeSwitchState();
}

class _ThemeSwitchState extends State<ThemeSwitch> {
  late AppConfigProvider appConfigProvider;
  @override
  Widget build(BuildContext context) {
    appConfigProvider = Provider.of(context);
    return AnimatedToggleSwitch<ThemeMode>.rolling(
        current: appConfigProvider.themeMode,
        onChanged: (theme){
          appConfigProvider.changeTheme(theme);
        },
        values: [ThemeMode.light,ThemeMode.dark],
        style: ToggleStyle(
          borderColor: Theme.of(context).colorScheme.primary,
          indicatorColor: Theme.of(context).colorScheme.primary,),
        iconBuilder: (value,bool selected ) {
          if (value == ThemeMode.light) {
            return Icon(Icons.light_mode,color: AppColor.offWhite,);
          }
          else{
            return Icon(Icons.dark_mode);
          }
        },
    );
  }
}
