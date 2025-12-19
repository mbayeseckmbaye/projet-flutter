import 'package:flutter/material.dart';
import '../data/cart_manager.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product["name"])),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          Image.asset(
            product["image"],
            height: 250,
          ),

          const SizedBox(height: 20),

          Text(
            product["name"],
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          Text(
            "${product["price"]} €",
            style: const TextStyle(fontSize: 22, color: Colors.blue),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              CartManager.addToCart(product);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Ajouté au panier !")),
              );
            },
            child: const Text("Ajouter au panier"),
          )
        ],
      ),
    );
  }
}
