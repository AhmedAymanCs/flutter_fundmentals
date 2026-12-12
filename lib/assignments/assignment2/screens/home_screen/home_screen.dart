import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/strings_manager.dart';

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
      bottomNavigationBar: BottomNavigationBar(items: bottomNavBarItems),
    );
  }
}
