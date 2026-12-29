import 'book_model.dart';

enum PaymentMethodType {
  cash,
  card,
}

class BorrowRequestModel {
  final BookModel book;
  final DateTime returnDate;
  final String location;
  final PaymentMethodType paymentMethod;
  final String? paymentDetails;

  const BorrowRequestModel({
    required this.book,
    required this.returnDate,
    required this.location,
    required this.paymentMethod,
    this.paymentDetails,
  });
}