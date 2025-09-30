import 'package:evently/core/app_images.dart';
import 'package:evently/core/data/firebase/firebase_auth_service.dart';
import 'package:evently/l10n/translations/app_localizations.dart';
import 'package:evently/ui/auth/register.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../widgets/language_switch.dart';
import '../home/home_screen.dart';

class Login extends StatefulWidget {
  Login({super.key});

  static const String routeName = '/auth';

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  bool passwordVisible = true;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    AppLocalizations locale = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Form(
            key: formKey,
            child: ListView(
              children: [
                SizedBox(height: 60),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      AppImages.logo,
                      width: MediaQuery.of(context).size.width * 0.34,
                    ),
                  ],
                ),
                SizedBox(height: 24),
                TextFormField(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: emailController,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return locale.emailisrequired;
                    } else if (!RegExp(
                      r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
                    ).hasMatch(value)) {
                      return locale.entervalidemail;
                    } else {
                      return null;
                    }
                  },
                  decoration: InputDecoration(
                    hintText: locale.email,
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 16),
                TextFormField(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: passwordController,
                  obscureText: passwordVisible,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return locale.passwordisrequired;
                    } else if (!RegExp(
                      r"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$",
                    ).hasMatch(value)) {
                      return locale.entervalidpassword;
                    } else {
                      return null;
                    }
                  },
                  decoration: InputDecoration(
                    hintText: locale.password,
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: IconButton(
                      onPressed: () {
                        passwordVisible = !passwordVisible;
                        setState(() {});
                      },
                      icon: Icon(
                        passwordVisible
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                    ),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.forgetPassword,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColor.purple,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 16),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton(
                        onPressed: () async {
                          try {
                            setState(() {
                              isLoading = true;
                            });
                            if (formKey.currentState!.validate()) {
                              await FirebaseAuthService.auth
                                  .signInWithEmailAndPassword(
                                    email: emailController.text,
                                    password: passwordController.text,
                                  );
                              setState(() {
                                isLoading = false;
                              });
                              Navigator.pushReplacementNamed(
                                context,
                                Home.routeName,
                              );
                            }
                          } on Exception catch (e) {
                            if (kDebugMode) {
                              print(e);
                            }
                          } finally {
                            setState(() {
                              isLoading = false;
                            });
                          }
                        },
                        child: isLoading
                            ? CircularProgressIndicator(
                                color: AppColor.offWhite,
                              )
                            : Text(AppLocalizations.of(context)!.login),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(AppLocalizations.of(context)!.dontHaveAccount),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, Register.routeName);
                      },
                      child: Text(
                        AppLocalizations.of(context)!.createAccount,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: AppColor.purple,
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(AppImages.google, width: 30),
                            SizedBox(width: 10),
                            Text(AppLocalizations.of(context)!.google),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [LanguageSwitch()],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
