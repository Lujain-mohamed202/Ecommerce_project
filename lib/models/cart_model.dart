class CartModel {
  List<Cart> cartitem;
  CartModel({required this.cartitem});
  factory CartModel.fromJson(Map<String, dynamic> json) {
    final templist = json["data"]
        .map<Cart>(
          (cartitem) => Cart(
            id: cartitem["id"],
            productId: cartitem["productId"],
            productName: cartitem["productName"]??"",
            price: cartitem["price"],
            image: cartitem["image"]??" ",
            descriprion: cartitem["descriprion"]??"",
            quantity: cartitem["quantity"],
          ),
        )
        .toList();
    return CartModel(cartitem: templist);
  }
}

class Cart {
  final int id;
  final int productId;
  final String productName;
  final num price;
  final String image;
  final String descriprion;
  final int quantity;

  new({
    required this.id,
    required this.productId,
    required this.productName,
    required this.price,
    required this.image,
    required this.descriprion,
    required this.quantity,
  });
}
