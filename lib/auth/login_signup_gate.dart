import '../screens/login_screen.dart';
import '../screens/signup_screen.dart';
import 'package:flutter/material.dart';

class LoginSignupGate extends StatefulWidget {
  const LoginSignupGate({super.key});

  @override
  State<LoginSignupGate> createState() => _LoginSignupGateState();
}

class _LoginSignupGateState extends State<LoginSignupGate> {
  bool showLoginScreen = true;

  void switchScreens() {
    setState(() {
      showLoginScreen = !showLoginScreen;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showLoginScreen) {
      return LoginScreen(navigateCallBack: switchScreens);
    } else {
      return SignUpScreen(navigateCallBack: switchScreens);
    }
  }
}
