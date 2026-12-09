import 'package:freebie_coffee_app_ui/core/models/product_model.dart';

class BeverageSectionModel {
  final String title;
  final List<ProductModel> products;

  const BeverageSectionModel({
    required this.title,
    required this.products,
  });
}
