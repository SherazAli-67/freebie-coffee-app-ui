import 'package:freebie_coffee_app_ui/constants/string_const.dart';
import 'package:freebie_coffee_app_ui/core/asset_res.dart';
import 'package:freebie_coffee_app_ui/core/models/beverage_section_model.dart';
import 'package:freebie_coffee_app_ui/core/models/category_model.dart';
import 'package:freebie_coffee_app_ui/core/models/product_model.dart';

class AppData {
  static const userName = StringConst.userName;
  static const userAvatar = AssetRes.avatar;

  static const categories = [
    CategoryModel(id: 'coffee', name: 'Coffee', icon: AssetRes.catCoffee),
    CategoryModel(id: 'beer', name: 'Beer', icon: AssetRes.catBeer),
    CategoryModel(id: 'wine', name: 'Wine Bar', icon: AssetRes.catWine),
    CategoryModel(id: 'events', name: 'Events', icon: AssetRes.catEvents),
  ];

  static const featuredProducts = [
    ProductModel(
      id: 'chai',
      name: 'Chai Latte',
      price: 85,
      image: AssetRes.productChai,
      isHighlighted: true,
    ),
    ProductModel(
      id: 'matcha',
      name: 'Matcha Latte',
      price: 22,
      image: AssetRes.productMatcha,
    ),
    ProductModel(
      id: 'redeye',
      name: 'Red Eye Cold',
      price: 60,
      image: AssetRes.productRedeye,
    ),
    ProductModel(
      id: 'milkshake',
      name: 'Milk Shakes',
      price: 60,
      image: AssetRes.productMilkshake,
      isHighlighted: true,
    ),
  ];

  static const beverageSections = [
    BeverageSectionModel(
      title: StringConst.frozenBeverages,
      products: [
        ProductModel(id: 'fb1', name: 'Coffee', price: 22, image: AssetRes.productMatcha),
        ProductModel(id: 'fb2', name: 'Coffee', price: 85, image: AssetRes.productChai),
        ProductModel(id: 'fb3', name: 'Coffee', price: 60, image: AssetRes.productRedeye, isHighlighted: true),
        ProductModel(id: 'fb4', name: 'Coffee', price: 20, image: AssetRes.productMilkshake, isHighlighted: true),
      ],
    ),
    BeverageSectionModel(
      title: StringConst.kavaBottledBeverages,
      products: [
        ProductModel(id: 'kb1', name: 'Coffee', price: 85, image: AssetRes.productChai),
        ProductModel(id: 'kb2', name: 'Coffee', price: 22, image: AssetRes.productMatcha),
        ProductModel(id: 'kb3', name: 'Coffee', price: 20, image: AssetRes.productMilkshake, isHighlighted: true),
        ProductModel(id: 'kb4', name: 'Coffee', price: 60, image: AssetRes.productRedeye, isHighlighted: true),
      ],
    ),
  ];
}
