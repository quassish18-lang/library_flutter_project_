import '../../../books/data/models/book_model.dart';

class CartItemModel {
  final BookModel book;
  final int quantity;
  final DateTime? returnDate;

  const CartItemModel({
    required this.book,
    this.quantity = 1,
    this.returnDate,
  });

  double get subtotal => book.price * quantity;

  CartItemModel copyWith({
    BookModel? book,
    int? quantity,
    DateTime? returnDate,
  }) {
    return CartItemModel(
      book: book ?? this.book,
      quantity: quantity ?? this.quantity,
      returnDate: returnDate ?? this.returnDate,
    );
  }

  /// تحويل التاريخ لصيغة YYYY-MM-DD المطلوبة في الـ API
  String? get formattedReturnDate {
    if (returnDate == null) return null;
    final y = returnDate!.year.toString().padLeft(4, '0');
    final m = returnDate!.month.toString().padLeft(2, '0');
    final d = returnDate!.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  Map<String, dynamic> toOrderItemJson() => {
        'book_id': book.id,
        'quantity': quantity,
        'return_date': formattedReturnDate,
      };
}