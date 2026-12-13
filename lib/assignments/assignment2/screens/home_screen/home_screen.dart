import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/assignment2_paths.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/size.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/strings_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/models/resturant_model.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/models/service_card_model.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/models/shortcut_card_model.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/shared_widgets/ads_section.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/shared_widgets/get_code.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/shared_widgets/popular_section.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/shared_widgets/service_section.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/shared_widgets/shortcuts.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/shared_widgets/title_section.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final List<BottomNavigationBarItem> bottomNavBarItems = [
    BottomNavigationBarItem(
      icon: Icon(Icons.home, semanticLabel: StringsManager.home),
      label: StringsManager.home,
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.category),
      label: StringsManager.categories,
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.delivery_dining),
      label: StringsManager.deliver,
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.shopping_cart),
      label: StringsManager.cart,
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person),
      label: StringsManager.profile,
    ),
  ];
  final List<ServiceCardModel> serviceProductsData = [
    ServiceCardModel(
      highLightText: 'Up to 50%',
      mainText: 'Food',
      imgPath: Assignment2Paths.burger,
    ),
    ServiceCardModel(
      highLightText: '20mins',
      mainText: 'Health & wellness',
      imgPath: Assignment2Paths.health,
    ),
    ServiceCardModel(
      highLightText: '15 mins',
      mainText: 'Groceries',
      imgPath: Assignment2Paths.groceries,
    ),
  ];

  final List<ShortcutCardModel> shortcutData = [
    ShortcutCardModel(imgPath: Assignment2Paths.logo, title: 'Past orders'),
    ShortcutCardModel(imgPath: Assignment2Paths.logo, title: 'Past orders'),
    ShortcutCardModel(imgPath: Assignment2Paths.logo, title: 'Past orders'),
    ShortcutCardModel(imgPath: Assignment2Paths.logo, title: 'Past orders'),
  ];
  final List<String> adsImagesPaths = [
    Assignment2Paths.adCover,
    Assignment2Paths.adCover,
    Assignment2Paths.adCover,
  ];
  final List<RestaurantCardModel> restaurantsData = [
    RestaurantCardModel(
      imgPath: Assignment2Paths.burger,
      name: 'Allo Beirut ',
      time: '32 mins',
    ),
    RestaurantCardModel(
      imgPath: Assignment2Paths.health,
      name: 'Laffah',
      time: '38 mins',
    ),
    RestaurantCardModel(
      imgPath: Assignment2Paths.groceries,
      name: 'Barbar ',
      time: '44 mins',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(PixelSize.s20w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                TitleSection(),
                ServiceSection(serviceCardData: serviceProductsData),
                GetCodeSection(),
                SizedBox(height: PixelSize.s14h),
                ShortcutsSection(shortcutCardData: shortcutData),
                AdsSection(imgPath: adsImagesPaths),
                PopularSection(restaurantData: restaurantsData),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(items: bottomNavBarItems),
    );
  }
}
