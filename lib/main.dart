import 'package:flutter/material.dart';
import 'screens/cart_screen.dart';
import 'data/cart_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CartManager.loadCart();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tech E-commerce',
      theme: ThemeData(
        fontFamily: "Poppins",
        scaffoldBackgroundColor: const Color(0xFFF5F9FF),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0A84FF),
          foregroundColor: Colors.white,
          elevation: 2,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0A84FF),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
      ),
      home: const ProductListScreen(),
    );
  }
}

// 1. Transformation en StatefulWidget pour gérer l'état de la recherche
class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  // 2. Définition de la liste complète des produits
  final List<Map<String, dynamic>> allProducts = const [
    {"id": "1", "name": "Ordinateur", "price": 300000.0, "image": "assets/images/télécharger (1).webp"},
    {"id": "2", "name": "Montre", "price": 8000.0, "image": "assets/images/montre-homme-quartz-solaire-citizen-supertitanium-eco-drive-cuir-brun.jpg"},
    {"id": "3", "name": "Montre", "price": 15000.0, "image": "assets/images/montre-homme-quartz-solaire-citizen-supertitanium-eco-drive-cuir-brun.jpg"},
    {"id": "4", "name": "Ordinateur", "price": 300000.0, "image": "assets/images/OIP (2).webp"},
    {"id": "5", "name": "Montre", "price": 50000.0, "image": "assets/images/montre-homme-edifice-solaire-bracelet-acier.jpg"},
    {"id": "6", "name": "Ordinateur", "price": 120000.0, "image": "assets/images/TR47430_1_LargeProductImage.jpg"},
    {"id": "7", "name": "Chaussure", "price": 30000.0, "image": "assets/images/chaussure2.jpg"},
    {"id": "8", "name": "Chaussure", "price": 30000.0, "image": "assets/images/chaussure3.png"},
    {"id": "9", "name": "Chaussure", "price": 3000.0, "image": "assets/images/chaussure4.webp"},
    {"id": "10", "name": "sac", "price": 30000.0, "image": "assets/images/sac1.jpg"},
    {"id": "11", "name": "sac", "price": 30000.0, "image": "assets/images/sac2.jpg"},
  ];

  // 3. Variables pour gérer la liste filtrée
  List<Map<String, dynamic>> displayedProducts = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Au début, on affiche tous les produits
    displayedProducts = allProducts;
  }

  // 4. Fonction de filtrage
  void _filterProducts(String query) {
    setState(() {
      displayedProducts = allProducts
          .where((product) =>
          product["name"].toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("e-Store"),
        centerTitle: true,
      ),
      drawer: _buildDrawer(context),
      body: Column(
        children: [
          // --- BARRE DE RECHERCHE ---
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              onChanged: _filterProducts, // Appelé à chaque modification du texte
              decoration: InputDecoration(
                hintText: "Rechercher un produit...",
                prefixIcon: const Icon(Icons.search, color: Color(0xFF0A84FF)),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: Colors.black12),
                ),
              ),
            ),
          ),

          // --- LISTE DE PRODUITS ---
          Expanded(
            child: displayedProducts.isEmpty
                ? const Center(child: Text("Aucun produit trouvé"))
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: displayedProducts.length,
              itemBuilder: (context, index) {
                var product = displayedProducts[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(15),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        product["image"],
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      product["name"],
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1C1C1E)),
                    ),
                    subtitle: Text(
                      "${product["price"]} FCFA",
                      style: const TextStyle(color: Color(0xFFFF9500), fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    trailing: ElevatedButton(
                      child: const Text("Ajouter"),
                      onPressed: () {
                        CartManager.addToCart(product); //
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Produit ajouté au panier !")),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // --- DRAWER ---
  Drawer _buildDrawer(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Color(0xFF0A84FF)),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Menu",
                style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: Colors.black87),
            title: const Text("Accueil"),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart, color: Colors.black87),
            title: const Text("Panier"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())); //
            },
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Colors.black87),
            title: const Text("Profil"),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}