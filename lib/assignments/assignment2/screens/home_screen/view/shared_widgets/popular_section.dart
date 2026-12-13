import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/font_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/size.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/color_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/strings_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/widgets/title_text_widget.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/models/resturant_model.dart';

class PopularSection extends StatelessWidget {
  final List<RestaurantCardModel> restaurantData;
  const PopularSection({super.key, required this.restaurantData});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: PixelSize.s170h,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          TitleTextWidget(text: StringsManager.popular),
          SizedBox(height: PixelSize.s10h),
          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: restaurantData.length,
              separatorBuilder: (context, index) =>
                  SizedBox(width: PixelSize.s10h),
              itemBuilder: (context, index) =>
                  CardForRestaurant(data: restaurantData[index]),
            ),
          ),
        ],
      ),
    );
  }
}

class CardForRestaurant extends StatelessWidget {
  final RestaurantCardModel data;
  const CardForRestaurant({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: PixelSize.s70w,
      child: Column(
        children: [
          Container(
            height: PixelSize.s65h,
            width: PixelSize.s70w,
            padding: EdgeInsets.all(PixelSize.s5w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(PixelSize.s10h),
              border: Border.all(color: ColorsManager.lightGray),
            ),
            child: Image.asset(
              data.imgPath,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.broken_image),
            ),
          ),
          Text(
            data.name,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: ColorsManager.black,
              fontSize: FontSize.s14,
              fontWeight: FontWeightManager.regular,
            ),
          ),
          Row(
            mainAxisAlignment: .center,
            children: [
              Icon(Icons.access_time, size: FontSize.s14, color: Colors.grey),
              SizedBox(width: PixelSize.s5w),
              Text(data.time, style: TextStyle(color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}
