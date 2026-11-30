import 'package:ecommerce_project/models/auth_model.dart';

class ProductModel {
  List<Product> productModel;

  ProductModel({required this.productModel});

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final templist = json["data"]
        .map<Product>(
          (product) => Product(
            id: product["id"],
            name: product["name"],
            image: product["image"],
            description: product["description"],
            price: product["price"],
          ),
        )
        .toList();
    return ProductModel(productModel: templist);
  }
}

class Product {
  final int id;
  final String name;
  final String image;
  final String description;
  final num price;

  new({
    required this.id,
    required this.name,
    required this.image,
    required this.description,
    required this.price,
  });
}
