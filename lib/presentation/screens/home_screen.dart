import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:freebie_coffee_app_ui/constants/number_constant.dart';
import 'package:freebie_coffee_app_ui/constants/string_const.dart';
import 'package:freebie_coffee_app_ui/core/app_colors.dart';
import 'package:freebie_coffee_app_ui/core/app_data.dart';
import 'package:freebie_coffee_app_ui/core/app_textstyles.dart';
import 'package:freebie_coffee_app_ui/core/asset_res.dart';
import 'package:freebie_coffee_app_ui/core/models/beverage_section_model.dart';
import 'package:freebie_coffee_app_ui/core/models/category_model.dart';
import 'package:freebie_coffee_app_ui/core/models/product_model.dart';
import 'package:freebie_coffee_app_ui/presentation/providers/home_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeProvider(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.sizeOf(context).height * 0.35,
            child: SizedBox(),
            /*child: Opacity(
              opacity: 0.14,
              child: Image.asset(AssetRes.coffeeBeansBg, fit: .cover, alignment: .topCenter),
            ),*/
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: .only(top: 8),
              child: Column(
                spacing: 20,
                children: [
                  _buildLogoHeader(),
                  Expanded(
                    child: ListView(
                      padding: .fromLTRB(
                        NumberConstant.horizontalPadding,
                        0,
                        NumberConstant.horizontalPadding,
                        24,
                      ),
                      children: [
                        Column(
                          spacing: 20,
                          crossAxisAlignment: .start,
                          children: [
                            _buildGreetingRow(),
                            _buildSearchField(),
                            _buildCategories(context),
                            _buildFeaturedProducts(),
                            ...AppData.beverageSections.map(_buildBeverageSection),
                          ],
                        ),
                      ],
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

  Widget _buildLogoHeader() {
    return Row(
      mainAxisAlignment: .center,
      spacing: 14,
      children: [
        //logoCup, heightWidth: 40,
        //'${StringConst.brandNameLine1}\n${StringConst.brandNameLine2}'.toUpperCase()
        Text(
          '',
          style: AppTextStyles.brandHeader,
          textAlign: .center,
        ),
      ],
    );
  }

  Widget _buildGreetingRow() {
    return Column(
      spacing: 20,
      crossAxisAlignment: .start,
      children: [
        Row(
          children: [
          /*  ClipOval(
              child: Image.asset(AppData.userAvatar, height: 42, width: 42, fit: .cover),
            ),*/
            const Spacer(),
            Padding(
              padding: .symmetric(vertical: 12),
              //icMenu
              child: const SizedBox()
            ),
          ],
        ),
        Text.rich(
          TextSpan(
            children: [
              // StringConst.hiPrefix,
              // ${AppData.userName}
              TextSpan(text: '', style: AppTextStyles.greeting),
              TextSpan(text: '', style: AppTextStyles.greetingName),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSearchField() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: .circular(NumberConstant.searchBorderRadius),
        // border: .all(color: AppColors.searchBorder),
      ),
      padding: .symmetric(horizontal: 16, vertical: 14),
      child: Row(
        spacing: 13,
        children: [
          //icSearch,
          //StringConst.searchHint
          Expanded(
            child: Text('', style: AppTextStyles.searchHint),
          ),
          Column(
            spacing: 2,
            children: [
              //icFilter
              Transform.flip(
                flipY: true,
                //icFilterBottom
                child: const SizedBox()
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategories(BuildContext context) {
    final selectedIndex = context.watch<HomeProvider>().selectedCategoryIndex;
    return SizedBox(
      height: 32,
      child: ListView.separated(
        scrollDirection: .horizontal,
        itemCount: AppData.categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: NumberConstant.categoryChipGap),
        itemBuilder: (ctx, index) => _buildCategoryChip(
          category: AppData.categories[index],
          isSelected: index == selectedIndex,
          onTap: () => ctx.read<HomeProvider>().selectCategory(index),
        ),
      ),
    );
  }

  Widget _buildCategoryChip({
    required CategoryModel category,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          // color: isSelected ? AppColors.gold : AppColors.categoryInactiveBg,
          // borderRadius: .circular(NumberConstant.categoryChipRadius),
          // border: isSelected ? null : .all(color: AppColors.categoryInactiveBorder),
        ),
        padding: .symmetric(horizontal: 14, vertical: 7),
        child: Row(
          spacing: 6,
          mainAxisSize: .min,
          children: [
            //category.icon, height, width: 16
            //category.name,
            Text(
             '',
              style: isSelected ? AppTextStyles.categorySelected : AppTextStyles.categoryUnselected,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedProducts() {
    return SizedBox(
      height: NumberConstant.featuredCardHeight,
      child: ListView.separated(
        scrollDirection: .horizontal,
        itemCount: AppData.featuredProducts.length,
        separatorBuilder: (_, _) => const SizedBox(width: NumberConstant.featuredCardGap),
        itemBuilder: (_, index) => _buildFeaturedCard(AppData.featuredProducts[index]),
      ),
    );
  }

  Widget _buildFeaturedCard(ProductModel product) {
    return Container(
      width: NumberConstant.featuredCardWidth,
      decoration: BoxDecoration(
        // color: product.isHighlighted ? AppColors.accentBrown : AppColors.cardSurface,
        // borderRadius: .circular(NumberConstant.cardBorderRadius),
      ),
      padding: .symmetric(vertical: 8, horizontal: 12),
      child: Column(
        spacing: 8,
        children: [
          Expanded(
            child: Center(
              child: Container(
                width: NumberConstant.productImageSize,
                height: NumberConstant.productImageSize,
                decoration: BoxDecoration(
                  shape: .circle,
                  // color: AppColors.scaffoldBg.withValues(alpha: 0.4),
                ),
                padding: .all(10),
                //product.image, fit.contain
                child: const SizedBox()
              ),
            ),
          ),
          Column(
            spacing: 4,
            children: [
              //product.name, productName,
              Text('', style: AppTextStyles.productName, ),
              //\$${product.price.toStringAsFixed(2)}
              Text('', style: AppTextStyles.productPrice),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBeverageSection(BeverageSectionModel section) {
    return Column(
      spacing: 7,
      children: [
        Row(
          children: [
            //section.title
            Expanded(child: Text('', style: AppTextStyles.sectionTitle)),
            //StringConst.seeAll
            Text('', style: AppTextStyles.seeAll),
          ],
        ),
        SizedBox(
          height: NumberConstant.beverageCardHeight,
          child: ListView.separated(
            scrollDirection: .horizontal,
            itemCount: section.products.length,
            separatorBuilder: (_, _) => const SizedBox(width: NumberConstant.beverageCardGap),
            itemBuilder: (_, index) => _buildBeverageCard(section.products[index]),
          ),
        ),
      ],
    );
  }

  Widget _buildBeverageCard(ProductModel product) {
    return Container(
      width: NumberConstant.beverageCardWidth,
      decoration: BoxDecoration(
        // color: product.isHighlighted ? AppColors.accentBrown : AppColors.cardSurface,
        // borderRadius: .circular(NumberConstant.cardBorderRadius),
      ),
      padding: .symmetric(horizontal: 14, vertical: 12),
      child: Row(
        spacing: 12,
        children: [
          Container(
            width: NumberConstant.productImageSize,
            height: NumberConstant.productImageSize,
            decoration: BoxDecoration(
              // shape: .circle,
              // color: AppColors.scaffoldBg.withValues(alpha: 0.4),
            ),
            padding: .all(10),
            //product.image, fit.contain
            child: const SizedBox()
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: .center,
              crossAxisAlignment: .start,
              spacing: 4,
              children: [
                //product.name
                Text('', style: AppTextStyles.productName,),
                //\$${product.price.toStringAsFixed(2)}
                Text('', style: AppTextStyles.productPrice),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
