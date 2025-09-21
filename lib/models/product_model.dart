class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final int categoryId;
  final String? image; // Yeni eklenen image field'ı

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.categoryId,
    this.image, // Opsiyonel image parametresi
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: _parseToInt(json['id']),
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      price: _parseToDouble(json['price']),
      categoryId: _parseToInt(json['categoryId']),
      image: json['image']?.toString(), // JSON'dan image al
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'categoryId': categoryId,
      'image': image, // JSON'a image ekle
    };
  }

  // String'den int'e güvenli dönüşüm
  static int _parseToInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is String) {
      return int.tryParse(value) ?? 0;
    }
    if (value is double) return value.toInt();
    return 0;
  }

  // String'den double'a güvenli dönüşüm
  static double _parseToDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) {
      return double.tryParse(value) ?? 0.0;
    }
    return 0.0;
  }
}
