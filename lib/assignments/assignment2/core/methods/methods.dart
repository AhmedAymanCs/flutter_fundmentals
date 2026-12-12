import 'package:flutter/material.dart';

class Methods {
  static void navToAndRemoveUntil(BuildContext context, String route) {
    Navigator.pushNamedAndRemoveUntil(context, route, (_) => false);
  }
}
