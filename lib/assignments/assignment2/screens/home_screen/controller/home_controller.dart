import 'package:flutter_assignment1/assignments/assignment2/core/constants/assignment2_paths.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/models/home_data_model.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/models/resturant_model.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/models/service_card_model.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/models/shortcut_card_model.dart';

class HomeController {
  HomeDataModel getHomeData() {
    return HomeDataModel(
      serviceProductsData: [
        ServiceCardModel(
          highLightText: 'Up to 50%',
          mainText: 'Food',
          imgPath: Assignment2Paths.burger,
        ),
        ServiceCardModel(
          highLightText: '20 mins',
          mainText: 'Health & wellness',
          imgPath: Assignment2Paths.health,
        ),
        ServiceCardModel(
          highLightText: '15 mins',
          mainText: 'Groceries',
          imgPath: Assignment2Paths.groceries,
        ),
      ],
      shortcutData: List.generate(
        4,
        (_) => ShortcutCardModel(
          imgPath: Assignment2Paths.logo,
          title: 'Past orders',
        ),
      ),
      adsImagesPaths: List.filled(3, Assignment2Paths.adCover),
      restaurantsData: [
        RestaurantCardModel(
          imgPath: Assignment2Paths.burger,
          name: 'Allo Beirut',
          time: '32 mins',
        ),
        RestaurantCardModel(
          imgPath: Assignment2Paths.health,
          name: 'Laffah',
          time: '38 mins',
        ),
        RestaurantCardModel(
          imgPath: Assignment2Paths.groceries,
          name: 'Barbar',
          time: '44 mins',
        ),
      ],
    );
  }
}
