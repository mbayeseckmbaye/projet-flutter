import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CartManager {
  static List<Map<String, dynamic>> cart = [];

  // FONCTION MANQUANTE : Charge le panier depuis la mémoire du téléphone
  static Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final String? cartString = prefs.getString("cart");

    if (cartString != null) {
      cart = List<Map<String, dynamic>>.from(jsonDecode(cartString));
    }
  }

  static void addToCart(Map<String, dynamic> product) {
    final productId = product['id'].toString();
    final index = cart.indexWhere((item) => item['id'].toString() == productId);

    if (index >= 0) {
      cart[index]['quantity'] = (cart[index]['quantity'] ?? 1) + 1;
    } else {
      Map<String, dynamic> newItem = Map<String, dynamic>.from(product);
      newItem['quantity'] = 1;
      cart.add(newItem);
    }
    saveCart();
  }

  static Future<void> saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("cart", jsonEncode(cart));
  }

  static double getTotal() {
    return cart.fold(0, (sum, item) {
      double price = double.tryParse(item['price'].toString()) ?? 0.0;
      int qty = int.tryParse(item['quantity'].toString()) ?? 1;
      return sum + (price * qty);
    });
  }
}