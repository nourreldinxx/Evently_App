import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/widgets/language_switch.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../core/app_images.dart';
import '../../core/data/firebase/firebase_auth_service.dart';
import '../../l10n/translations/app_localizations.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  static const String routeName = '/register';

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  TextEditingController nameController = TextEditingController();

  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  TextEditingController rePasswordController = TextEditingController();
  bool passwordVisible = true;
  bool rePasswordVisible = true;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isLoading= false;

  @override
  Widget build(BuildContext context) {
    var locale = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(locale.register),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Form(
            key: formKey,

            child: ListView(
              children: [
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
                  validator: (value) {
                    if (value!.isEmpty) {
                      return locale.nameisrequired;
                    } else if (!RegExp(r"^[a-zA-Z]{2,50}").hasMatch(value)) {
                      return locale.entervalidname;
                    }
                    return null;
                  },
                  controller: nameController,
                  decoration: InputDecoration(
                    hintText: locale.username,
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 16),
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
                        return  locale.entervalidpassword;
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
                TextFormField(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: rePasswordController,
                  obscureText: rePasswordVisible,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return locale.passwordisrequired;
                    } else if (value != passwordController.text) {
                      return locale.passwordsdontmatch;
                    } else {
                      return null;
                    }
                  },
                  decoration: InputDecoration(
                    hintText: locale.repassword,
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: IconButton(
                      onPressed: () {
                        rePasswordVisible = !rePasswordVisible;
                        setState(() {});
                      },
                      icon: Icon(
                        rePasswordVisible
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                    ),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton(
                        onPressed: () async {
                          if (formKey.currentState!.validate()) {
                            try {
                              setState(() {
                                isLoading=true;
                              });
                              await FirebaseAuthService.createAccountWithEmailAndPassword(
                                name: nameController.text,
                                email: emailController.text,
                                password: passwordController.text,
                              );
                              setState(() {
                                isLoading=false;
                              });
                              Navigator.pop(context);
                            } catch (e) {
                              if (kDebugMode) {
                                print(e);
                              }
                            }finally{
                              setState(() {
                                isLoading=false;
                              });                            }

                          }
                        },
                        child: isLoading?CircularProgressIndicator(color: AppColor.offWhite,):Text(locale.createAccount),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Text.rich(
                  textAlign: TextAlign.center,
                  TextSpan(
                    text: locale.alreadyhaveaccount,
                    style: TextStyle(fontSize: 16),
                    children: [
                      TextSpan(text: " "),
                      TextSpan(
                        text: locale.login,
                        style: Theme.of(
                          context,
                        ).textTheme.labelMedium!.copyWith(fontSize: 16),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.pop(context);
                          },
                      ),
                    ],
                  ),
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
