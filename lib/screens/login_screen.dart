import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// Importe tes autres pages ici
import 'register_screen.dart';
import 'home_screen.dart';
import 'admin_screen.dart'; // N'oublie pas de créer ce fichier

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  Future<void> _login() async {
    // 1. Validation locale
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      _showSnackBar("Veuillez remplir tous les champs", Colors.orange);
      return;
    }

    setState(() => _isLoading = true);

    try {
      // 2. Appel API (Vérifie bien que ton IP est toujours 10.151.54.5)
      final response = await http.post(
        Uri.parse("http://10.151.54.5/taf/login.php"),
        body: {
          "email": _emailController.text.trim(),
          "password": _passwordController.text,
        },
      ).timeout(const Duration(seconds: 10));

      // Debug console pour voir la réponse PHP
      print("Réponse serveur : ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == "success") {
          if (!mounted) return;

          String userEmail = _emailController.text.trim().toLowerCase();

          // 3. LOGIQUE DE REDIRECTION ADMIN vs CLIENT
          if (userEmail == "mbayeseckmbaye84@gmail.com") {
            _showSnackBar("Bienvenue Admin !", Colors.blue);
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const AdminScreen()),
            );
          } else {
            _showSnackBar("Connexion réussie", Colors.green);
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
          }
        } else {
          _showSnackBar(data['message'], Colors.red);
        }
      } else {
        _showSnackBar("Erreur serveur : ${response.statusCode}", Colors.red);
      }
    } catch (e) {
      print("Erreur fatale : $e");
      _showSnackBar("Impossible de contacter le serveur", Colors.red);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // Fonction utilitaire pour afficher les messages
  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Connexion E-Store"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Icon(Icons.shopping_cart, size: 100, color: Colors.blue),
            const SizedBox(height: 40),

            // Champ Email
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: "Email",
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // Champ Mot de passe
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Mot de passe",
                prefixIcon: Icon(Icons.lock),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),

            // Bouton de connexion
            _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
              onPressed: _login,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text("SE CONNECTER", style: TextStyle(fontSize: 18)),
            ),

            const SizedBox(height: 20),

            // Lien vers inscription
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RegisterScreen()),
                );
              },
              child: const Text("Nouveau ici ? Créez un compte"),
            ),
          ],
        ),
      ),
    );
  }
}