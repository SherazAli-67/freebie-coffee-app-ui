import 'package:flutter/material.dart';
import 'package:freebie_coffee_app_ui/constants/string_const.dart';
import 'package:freebie_coffee_app_ui/core/app_colors.dart';
import 'package:freebie_coffee_app_ui/routing/router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: StringConst.appTitle,
      theme: ThemeData(
        brightness: .dark,
        fontFamily: 'Gilroy',
        scaffoldBackgroundColor: AppColors.scaffoldBg,
        colorScheme: .dark(
          primary: AppColors.gold,
          surface: AppColors.scaffoldBg,
        ),
      ),
      routerConfig: router,
      builder: (ctx, child) => child!,
    );
  }
}
