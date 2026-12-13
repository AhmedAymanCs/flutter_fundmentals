import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/size.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/strings_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/controller/home_controller.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/models/home_data_model.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/view/shared_widgets/ads_section.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/view/shared_widgets/get_code.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/view/shared_widgets/popular_section.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/view/shared_widgets/service_section.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/view/shared_widgets/shortcuts.dart';
import 'package:flutter_assignment1/assignments/assignment2/screens/home_screen/view/shared_widgets/title_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController controller = HomeController();
  late final HomeDataModel data;

  @override
  void initState() {
    data = controller.getHomeData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(PixelSize.s20w),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              TitleSection(),
              ServiceSection(serviceCardData: data.serviceProductsData),
              GetCodeSection(),
              SizedBox(height: PixelSize.s14h),
              ShortcutsSection(shortcutCardData: data.shortcutData),
              AdsSection(imgPath: data.adsImagesPaths),
              PopularSection(restaurantData: data.restaurantsData),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: StringsManager.home,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.category),
            label: StringsManager.categories,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.delivery_dining),
            label: StringsManager.deliver,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.shopping_cart),
            label: StringsManager.cart,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person),
            label: StringsManager.profile,
          ),
        ],
      ),
    );
  }
}
