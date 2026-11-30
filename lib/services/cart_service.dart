import 'package:dio/dio.dart' show Dio, DioException, Options, Response;
import 'package:ecommerce_project/models/cart_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static Dio dio = Dio();
  static Future<CartModel> getcartitems() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = await prefs.getString("token");
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/Cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return CartModel.fromJson(response.data);
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (other) {
      throw Exception(other.toString());
    }
  }

  static Future<void> addToCart({required int productId, required int quantity}) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token =  prefs.getString("token");

      await dio.post(
        "https://e-shoppingapi.runasp.net/api/Cart",
        data: {"ProductId": productId, "Quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dio) {
      throw Exception(dio.message);
    } catch (other) {
      throw Exception(other.toString());
    }
  }

  static Future<void> updateCart({
    required int quantity,
    required int cartId,
  }) async {

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token =  prefs.getString("token");

    await dio.put("https://e-shoppingapi.runasp.net/api/Cart/$cartId",
    data: {
      "Quantity" : quantity
    },options: Options(headers: {"Authorization": "Bearer $token"})
    );
  }

 static Future<void> deleteCart({
    
    required int cartId,
  }) async {

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token =  prefs.getString("token");

    await dio.delete("https://e-shoppingapi.runasp.net/api/Cart/$cartId"
    ,options: Options(headers: {"Authorization": "Bearer $token"})
    );
  }
}
