import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_electronics/pages/login_page.dart';
import 'package:smart_electronics/pages/onboarding_page.dart';
import 'package:smart_electronics/pages/sign_up_page.dart';
import 'package:smart_electronics/pages/splash_page.dart';



class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Electronics',
      home: const OnboardingPage(),
      routes : {
        '/login':(context) => const LoginPage(),
      }
    );
  }
}