import 'package:evently/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main (){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
     home: Scaffold(
       body: Center(
         child: Column(
           mainAxisAlignment: MainAxisAlignment.center,
           crossAxisAlignment: CrossAxisAlignment.center,
           children: [
           FilledButton(onPressed: (){}, child: Text("hello"),),
           OutlinedButton(onPressed: (){}, child: Text("hello"),),
           ElevatedButton(onPressed: (){}, child: Text("hello"),)
         ],),
       ),
     ),
    );
  }
}
