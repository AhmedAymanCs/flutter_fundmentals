import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/assignment2_paths.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/font_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/size.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/strings_manager.dart';

class TitleSection extends StatelessWidget {
  const TitleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(PixelSize.s17w),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            StringsManager.deliveringTo,
            style: TextStyle(
              fontSize: FontSize.s16,
              fontWeight: FontWeightManager.semiBold,
            ),
          ),
          Row(
            children: [
              Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    StringsManager.address,
                    style: TextStyle(
                      fontWeight: FontWeightManager.bold,
                      fontSize: FontSize.s20,
                    ),
                  ),
                  SizedBox(height: PixelSize.s7h),
                  Text(
                    StringsManager.hiName,
                    style: TextStyle(
                      fontWeight: FontWeightManager.bold,
                      fontSize: FontSize.s28,
                    ),
                  ),
                ],
              ),
              Spacer(),
              Image.asset(Assignment2Paths.profile),
            ],
          ),
        ],
      ),
    );
  }
}
