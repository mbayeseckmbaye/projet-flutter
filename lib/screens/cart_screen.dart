import 'package:flutter/material.dart';
import '../data/cart_manager.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Panier")),
      body: CartManager.cart.isEmpty
          ? const Center(
        child: Text(
          "Votre panier est vide !",
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        itemCount: CartManager.cart.length,
        itemBuilder: (context, index) {
          var item = CartManager.cart[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  item["image"],
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                item["name"],
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                  "${item["price"]} FCFA x ${item['quantity']}"),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  setState(() {
                    CartManager.removeFromCart(item["id"]);
                  });
                },
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0A84FF),
              padding: const EdgeInsets.symmetric(vertical: 14)),
          onPressed: CartManager.cart.isEmpty
              ? null
              : () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => const CheckoutScreen()),
            );
          },
          child: Text(
            "Payer (${CartManager.getTotal()} FCFA)",
            style: const TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
