import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/routes/routes.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/home_screen.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/splash_screen/splash_screen.dart';

class AppRouter {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case Routes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('Not Found : ${settings.name}')),
          ),
        );
    }
  }
}
