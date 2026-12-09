import 'package:freebie_coffee_app_ui/constants/string_const.dart';
import 'package:freebie_coffee_app_ui/core/asset_res.dart';
import 'package:freebie_coffee_app_ui/core/models/beverage_section_model.dart';
import 'package:freebie_coffee_app_ui/core/models/category_model.dart';
import 'package:freebie_coffee_app_ui/core/models/product_model.dart';
import 'package:freebie_coffee_app_ui/core/models/size_option_model.dart';

class AppData {
  static const userName = StringConst.userName;
  static const userAvatar = AssetRes.avatar;

  static const categories = [
    CategoryModel(id: 'coffee', name: 'Coffee', icon: AssetRes.catCoffee),
    CategoryModel(id: 'beer', name: 'Beer', icon: AssetRes.catBeer),
    CategoryModel(id: 'wine', name: 'Wine Bar', icon: AssetRes.catWine),
    CategoryModel(id: 'events', name: 'Events', icon: AssetRes.catEvents),
  ];

  static const sizeOptions = [
    SizeOptionModel(id: 's', label: 'S'),
    SizeOptionModel(id: 'm', label: 'M'),
    SizeOptionModel(id: 'l', label: 'L'),
  ];

  static const featuredProducts = [
    ProductModel(
      id: 'chai',
      name: 'Chai Latte',
      price: 85,
      image: AssetRes.productChai,
      isHighlighted: true,
      description: StringConst.chaiDescription,
      rating: 4.8,
    ),
    ProductModel(
      id: 'matcha',
      name: 'Matcha Latte',
      price: 22,
      image: AssetRes.productMatcha,
      description: StringConst.matchaDescription,
      rating: 4.6,
    ),
    ProductModel(
      id: 'redeye',
      name: 'Red Eye Cold',
      price: 60,
      image: AssetRes.productRedeye,
      description: StringConst.redeyeDescription,
      rating: 4.7,
    ),
    ProductModel(
      id: 'milkshake',
      name: 'Milk Shakes',
      price: 60,
      image: AssetRes.productMilkshake,
      isHighlighted: true,
      description: StringConst.milkshakeDescription,
      rating: 4.5,
    ),
  ];

  static const beverageSections = [
    BeverageSectionModel(
      title: StringConst.frozenBeverages,
      products: [
        ProductModel(
          id: 'fb1',
          name: 'Coffee',
          price: 22,
          image: AssetRes.productMatcha,
          description: StringConst.matchaDescription,
          rating: 4.4,
        ),
        ProductModel(
          id: 'fb2',
          name: 'Coffee',
          price: 85,
          image: AssetRes.productChai,
          description: StringConst.chaiDescription,
          rating: 4.6,
        ),
        ProductModel(
          id: 'fb3',
          name: 'Coffee',
          price: 60,
          image: AssetRes.productRedeye,
          isHighlighted: true,
          description: StringConst.redeyeDescription,
          rating: 4.5,
        ),
        ProductModel(
          id: 'fb4',
          name: 'Coffee',
          price: 20,
          image: AssetRes.productMilkshake,
          isHighlighted: true,
          description: StringConst.milkshakeDescription,
          rating: 4.3,
        ),
      ],
    ),
    BeverageSectionModel(
      title: StringConst.kavaBottledBeverages,
      products: [
        ProductModel(
          id: 'kb1',
          name: 'Coffee',
          price: 85,
          image: AssetRes.productChai,
          description: StringConst.chaiDescription,
          rating: 4.7,
        ),
        ProductModel(
          id: 'kb2',
          name: 'Coffee',
          price: 22,
          image: AssetRes.productMatcha,
          description: StringConst.matchaDescription,
          rating: 4.4,
        ),
        ProductModel(
          id: 'kb3',
          name: 'Coffee',
          price: 20,
          image: AssetRes.productMilkshake,
          isHighlighted: true,
          description: StringConst.milkshakeDescription,
          rating: 4.2,
        ),
        ProductModel(
          id: 'kb4',
          name: 'Coffee',
          price: 60,
          image: AssetRes.productRedeye,
          isHighlighted: true,
          description: StringConst.redeyeDescription,
          rating: 4.6,
        ),
      ],
    ),
  ];

  static List<ProductModel> get allProducts => [
    ...featuredProducts,
    ...beverageSections.expand((section) => section.products),
  ];

  static ProductModel? productById(String id) {
    for (final product in allProducts) {
      if (product.id == id) return product;
    }
    return null;
  }
}
