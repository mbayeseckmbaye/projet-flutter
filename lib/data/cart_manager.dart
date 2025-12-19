import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CartManager {
  static List<Map<String, dynamic>> cart = [];

  static Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString("cart");
    if (data != null) {
      List decoded = jsonDecode(data);
      cart = decoded.map((e) => Map<String, dynamic>.from(e)).toList();
    }
  }

  static Future<void> saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("cart", jsonEncode(cart));
  }

  static void addToCart(Map<String, dynamic> product) {
    final index = cart.indexWhere((item) => item['id'] == product['id']);
    if (index >= 0) {
      cart[index]['quantity'] += 1;
    } else {
      cart.add({...product, 'quantity': 1});
    }
    saveCart();
  }

  static void removeFromCart(String id) {
    cart.removeWhere((item) => item['id'] == id);
    saveCart();
  }

  static double getTotal() {
    return cart.fold(0, (sum, item) => sum + (item['price'] ?? 0) * (item['quantity'] ?? 1));
  }
}
