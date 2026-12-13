import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/assignment2_paths.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/font_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/size.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/color_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/strings_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/splash_screen/splash_controller.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Center(child: Image.asset(Assignment2Paths.logo)),
          SizedBox(height: PixelSize.s170h),
          Container(
            width: double.infinity,
            margin: EdgeInsets.all(PixelSize.s17w),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorsManager.primary,
              ),
              onPressed: () {
                SplashController.navToHome(context);
              },
              child: Text(
                StringsManager.start,
                style: TextStyle(
                  color: ColorsManager.white,
                  fontWeight: FontWeightManager.bold,
                  fontSize: FontSize.s20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
