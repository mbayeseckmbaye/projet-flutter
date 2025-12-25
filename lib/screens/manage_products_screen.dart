import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ManageProductsScreen extends StatefulWidget {
  const ManageProductsScreen({super.key});

  @override
  State<ManageProductsScreen> createState() => _ManageProductsScreenState();
}

class _ManageProductsScreenState extends State<ManageProductsScreen> {
  List<dynamic> _products = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchProducts();
  }

  // Charger les produits
  Future<void> _fetchProducts() async {
    try {
      final response = await http.get(Uri.parse("http://10.151.54.5/taf/get_products.php"));
      if (response.statusCode == 200) {
        setState(() {
          _products = json.decode(response.body);
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  // Supprimer un produit
  Future<void> _deleteProduct(String id) async {
    try {
      final response = await http.post(
        Uri.parse("http://10.151.54.5/taf/delete_product.php"),
        body: {"id": id},
      );
      final data = json.decode(response.body);
      if (data['status'] == "success") {
        _fetchProducts(); // Rafraîchir la liste
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Produit supprimé")));
      }
    } catch (e) {
      print("Erreur suppression: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gérer les Produits"), backgroundColor: Colors.orange),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: _products.length,
        itemBuilder: (context, index) {
          final product = _products[index];
          return ListTile(
            leading: Image.network(product['image_url'], width: 50, height: 50, fit: BoxFit.cover, errorBuilder: (c, e, s) => const Icon(Icons.image)),
            title: Text(product['name']),
            subtitle: Text("${product['price']} FCFA"),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => _deleteProduct(product['id'].toString()),
            ),
          );
        },
      ),
    );
  }
}