import 'package:flutter/material.dart';
import '../data/cart_manager.dart';
import 'cart_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Map<String, dynamic>> products = [
    {'id': 'p1', 'name': 'Robe Wax', 'price': 25000, 'image': 'assets/images/produit1.png'},
    {'id': 'p2', 'name': 'Veste Bogolan', 'price': 45000, 'image': 'assets/images/produit2.png'},
    {'id': 'p3', 'name': 'Chaussures Cuir', 'price': 30000, 'image': 'assets/images/produit3.png'},
    {'id': 'p4', 'name': 'Bijoux Perles', 'price': 8000, 'image': 'assets/images/produit4.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("E-Commerce Africain"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
            },
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 3/4),
        itemCount: products.length,
        itemBuilder: (context, index) {
          var product = products[index];
          return Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: [
                Expanded(
                  child: Image.asset(product['image'], fit: BoxFit.cover),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(product['name'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
                Text("${product['price']} F CFA", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                ElevatedButton(
                  onPressed: () {
                    CartManager.addToCart(product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Produit ajouté au panier")),
                    );
                  },
                  child: const Text("Ajouter"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
