import 'package:flutter/material.dart';
import 'package:freebie_coffee_app_ui/constants/number_constant.dart';
import 'package:freebie_coffee_app_ui/constants/string_const.dart';
import 'package:freebie_coffee_app_ui/core/app_colors.dart';
import 'package:freebie_coffee_app_ui/core/app_textstyles.dart';
import 'package:freebie_coffee_app_ui/core/asset_res.dart';
import 'package:freebie_coffee_app_ui/presentation/widgets/primary_button.dart';
import 'package:freebie_coffee_app_ui/routing/router.dart';
import 'package:go_router/go_router.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        fit: .expand,
        children: [
          _buildBackground(),
          SafeArea(
            child: Padding(
              padding: .fromLTRB(
                NumberConstant.horizontalPadding,
                0,
                NumberConstant.horizontalPadding,
                24,
              ),
              child: Column(
                children: [
                  const Spacer(flex: 5),
                  Column(
                    spacing: 24,
                    children: [
                      _buildBrandBlock(),
                      _buildHeadlineBlock(),
                    ],
                  ),
                  const Spacer(flex: 2),
                  PrimaryButton(
                    label: StringConst.getStarted,
                    onTap: () => context.go(NamedRoutes.home.routeName),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackground() {
    return Opacity(
      opacity: 0.7,
      child: Image.asset(
        AssetRes.coffeeBeansBg,
        fit: .cover,
        width: double.infinity,
        height: double.infinity,
        alignment: .topCenter,
      ),
    );
  }

  Widget _buildBrandBlock() {
    return Column(
      spacing: 8,
      children: [
        Image.asset(AssetRes.logoCup, height: 52, width: 52),
        Text(StringConst.brandName.toUpperCase(), style: AppTextStyles.brandTracking),
      ],
    );
  }

  Widget _buildHeadlineBlock() {
    return Column(
      spacing: 14,
      children: [
        Column(
          spacing: 4,
          children: [
            Text(StringConst.findYourFavorite, style: AppTextStyles.onboardingTitle, textAlign: .center),
            Text(StringConst.brandName, style: AppTextStyles.onboardingHeadline, textAlign: .center),
          ],
        ),
        Text(StringConst.onboardingSubtitle, style: AppTextStyles.onboardingSubtitle, textAlign: .center),
      ],
    );
  }
}
