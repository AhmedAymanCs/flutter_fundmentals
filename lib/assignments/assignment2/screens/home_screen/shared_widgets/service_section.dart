import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/font_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/size.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/color_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/strings_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/models/service_card_model.dart';

class ServiceSection extends StatelessWidget {
  final List<ServiceCardModel> serviceCardData;
  const ServiceSection({super.key, required this.serviceCardData});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: PixelSize.s170h,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            StringsManager.service,
            style: TextStyle(
              fontWeight: FontWeightManager.bold,
              fontSize: FontSize.s20,
            ),
          ),
          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: serviceCardData.length,
              separatorBuilder: (context, index) =>
                  SizedBox(width: PixelSize.s10h),
              itemBuilder: (context, index) =>
                  CardForService(data: serviceCardData[index]),
            ),
          ),
        ],
      ),
    );
  }
}

class CardForService extends StatelessWidget {
  final ServiceCardModel data;
  const CardForService({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: PixelSize.s25w,
            vertical: PixelSize.s10h,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: ColorsManager.lightGray,
          ),
          child: Column(
            children: [
              Image.asset(
                data.imgPath,
                height: PixelSize.s50h,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.broken_image),
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: PixelSize.s5w),
          decoration: BoxDecoration(
            color: ColorsManager.primary,
            borderRadius: BorderRadius.circular(PixelSize.s10h),
          ),
          child: Text(
            data.highLightText,
            style: TextStyle(
              color: ColorsManager.white,
              fontSize: FontSize.s16,
              fontWeight: FontWeightManager.regular,
            ),
          ),
        ),
        SizedBox(
          width: PixelSize.s70w,
          child: Center(
            child: Text(
              data.mainText,
              style: TextStyle(
                color: ColorsManager.black,
                fontSize: FontSize.s14,
                fontWeight: FontWeightManager.regular,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
