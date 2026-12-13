import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/assignment2_paths.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/font_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/size.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/color_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/strings_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/widgets/title_text_widget.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/models/shortcut_card_model.dart';

class ShortcutsSection extends StatelessWidget {
  final List<ShortcutCardModel> shortcutCardData;
  const ShortcutsSection({super.key, required this.shortcutCardData});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: PixelSize.s170h,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          TitleTextWidget(text: StringsManager.shortcuts),
          SizedBox(height: PixelSize.s20h),
          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: shortcutCardData.length,
              separatorBuilder: (context, index) =>
                  SizedBox(width: PixelSize.s10h),
              itemBuilder: (context, index) => ShortcutsCard(),
            ),
          ),
        ],
      ),
    );
  }
}

class ShortcutsCard extends StatelessWidget {
  const ShortcutsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          alignment: Alignment.center,
          height: PixelSize.s65h,
          width: PixelSize.s65w,
          decoration: BoxDecoration(
            color: ColorsManager.lightPeach,
            borderRadius: BorderRadius.circular(PixelSize.s10h),
          ),
          child: Image.asset(
            Assignment2Paths.logo,
            height: PixelSize.s35h,
            width: PixelSize.s35h,
            fit: BoxFit.contain,
          ),
        ),
        Text(
          'Must-tries',
          style: TextStyle(
            fontSize: FontSize.s12,
            fontWeight: FontWeightManager.semiBold,
          ),
        ),
      ],
    );
  }
}
