import 'package:ecommerce_project/models/cart_model.dart';
import 'package:ecommerce_project/providers/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class CustomListtile extends StatelessWidget {
  new({super.key, required this.cart});
  Cart cart;
  @override
  Widget build(BuildContext context) {
    final provider = context.read<CartProvider>();
    return Card(
      child: ListTile(
        leading: Image.network(cart.image),
        title: Text(cart.productName),
        subtitle: Text("\$${cart.price}", style: TextStyle(color: Colors.grey)),
        trailing: Row(
          mainAxisSize: .min,
          mainAxisAlignment: .end,
          children: [
            Container(
              child: Row(
                mainAxisSize: .min,
                spacing: 5,
                children: [
                  IconButton(
                    onPressed: () {
                      if (cart.quantity > 1) {
                        provider.updateCart(
                          quantity: cart.quantity - 1,
                          cartId: cart.id,
                        );
                      }
                    },
                    icon: Icon(Icons.remove),
                  ),
                  Text("${cart.quantity}"),
                  IconButton(
                    onPressed: () {
                      provider.updateCart(
                        quantity: cart.quantity + 1,
                        cartId: cart.id,
                      );
                    },
                    icon: Icon(Icons.add),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () {
                provider.deleteCart(cartId: cart.id);
              },
              icon: Icon(Icons.delete),
              color: const Color.fromARGB(255, 255, 0, 0),
            ),
          ],
        ),
      ),
    );
  }
}
