import 'package:ecommerce_project/providers/product_provider.dart';
import 'package:ecommerce_project/screens/cart_page.dart';
import 'package:ecommerce_project/widegets/custom_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ProductProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 95, 24, 108),
        centerTitle: true,
        title: Text("Home", style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartPage()),
              );
            },
            icon: Icon(Icons.shopping_cart, color: Colors.white),
          ),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, value, child) {
          final data = value.productModel?.productModel;
          if (data == null) {
            value.getproducts();
            return Center(child: CircularProgressIndicator());
          } else {
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
              ),
              itemCount: data.length,
              itemBuilder: ((context, index) {
                return CustomCard(product: data[index]);
              }),
            );
          }
        },
      ),
    );
  }
}
