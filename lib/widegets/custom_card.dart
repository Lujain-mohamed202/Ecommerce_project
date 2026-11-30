import 'package:ecommerce_project/models/product_model.dart';
import 'package:ecommerce_project/providers/cart_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class CustomCard extends StatelessWidget {
  new({super.key, required this.product});
  Product product;
  @override
  Widget build(BuildContext context) {
    final provider = context.read<CartProvider>();
    return Container(
      width: 400,
      height: 500,
      child: Card(
        elevation: 20,
        child: Center(
          child: Column(
            spacing: 20,
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            children: [
              SizedBox(
                width: double.infinity,
                height: 150,
                child: Image.network(
                  product.image,
                  width: double.infinity,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
              Text(product.name, style: TextStyle(fontWeight: FontWeight.bold)),
              Text(
                product.description,
                style: TextStyle(color: Colors.grey, fontSize: 10),
              ),

              Row(
                mainAxisAlignment: .center,
                crossAxisAlignment: .center,
                children: [
                  Text("\$${product.price}"),
                  SizedBox(width: 50),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 87, 22, 99),
                    ),
                    onPressed: () async {
                      await provider.addToCart(
                        productId: product.id,
                        quantity: 1,
                      );
                    },
                    child: Row(
                      mainAxisSize: .min,
                      children: [
                        Icon(Icons.shopping_cart, color: Colors.white),
                        Text("  Add", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
