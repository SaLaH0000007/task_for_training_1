class Product {
  final int id;
  final String title;
  final String description;
  final String category;
  final String image;
  final double price;
  final double rate;
  final int count;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rate,
    required this.count,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final rating = json['rating'] ?? {'rate': 0.0, 'count': 0};
    return Product(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      description: json['description'],
      category: json['category'],
      image: json['image'],
      rate: (rating['rate'] as num).toDouble(),

      count: (rating['count'] as num).toInt(),
    );
  }
}
