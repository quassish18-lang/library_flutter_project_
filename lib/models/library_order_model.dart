enum OrderStatus {
  preparing,
  sent,
  received,
}

enum PaymentStatus {
  unpaid,
  paid,
}

extension OrderStatusLabel on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.preparing:
        return "قيد التحضير";
      case OrderStatus.sent:
        return "تم الإرسال";
      case OrderStatus.received:
        return "مستلمة";
    }
  }
}

extension PaymentStatusLabel on PaymentStatus {
  String get label {
    switch (this) {
      case PaymentStatus.unpaid:
        return "غير مدفوع";
      case PaymentStatus.paid:
        return "مدفوع";
    }
  }
}

class LibraryOrderModel {
  final String id;
  final String studentName;
  final String bookTitle;
  final String location;
  final DateTime orderDate;
  final DateTime returnDate;
  final double amount;
  final OrderStatus orderStatus;
  final PaymentStatus paymentStatus;

  const LibraryOrderModel({
    required this.id,
    required this.studentName,
    required this.bookTitle,
    required this.location,
    required this.orderDate,
    required this.returnDate,
    required this.amount,
    required this.orderStatus,
    required this.paymentStatus,
  });

  LibraryOrderModel copyWith({
    OrderStatus? orderStatus,
    PaymentStatus? paymentStatus,
  }) {
    return LibraryOrderModel(
      id: id,
      studentName: studentName,
      bookTitle: bookTitle,
      location: location,
      orderDate: orderDate,
      returnDate: returnDate,
      amount: amount,
      orderStatus: orderStatus ?? this.orderStatus,
      paymentStatus: paymentStatus ?? this.paymentStatus,
    );
  }
}

final List<LibraryOrderModel> sampleLibraryOrders = [
  LibraryOrderModel(
    id: "ORD-101",
    studentName: "سارة الأحمد",
    bookTitle: "Clean Architecture",
    location: "Damascus - Al-Mazzeh",
    orderDate: DateTime.now().subtract(const Duration(days: 2)),
    returnDate: DateTime.now().add(const Duration(days: 12)),
    amount: 18.50,
    orderStatus: OrderStatus.preparing,
    paymentStatus: PaymentStatus.unpaid,
  ),
  LibraryOrderModel(
    id: "ORD-102",
    studentName: "رامي الخطيب",
    bookTitle: "Deep Learning",
    location: "University Library",
    orderDate: DateTime.now().subtract(const Duration(days: 6)),
    returnDate: DateTime.now().add(const Duration(days: 15)),
    amount: 24.00,
    orderStatus: OrderStatus.sent,
    paymentStatus: PaymentStatus.paid,
  ),
  LibraryOrderModel(
    id: "ORD-103",
    studentName: "نور الحلبي",
    bookTitle: "Design Patterns",
    location: "Damascus - Shaalan",
    orderDate: DateTime.now().subtract(const Duration(days: 14)),
    returnDate: DateTime.now().add(const Duration(days: 4)),
    amount: 15.00,
    orderStatus: OrderStatus.received,
    paymentStatus: PaymentStatus.paid,
  ),
];