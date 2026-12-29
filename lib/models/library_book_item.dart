class LibraryBookItem {
  final String id;
  final String title;
  final String category;
  final String author;
  final int availableQuantity;
  final double price;
  final String description;

  const LibraryBookItem({
    required this.id,
    required this.title,
    required this.category,
    required this.author,
    required this.availableQuantity,
    required this.price,
    required this.description,
  });

  LibraryBookItem copyWith({
    String? title,
    String? category,
    String? author,
    int? availableQuantity,
    double? price,
    String? description,
  }) {
    return LibraryBookItem(
      id: id,
      title: title ?? this.title,
      category: category ?? this.category,
      author: author ?? this.author,
      availableQuantity: availableQuantity ?? this.availableQuantity,
      price: price ?? this.price,
      description: description ?? this.description,
    );
  }
}