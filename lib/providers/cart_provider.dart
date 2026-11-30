import 'package:ecommerce_project/models/cart_model.dart';
import 'package:ecommerce_project/services/cart_service.dart';
import 'package:flutter/foundation.dart';

class CartProvider extends ChangeNotifier {
  CartModel? cartModel;

  Future<void> getcart() async {
    cartModel = await CartService.getcartitems();
    notifyListeners();
  }

  Future<void> addToCart({
    required int productId,
    required int quantity,
  }) async {
    await CartService.addToCart(productId: productId, quantity: quantity);
    await getcart();
  }

  Future<void> updateCart({required int quantity, required int cartId}) async {
    await CartService.updateCart(quantity: quantity, cartId: cartId);
    await getcart();
  }

  Future<void> deleteCart({required int cartId}) async {
    await CartService.deleteCart(cartId: cartId);
    await getcart();
  }
}
