import 'package:ecommerce_project/providers/cart_provider.dart';
import 'package:ecommerce_project/widegets/custom_listtile.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CartProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 95, 24, 108),
        centerTitle: true,
        title: Text("Cart", style: TextStyle(color: Colors.white)),
      ),
      body: Consumer<CartProvider>(
        builder: (context, value, child) {
          final data = value.cartModel?.cartitem;
          if (data == null) {
            value.getcart();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                return CustomListtile(cart: data[index]);
              },
            );
          }
        },
      ),
    );
  }
}
