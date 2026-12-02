import 'package:bmi/routes/app_router.dart';
import 'package:bmi/routes/app_routes.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.bmiHomeScreen,
      routes: AppRouter.routes,
    );
  }
}
