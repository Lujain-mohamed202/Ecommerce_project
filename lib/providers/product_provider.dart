import 'package:ecommerce_project/models/product_model.dart';
import 'package:ecommerce_project/services/product_service.dart';
import 'package:flutter/widgets.dart';

class ProductProvider extends ChangeNotifier {
  ProductModel? productModel;
  Future<void> getproducts() async {
    productModel = await ProductService.getproducts();
    notifyListeners();
  }
}
