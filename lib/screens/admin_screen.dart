import 'package:flutter/material.dart';
import 'add_product_screen.dart'; // Pour ajouter des produits avec photo
import 'login_screen.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  // Fonction pour créer les boutons du menu admin
  Widget _adminCard(BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              blurRadius: 5,
              offset: const Offset(0, 3),
            )
          ],
          border: Border.all(color: color.withOpacity(0.5)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 45, color: color),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Tableau de Bord Admin"),
        backgroundColor: Colors.redAccent,
        centerTitle: true,
        actions: [
          // Bouton de déconnexion sécurisé
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                    (route) => false,
              );
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Gestion de la boutique",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2, // 2 colonnes
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                children: [
                  // 1. AJOUTER PRODUIT
                  _adminCard(context, "Ajouter Produit", Icons.add_a_photo, Colors.green, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AddProductScreen()),
                    );
                  }),

                  // 2. GÉRER PRODUITS (Modifier/Supprimer)
                  _adminCard(context, "Gérer Produits", Icons.inventory_2, Colors.orange, () {
                    // Nous créerons ManageProductsScreen juste après
                    _showInfo(context, "Page de gestion en cours de création");
                  }),

                  // 3. COMMANDES
                  _adminCard(context, "Commandes", Icons.shopping_cart_checkout, Colors.blue, () {
                    _showInfo(context, "Liste des commandes clients");
                  }),

                  // 4. CLIENTS
                  _adminCard(context, "Liste Clients", Icons.people_alt, Colors.purple, () {
                    _showInfo(context, "Affichage des comptes clients");
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Petite aide pour afficher un message si la page n'est pas encore prête
  void _showInfo(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.blueGrey),
    );
  }
}