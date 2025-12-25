import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart'; // INDISPENSABLE pour kIsWeb
import 'package:image_picker/image_picker.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descController = TextEditingController();

  File? _imageFile;          // Utilisé pour Android/iOS
  Uint8List? _webImage;     // Utilisé pour le Web

  final ImagePicker _picker = ImagePicker();
  bool _isLoading = false;

  Future<void> _pickImage() async {
    final XFile? selected = await _picker.pickImage(source: ImageSource.gallery);

    if (selected != null) {
      if (kIsWeb) {
        // Lecture spécifique pour le Web
        var bytes = await selected.readAsBytes();
        setState(() {
          _webImage = bytes;
          _imageFile = File(selected.path); // Juste pour la référence
        });
      } else {
        // Lecture pour Mobile
        setState(() {
          _imageFile = File(selected.path);
        });
      }
    }
  }

  Future<void> _submitProduct() async {
    if ((_webImage == null && _imageFile == null) || _nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Image ou nom manquant")));
      return;
    }

    setState(() => _isLoading = true);

    try {
      var request = http.MultipartRequest('POST', Uri.parse("http://10.151.54.5/taf/add_product.php"));
      request.fields['name'] = _nameController.text;
      request.fields['price'] = _priceController.text;
      request.fields['description'] = _descController.text;

      // ENVOI DE L'IMAGE
      if (kIsWeb) {
        request.files.add(http.MultipartFile.fromBytes(
          'image',
          _webImage!,
          filename: 'upload.jpg',
        ));
      } else {
        request.files.add(await http.MultipartFile.fromPath('image', _imageFile!.path));
      }

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      // LOG POUR DÉBOGUER (Regardez votre console si ça rate)
      print("Réponse du serveur: ${response.body}");

      final data = json.decode(response.body);
      if (data['status'] == "success") {
        Navigator.pop(context);
      }
    } catch (e) {
      print("Erreur: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ajouter un produit"), backgroundColor: Colors.green),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // AFFICHAGE DE L'APERÇU
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(10)),
                child: _webImage != null || _imageFile != null
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: kIsWeb
                      ? Image.memory(_webImage!, fit: BoxFit.cover) // SOLUTION WEB
                      : Image.file(_imageFile!, fit: BoxFit.cover), // SOLUTION MOBILE
                )
                    : const Icon(Icons.add_a_photo, size: 50),
              ),
            ),
            const SizedBox(height: 20),
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Nom")),
            TextField(controller: _priceController, decoration: const InputDecoration(labelText: "Prix")),
            const SizedBox(height: 30),
            _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(onPressed: _submitProduct, child: const Text("Enregistrer")),
          ],
        ),
      ),
    );
  }
}