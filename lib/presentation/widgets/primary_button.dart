import 'package:flutter/material.dart';
import 'package:freebie_coffee_app_ui/constants/number_constant.dart';
import 'package:freebie_coffee_app_ui/core/app_animations.dart';
import 'package:freebie_coffee_app_ui/core/app_colors.dart';
import 'package:freebie_coffee_app_ui/core/app_textstyles.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.accentBrown,
          borderRadius: .circular(NumberConstant.buttonBorderRadius),
        ),
        padding: .symmetric(vertical: 16, horizontal: 24),
        child: Row(
          mainAxisAlignment: .center,
          spacing: 8,
          children: [
            Text(label, style: AppTextStyles.buttonLabel),
            Icon(Icons.arrow_forward, color: AppColors.lightGray, size: 26),
          ],
        ),
      ),
    );
  }
}
