import 'package:flutter/material.dart';
import 'package:freebie_coffee_app_ui/constants/string_const.dart';
import 'package:freebie_coffee_app_ui/core/app_colors.dart';
import 'package:freebie_coffee_app_ui/core/app_textstyles.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: Center(child: Text(StringConst.favorites, style: AppTextStyles.placeholderTitle)),
      ),
    );
  }
}
