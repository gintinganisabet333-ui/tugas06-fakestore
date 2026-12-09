class ProductModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final double ratingRate;
  final int ratingCount;

  const ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.ratingRate,
    required this.ratingCount,
  });

  // Deserialisasi null-safe termasuk nested object `rating`
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final rating = json['rating'] as Map<String, dynamic>?;
    return ProductModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: json['title']?.toString() ?? 'Tanpa Judul',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description']?.toString() ?? 'Deskripsi tidak tersedia.',
      category: json['category']?.toString() ?? '-',
      image: json['image']?.toString() ?? '',
      ratingRate: (rating?['rate'] as num?)?.toDouble() ?? 0.0,
      ratingCount: (rating?['count'] as num?)?.toInt() ?? 0,
    );
  }
}
