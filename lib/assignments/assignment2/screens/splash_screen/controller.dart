import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/methods/methods.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/routes/routes.dart';

class SplashController {
  static void navToHome(BuildContext context) {
    Methods.navToAndRemoveUntil(context, Routes.home);
  }
}
