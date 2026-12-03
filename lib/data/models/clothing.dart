class Clothing {
  final String id;
  final String title, category, size, brand, imageUrl;
  final double price;

  const Clothing({
    required this.id,
    required this.title,
    required this.category,
    required this.size,
    required this.brand,
    required this.imageUrl,
    required this.price,
  });

  // Plain Dart in, plain Dart out: no Firestore types here
  factory Clothing.fromMap(String id, Map<String, dynamic> map) => Clothing(
    id: id,
    title: map['title'] ?? '',
    category: map['category'] ?? '',
    size: map['size'] ?? '',
    brand: map['brand'] ?? '',
    imageUrl: map['imageUrl'] ?? '',
    price: double.tryParse('${map['price']}') ?? 0,
  );

  Map<String, dynamic> toMap() => {
    'title': title,
    'category': category,
    'size': size,
    'brand': brand,
    'imageUrl': imageUrl,
    'price': price,
  };
}
