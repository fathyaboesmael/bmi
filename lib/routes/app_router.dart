import 'package:bmi/routes/app_routes.dart';
import 'package:bmi/screens/bmi_home_screen.dart';
import 'package:bmi/screens/bmi_result_screen.dart';
import 'package:flutter/material.dart';

abstract final class AppRouter {
  static final Map<String, Widget Function(dynamic)> routes = {
    AppRoutes.bmiHomeScreen: (context) => BmiHomeScreen(),
    AppRoutes.bmiResultScreen: (context) => BmiResultScreen(),
  };
}
