
class Item {
  final int id;
  final String title;
  final String thumbnail;
  final String image;
  final String category;
  final String description;
  final double price;
  final double rating;

  Item({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.image,
    required this.category,
    required this.description,
    required this.price,
    required this.rating,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    final List imagens = json['images'] ?? [];

    return Item(
      id: json['id'],
      title: json['title'],
      thumbnail: json['thumbnail'],
      image: imagens.isNotEmpty ? imagens[0] : json['thumbnail'],
      category: json['category'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
    );
  }
}
