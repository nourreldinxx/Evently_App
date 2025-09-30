import 'package:evently/ui/auth/register.dart';
import 'package:evently/ui/home/home_screen.dart';
import 'package:evently/ui/onboarding/on_boarding.dart';
import 'package:evently/core/theme/app_theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'ui/auth/Login.dart';
import 'ui/setup/set_up.dart';
import 'core/providers/app_config_provider.dart';
import 'firebase_options.dart';
import 'l10n/translations/app_localizations.dart';

void main () async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  var user=FirebaseAuth.instance.currentUser;
  runApp(ChangeNotifierProvider(
    create: (context)=>AppConfigProvider(),
    child: MyApp(loggedIn: user!=null),
  )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.loggedIn});
  final bool loggedIn;

  @override
  Widget build(BuildContext context) {
    return Consumer<AppConfigProvider>(
      builder: (context,appConfig,child)=> MaterialApp(
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: appConfig.themeMode,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: Locale(appConfig.locale),
        debugShowCheckedModeBanner: false,
        routes: {
          SetUp.routeName : (_)=>SetUp(),
          OnBoarding.routeName : (_)=>OnBoarding(),
          Login.routeName : (_)=>Login(),
          Register.routeName : (_)=>Register(),
          Home.routeName : (_)=>Home(),
        },
        initialRoute: loggedIn?Home.routeName:SetUp.routeName,
      ),
    );
  }
}
