import 'package:flutter/material.dart';
import 'package:freebie_coffee_app_ui/core/app_colors.dart';

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _icons = [
    Icons.dashboard,
    Icons.favorite_border,
    Icons.local_mall,
    Icons.person,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: .topCenter,
          end: .bottomCenter,
          colors: [
            AppColors.bottomNavGradientStart,
            AppColors.bottomNavBg,
          ],
        ),
        border: Border(
          top: BorderSide(color: AppColors.accentBrown.withValues(alpha: 0.3)),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF1F1C1A),
            blurRadius: 250,
            offset: Offset(0, -20),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: .symmetric(horizontal: 32, vertical: 14),
          child: Row(
            mainAxisAlignment: .spaceBetween,
            children: List.generate(
              _icons.length,
              (index) => _buildNavItem(index: index, icon: _icons[index]),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({required int index, required IconData icon}) {
    final isSelected = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? AppColors.gold : Colors.transparent,
          shape: .circle,
        ),
        padding: .all(11),
        child: Icon(
          icon,
          size: 24,
          color: isSelected ? AppColors.white : AppColors.white60,
        ),
      ),
    );
  }
}
