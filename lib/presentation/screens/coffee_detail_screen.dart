import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:freebie_coffee_app_ui/constants/number_constant.dart';
import 'package:freebie_coffee_app_ui/constants/string_const.dart';
import 'package:freebie_coffee_app_ui/core/app_animations.dart';
import 'package:freebie_coffee_app_ui/core/app_colors.dart';
import 'package:freebie_coffee_app_ui/core/app_data.dart';
import 'package:freebie_coffee_app_ui/core/app_textstyles.dart';
import 'package:freebie_coffee_app_ui/core/asset_res.dart';
import 'package:freebie_coffee_app_ui/core/models/product_model.dart';
import 'package:freebie_coffee_app_ui/core/models/size_option_model.dart';
import 'package:freebie_coffee_app_ui/presentation/providers/coffee_detail_provider.dart';
import 'package:freebie_coffee_app_ui/presentation/widgets/primary_button.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class CoffeeDetailScreen extends StatelessWidget {
  final String productId;

  const CoffeeDetailScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final product = AppData.productById(productId);
    if (product == null) {
      return Scaffold(
        backgroundColor: AppColors.scaffoldBg,
        body: SafeArea(
          child: Center(child: Text(StringConst.productNotFound, style: AppTextStyles.placeholderTitle)),
        ),
      );
    }

    return ChangeNotifierProvider(
      create: (_) => CoffeeDetailProvider(),
      child: _CoffeeDetailView(product: product),
    );
  }
}

class _CoffeeDetailView extends StatelessWidget {
  final ProductModel product;

  const _CoffeeDetailView({required this.product});

