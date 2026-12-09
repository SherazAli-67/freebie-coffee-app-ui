import 'package:flutter/material.dart';
import 'package:freebie_coffee_app_ui/constants/number_constant.dart';
import 'package:freebie_coffee_app_ui/constants/string_const.dart';
import 'package:freebie_coffee_app_ui/core/app_animations.dart';
import 'package:freebie_coffee_app_ui/core/app_colors.dart';
import 'package:freebie_coffee_app_ui/core/app_textstyles.dart';
import 'package:freebie_coffee_app_ui/core/asset_res.dart';
import 'package:freebie_coffee_app_ui/presentation/widgets/primary_button.dart';
import 'package:freebie_coffee_app_ui/routing/router.dart';
import 'package:go_router/go_router.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  static const _stagger = Duration(milliseconds: 80);
  static const _bgTargetOpacity = 0.7;

  late final AnimationController _bgController;
  late final Animation<double> _bgOpacity;

  @override
  void initState() {
    super.initState();
    _bgController = AnimationController(
      vsync: this,
      duration: AppAnimations.slow,
    );
    _bgOpacity = Tween<double>(begin: 0, end: _bgTargetOpacity).animate(
      CurvedAnimation(parent: _bgController, curve: AppAnimations.entrance),
    );
    _bgController.forward();
  }

  @override
  void dispose() {
    _bgController.dispose();
    super.dispose();
  }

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
                  FadeSlideIn(
                    delay: _stagger * 4,
                    child: PrimaryButton(
                      label: StringConst.getStarted,
                      onTap: () => context.go(NamedRoutes.home.routeName),
                    ),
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
    return FadeTransition(
      opacity: _bgOpacity,
      child: Image.asset(
        AssetRes.coffeeBeansBg,
        fit: .cover,
      ),
    );
  }

  Widget _buildBrandBlock() {
    return Column(
      spacing: 8,
      children: [
        FadeSlideIn(
          child: Image.asset(AssetRes.logoCup, height: 52),
        ),
        FadeSlideIn(
          delay: _stagger,
          child: Text(
            StringConst.brandName.toUpperCase(),
            style: AppTextStyles.brandTracking,
          ),
        ),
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
            FadeSlideIn(
              delay: _stagger * 2,
              child: Text(
                StringConst.findYourFavorite,
                style: AppTextStyles.onboardingTitle,
                textAlign: .center,
              ),
            ),
            FadeSlideIn(
              delay: _stagger * 3,
              child: Text(
                StringConst.brandName,
                style: AppTextStyles.onboardingHeadline,
                textAlign: .center,
              ),
            ),
          ],
        ),
        FadeSlideIn(
          delay: _stagger * 3 + const Duration(milliseconds: 40),
          child: Text(
            StringConst.onboardingSubtitle,
            style: AppTextStyles.onboardingSubtitle,
            textAlign: .center,
          ),
        ),
      ],
    );
  }
}
