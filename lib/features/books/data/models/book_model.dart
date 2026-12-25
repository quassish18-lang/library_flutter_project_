import 'category_model.dart';

class BookModel {
  final int id;
  final String title;
  final String author;
  final CategoryModel? category;
  final int? categoryId;
  final int quantity;
  final double price;
  final String description;
  final String? coverUrl;
  final bool isFavorite;

  const BookModel({
    required this.id,
    required this.title,
    required this.author,
    this.category,
    this.categoryId,
    required this.quantity,
    required this.price,
    required this.description,
    this.coverUrl,
    this.isFavorite = false,
  });

  bool get isAvailable => quantity > 0;

  factory BookModel.fromJson(Map<String, dynamic> json) {
    final categoryJson = json['category'];
    final parsedCategory = categoryJson is Map<String, dynamic>
        ? CategoryModel.fromJson(categoryJson)
        : null;

    return BookModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String? ?? '',
      author: json['author'] as String? ?? '',
      category: parsedCategory,
      categoryId: (json['category_id'] as num?)?.toInt() ?? parsedCategory?.id,
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
      price: _parseDouble(json['price']),
      description: json['description'] as String? ?? '',
      coverUrl: json['cover_url'] as String? ?? json['cover_image'] as String?,
      isFavorite: json['is_favorite'] as bool? ?? false,
    );
  }

  static double _parseDouble(dynamic value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  BookModel copyWith({
    int? id,
    String? title,
    String? author,
    CategoryModel? category,
    int? categoryId,
    int? quantity,
    double? price,
    String? description,
    String? coverUrl,
    bool? isFavorite,
  }) {
    return BookModel(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      category: category ?? this.category,
      categoryId: categoryId ?? this.categoryId,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      description: description ?? this.description,
      coverUrl: coverUrl ?? this.coverUrl,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'author': author,
        'category_id': categoryId ?? category?.id,
        if (category != null) 'category': category!.toJson(),
        'quantity': quantity,
        'price': price,
        'description': description,
        'cover_url': coverUrl,
        'is_favorite': isFavorite,
      };
}