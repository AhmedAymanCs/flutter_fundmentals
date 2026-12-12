import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/assignment2_paths.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/color_manager.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Center(child: Image.asset(Assignment2Paths.logo)),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorsManager.primary,
            ),
            onPressed: () {},
            child: Text('Start', style: TextStyle(color: ColorsManager.white)),
          ),
        ],
      ),
    );
  }
}
