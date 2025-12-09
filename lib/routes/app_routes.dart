import 'package:flutter/material.dart';
import '../screens/login_screen.dart';
import '../screens/home_screen.dart';

class AppRoutes {
  static const login = "/login";
  static const home = "/home";

  static Map<String, Widget Function(BuildContext context)> routes = {
    login: (_) => const LoginScreen(),
    home: (_) => const HomeScreen(),
  };
}
