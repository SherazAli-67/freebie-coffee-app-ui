import 'package:flutter/material.dart';
import 'package:freebie_coffee_app_ui/core/app_colors.dart';

class AppTextStyles {
  static const _fontFamily = 'Gilroy';

  static const brandTracking = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w700,
    fontSize: 14,
    color: AppColors.white,
    letterSpacing: 4,
  );

  static const brandHeader = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w700,
    fontSize: 12,
    color: AppColors.white,
    letterSpacing: 4,
    height: 1.2,
  );

  static const onboardingTitle = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w500,
    fontSize: 32,
    color: AppColors.white,
  );

  static const onboardingHeadline = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w700,
    fontSize: 40,
    color: AppColors.white,
    letterSpacing: 1,
  );

  static const onboardingSubtitle = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w400,
    fontSize: 16,
    color: AppColors.white70,
    letterSpacing: 0.5,
    height: 1.25,
  );

  static const buttonLabel = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w600,
    fontSize: 18,
    color: AppColors.white,
  );

  static const greeting = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w400,
    fontSize: 30,
    color: AppColors.white,
  );

  static const greetingName = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w700,
    fontSize: 30,
    color: AppColors.white,
  );

  static const searchHint = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w400,
    fontSize: 16,
    color: AppColors.searchHint,
    height: 1.25,
  );

  static const categorySelected = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w600,
    fontSize: 14,
    color: AppColors.white,
  );

  static const categoryUnselected = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w500,
    fontSize: 14,
    color: AppColors.white50,
  );

  static const productName = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w700,
    fontSize: 13,
    color: AppColors.white,
    letterSpacing: 0.26,
  );

  static const productPrice = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w700,
    fontSize: 12,
    color: AppColors.gold,
    letterSpacing: 0.24,
  );

  static const sectionTitle = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w600,
    fontSize: 14,
    color: AppColors.white50,
  );

  static const seeAll = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w500,
    fontSize: 12,
    color: AppColors.gold,
    letterSpacing: 0.48,
    decoration: .underline,
    decorationColor: AppColors.gold,
  );

  static const placeholderTitle = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w600,
    fontSize: 20,
    color: AppColors.white,
  );

  static const detailTitle = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w700,
    fontSize: 28,
    color: AppColors.white,
  );

  static const detailPrice = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w700,
    fontSize: 22,
    color: AppColors.gold,
  );

  static const detailDescription = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w400,
    fontSize: 15,
    color: AppColors.white70,
    height: 1.45,
  );

  static const detailSectionLabel = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w600,
    fontSize: 16,
    color: AppColors.white,
  );

  static const detailRating = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w500,
    fontSize: 14,
    color: AppColors.white70,
  );

  static const quantityValue = TextStyle(
    fontFamily: _fontFamily,
    fontWeight: .w700,
    fontSize: 18,
    color: AppColors.white,
  );
}
