class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String image;
  final double rating;
  bool isFavorite;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.rating,
    this.isFavorite = false,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      description: json['description'],
      image: json['image'],
      rating: json['rating'] is Map
          ? (json['rating']['rate'] as num).toDouble()
          : (json['rating'] as num).toDouble(),
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'image': image,
      'rating': {'rate': rating},
      'isFavorite': isFavorite,
    };
  }

  Product copyWith({bool? isFavorite}) {
    return Product(
      id: id,
      title: title,
      price: price,
      description: description,
      image: image,
      rating: rating,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}