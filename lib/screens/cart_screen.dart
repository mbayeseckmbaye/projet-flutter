import 'package:flutter/material.dart';
import '../data/cart_manager.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mon Panier"),
        backgroundColor: Colors.orange[800],
      ),
      body: CartManager.cart.isEmpty
          ? const Center(child: Text("Votre panier est vide"))
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: CartManager.cart.length,
              itemBuilder: (context, index) {
                final item = CartManager.cart[index];
                return ListTile(
                  leading: Image.network(
                    item['image_url'],
                    width: 50,
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => const Icon(Icons.image),
                  ),
                  title: Text(item['name']),
                  subtitle: Text("${item['price']} F CFA x ${item['quantity']}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        CartManager.cart.removeAt(index);
                        CartManager.saveCart();
                      });
                    },
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 10)],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Total :", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text("${CartManager.getTotal()} F CFA",
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green)),
                  ],
                ),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () {
                    // Action pour commander
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Commande envoyée ! (Simulé)"))
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange[800],
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  child: const Text("VALIDER LA COMMANDE", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}