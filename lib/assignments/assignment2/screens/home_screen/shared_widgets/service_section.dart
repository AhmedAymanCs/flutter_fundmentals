import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/font_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/size.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/color_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/strings_manager.dart';

class ServiceSection extends StatelessWidget {
  const ServiceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          StringsManager.service,
          style: TextStyle(
            fontWeight: FontWeightManager.bold,
            fontSize: FontSize.s20,
          ),
        ),
        CardForService(),
      ],
    );
  }
}

class CardForService extends StatelessWidget {
  const CardForService({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: PixelSize.s70h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: ColorsManager.lightGray,
          ),
          child: Column(),
        ),
      ],
    );
  }
}
