import 'package:flutter_assignment1/assignments/assignment2/features/home/models/resturant_model.dart';
import 'package:flutter_assignment1/assignments/assignment2/features/home/models/service_card_model.dart';
import 'package:flutter_assignment1/assignments/assignment2/features/home/models/shortcut_card_model.dart';

class HomeDataModel {
  final List<ServiceCardModel> serviceProductsData;
  final List<ShortcutCardModel> shortcutData;
  final List<String> adsImagesPaths;
  final List<RestaurantCardModel> restaurantsData;
  HomeDataModel({
    required this.serviceProductsData,
    required this.shortcutData,
    required this.adsImagesPaths,
    required this.restaurantsData,
  });
}