  static const _stagger = Duration(milliseconds: 80);

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CoffeeDetailProvider>();

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.sizeOf(context).height * 0.4,
            child: Opacity(
              opacity: 0.18,
              child: Image.asset(AssetRes.coffeeBeansBg, fit: .cover, alignment: .topCenter),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: .symmetric(horizontal: NumberConstant.horizontalPadding),
                  child: _buildTopBar(context, provider),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: .fromLTRB(
                      NumberConstant.horizontalPadding,
                      16,
                      NumberConstant.horizontalPadding,
                      24,
                    ),
                    child: Column(
                      spacing: 28,
                      crossAxisAlignment: .start,
                      children: [
                        _buildHeroImage(),
                        FadeSlideIn(
                          delay: _stagger,
                          child: _buildTitleBlock(),
                        ),
                        FadeSlideIn(
                          delay: _stagger * 2,
                          child: _buildDescriptionBlock(),
                        ),
                        FadeSlideIn(
                          delay: _stagger * 3,
                          child: _buildSizeBlock(provider),
                        ),
                        FadeSlideIn(
                          delay: _stagger * 4,
                          child: _buildQuantityBlock(provider),
                        ),
                      ],
                    ),
                  ),
                ),
                FadeSlideIn(
                  delay: _stagger * 5,
                  child: Padding(
                    padding: .fromLTRB(
                      NumberConstant.horizontalPadding,
                      8,
                      NumberConstant.horizontalPadding,
                      16,
                    ),
                    child: PrimaryButton(
                      label: StringConst.addToCart,
                      onTap: () => context.pop(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, CoffeeDetailProvider provider) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => context.pop(),
          child: Padding(
            padding: .symmetric(horizontal: 4, vertical: 8),
            child: Icon(Icons.arrow_back_ios_new, color: AppColors.white, size: 20),
          ),
        ),
        const Spacer(),
        _FavoriteButton(
          isFavorite: provider.isFavorite,
          onTap: provider.toggleFavorite,
        ),
      ],
    );
  }

  Widget _buildHeroImage() {
    return Center(
      child: Hero(
        tag: AppAnimations.productHeroTag(product.id),
        child: Container(
          width: NumberConstant.detailImageCircleSize,
          height: NumberConstant.detailImageCircleSize,
          decoration: BoxDecoration(
            shape: .circle,
            color: AppColors.cardSurface,
            border: .all(color: AppColors.accentBrown.withValues(alpha: 0.5)),
          ),
          padding: .all(28),
          child: Image.asset(product.image, fit: .contain),
        ),
      ),
    );
  }

  Widget _buildTitleBlock() {
    return Column(
      spacing: 10,
      crossAxisAlignment: .start,
      children: [
        Text(product.name, style: AppTextStyles.detailTitle),
        Row(
          spacing: 16,
          children: [
            Text('\$${product.price.toStringAsFixed(2)}', style: AppTextStyles.detailPrice),
            Row(
              spacing: 4,
              children: [
                Icon(Icons.star, color: AppColors.gold, size: 18),
                Text(product.rating.toStringAsFixed(1), style: AppTextStyles.detailRating),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDescriptionBlock() {
    return Column(
      spacing: 10,
      crossAxisAlignment: .start,
      children: [
        Text(StringConst.descriptionLabel, style: AppTextStyles.detailSectionLabel),
        Text(product.description, style: AppTextStyles.detailDescription),
      ],
    );
  }

  Widget _buildSizeBlock(CoffeeDetailProvider provider) {
    return Column(
      spacing: 12,
      crossAxisAlignment: .start,
      children: [
        Text(StringConst.sizeLabel, style: AppTextStyles.detailSectionLabel),
        Row(
          spacing: NumberConstant.sizeChipGap,
          children: List.generate(
            AppData.sizeOptions.length,
            (index) => _buildSizeChip(
              option: AppData.sizeOptions[index],
              isSelected: provider.selectedSizeIndex == index,
              onTap: () => provider.selectSize(index),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSizeChip({
    required SizeOptionModel option,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppAnimations.fast,
        curve: AppAnimations.selection,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.gold : AppColors.categoryInactiveBg,
          borderRadius: .circular(NumberConstant.categoryChipRadius),
          border: .all(
            color: isSelected ? Colors.transparent : AppColors.categoryInactiveBorder,
          ),
        ),
        padding: .symmetric(horizontal: 22, vertical: 10),
        child: AnimatedDefaultTextStyle(
          duration: AppAnimations.fast,
          curve: AppAnimations.selection,
          style: isSelected
              ? AppTextStyles.categorySelected
              : AppTextStyles.categoryUnselected,
          child: Text(option.label),
        ),
      ),
    );
  }

  Widget _buildQuantityBlock(CoffeeDetailProvider provider) {
    return Column(
      spacing: 12,
      crossAxisAlignment: .start,
      children: [
        Text(StringConst.quantityLabel, style: AppTextStyles.detailSectionLabel),
        Row(
          spacing: 18,
          children: [
            _buildQuantityButton(icon: Icons.remove, onTap: provider.decrementQuantity),
            AnimatedSwitcher(
              duration: AppAnimations.fast,
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(scale: animation, child: child),
                );
              },
              child: Text(
                '${provider.quantity}',
                key: ValueKey(provider.quantity),
                style: AppTextStyles.quantityValue,
              ),
            ),
            _buildQuantityButton(icon: Icons.add, onTap: provider.incrementQuantity),
          ],
        ),
      ],
    );
  }

  Widget _buildQuantityButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardSurface,
          shape: .circle,
          border: .all(color: AppColors.accentBrown.withValues(alpha: 0.5)),
        ),
        padding: .all(10),
        child: Icon(icon, color: AppColors.white, size: 18),
      ),
    );
  }
}

class _FavoriteButton extends StatefulWidget {
  final bool isFavorite;
  final VoidCallback onTap;

  const _FavoriteButton({
    required this.isFavorite,
    required this.onTap,
  });

  @override
  State<_FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<_FavoriteButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  bool _mountedOnce = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppAnimations.normal,
      value: 1,
    );
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1, end: 1.25), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.25, end: 1), weight: 60),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _mountedOnce = true;
    });
  }

  @override
  void didUpdateWidget(covariant _FavoriteButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_mountedOnce && oldWidget.isFavorite != widget.isFavorite) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        widget.onTap();
      },
      child: Padding(
        padding: .symmetric(horizontal: 4, vertical: 8),
        child: ScaleTransition(
          scale: _scale,
          child: Icon(
            widget.isFavorite ? Icons.favorite : Icons.favorite_border,
            color: widget.isFavorite ? AppColors.gold : AppColors.white,
            size: 24,
          ),
        ),
      ),
    );
  }
}
