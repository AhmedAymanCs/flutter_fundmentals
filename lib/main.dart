import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment1/movie_screen/movie_screen.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/routes/app_router.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/routes/routes.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/theme/app_theme.dart';
import 'package:flutter_assignment1/tasks/dashboard_screen.dart';
import 'package:flutter_assignment1/tasks/home_screen.dart';
import 'package:flutter_assignment1/tasks/profile_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        theme: AppTheme.lightThemeData,
        themeMode: ThemeMode.light,
        debugShowCheckedModeBanner: false,
        onGenerateRoute: AppRouter.onGenerateRoute,
        initialRoute: Routes.splash,
      ),
    );
  }
}
