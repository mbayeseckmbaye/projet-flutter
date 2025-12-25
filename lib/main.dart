import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/product_details_screen.dart';
import 'data/cart_manager.dart';

void main() async {
  // Indispensable pour l'asynchrone dans le main
  WidgetsFlutterBinding.ensureInitialized();

  // Chargement du panier
  await CartManager.loadCart();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Store Taf',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: false, // Garder l'ancien style pour éviter les bugs de couleurs
      ),
      // CORRECTION : On a enlevé le 'const' ici car LoginScreen contient des contrôleurs
      home: LoginScreen(),
    );
  }
}

// L'écran de la liste de produits (affiché après la connexion réussie)
class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  // Liste fictive de produits pour le test
  final List<Map<String, dynamic>> allProducts = [
    {
      "id": "1",
      "name": "Ordinateur",
      "price": 300000.0,
      "image": "assets/images/télécharger (1).webp",
      "description": "Un ordinateur puissant pour vos tâches quotidiennes."
    },
    {
      "id": "2",
      "name": "Montre",
      "price": 15000.0,
      "image": "assets/images/montre-homme-edifice-solaire-bracelet-acier.jpg",
      "description": "Une montre élégante et robuste."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nos Produits"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              // Action pour ouvrir le panier
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: allProducts.length,
        itemBuilder: (context, index) {
          final product = allProducts[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: Image.asset(
                product["image"],
                width: 50,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported),
              ),
              title: Text(product["name"]),
              subtitle: Text("${product["price"]} FCFA"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => ProductDetailsScreen(product: product)
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}