import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/assignment2_paths.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/font_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/color_manager.dart';

class GetCodeSection extends StatelessWidget {
  const GetCodeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: ColorsManager.shadow,
            blurRadius: 8,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Image.asset(Assignment2Paths.code),
          Column(
            crossAxisAlignment: .start,
            mainAxisAlignment: .center,
            children: [
              Text(
                'Got a code !',
                style: TextStyle(
                  fontWeight: FontWeightManager.bold,
                  fontSize: FontSize.s14,
                ),
              ),
              Text(
                'Add your code and save on your order',
                style: TextStyle(
                  fontWeight: FontWeightManager.regular,
                  fontSize: FontSize.s12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
