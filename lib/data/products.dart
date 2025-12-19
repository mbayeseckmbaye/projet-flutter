class Product {
  final String id;
  final String name;
  final String image; // chemin dans assets/images/
  final double price;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });
}

// Liste de produits
List<Product> nProducts = [
  Product(
    id: '1',
    name: 'Chaussure Rouge',
    image: 'assets/images/2.png', // remplace par ton image
    price: 59.99,
  ),
  Product(
    id: '2',
    name: 'T-shirt Bleu',
    image: 'assets/images/3.png', // ajoute l'image dans assets/images/
    price: 29.99,
  ),
  Product(
    id: '3',
    name: 'Casquette Verte',
    image: 'assets/images/4.png',
    price: 19.99,
  ),
  Product(
    id: '4',
    name: 'Sac à dos Noir',
    image: 'assets/images/5.png',
    price: 79.99,
  ),
];
