import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/font_manager.dart';

class TitleTextWidget extends StatelessWidget {
  final String text;
  const TitleTextWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      '$text :',
      style: TextStyle(
        fontWeight: FontWeightManager.bold,
        fontSize: FontSize.s20,
      ),
    );
  }
}
