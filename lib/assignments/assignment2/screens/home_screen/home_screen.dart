import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/size.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/strings_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/shared_widgets/service_section.dart';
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(PixelSize.s20w),
          child: Column(
            crossAxisAlignment: .start,
            children: [TitleSection(), ServiceSection()],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(items: bottomNavBarItems),
    );
  }
}
