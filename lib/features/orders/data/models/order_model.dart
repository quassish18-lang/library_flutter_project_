class OrderItemModel {
  final int? id;
  final int bookId;
  final String bookTitle;
  final String? bookAuthor;
  final String? bookCoverUrl;
  final int quantity;
  final double price;
  final String returnDate;
  final String? returnedAt;
  final int? daysLeft;

  const OrderItemModel({
    this.id,
    required this.bookId,
    required this.bookTitle,
    this.bookAuthor,
    this.bookCoverUrl,
    required this.quantity,
    required this.price,
    required this.returnDate,
    this.returnedAt,
    this.daysLeft,
  });

  double get subtotal => price * quantity;

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    final bookMap = json['book'] is Map<String, dynamic>
        ? json['book'] as Map<String, dynamic>
        : null;

    return OrderItemModel(
      id: (json['id'] as num?)?.toInt(),
      bookId: (json['book_id'] as num?)?.toInt() ??
          (bookMap?['id'] as num?)?.toInt() ??
          0,
      bookTitle: bookMap?['title'] as String? ??
          json['book_title'] as String? ??
          'كتاب',
      bookAuthor: bookMap?['author'] as String?,
      bookCoverUrl: bookMap?['cover_url'] as String? ??
          bookMap?['cover_image'] as String?,
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
      price: _parseDouble(json['price']),
      returnDate: json['return_date'] as String? ?? '',
      returnedAt: json['returned_at'] as String?,
      daysLeft: (json['days_left'] as num?)?.toInt(),
    );
  }

  static double _parseDouble(dynamic value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }
}

class OrderModel {
  final int id;
  final String status; // preparing | shipped | received
  final String paymentStatus; // unpaid | paid
  final String? paymentMethod;
  final String? paymentInfo;
  final String address;
  final double? lat;
  final double? lng;
  final List<OrderItemModel> items;
  final String? createdAt;
  final double? _apiTotal;

  const OrderModel({
    required this.id,
    required this.status,
    required this.paymentStatus,
    this.paymentMethod,
    this.paymentInfo,
    required this.address,
    this.lat,
    this.lng,
    required this.items,
    this.createdAt,
    double? apiTotal,
  }) : _apiTotal = apiTotal;

  /// المستعير يظهر له زر "تم الاستلام" فقط عندما تكون الحالة shipped
  bool get canMarkAsReceived => status == 'shipped';

  bool get isPaid => paymentStatus == 'paid';

  int get totalBooksCount =>
      items.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      _apiTotal ?? items.fold(0.0, (sum, item) => sum + item.subtotal);

  String get statusLabel {
    switch (status) {
      case 'preparing':
        return 'قيد التحضير';
      case 'shipped':
        return 'تم الإرسال';
      case 'received':
        return 'مستلمة';
      default:
        return status;
    }
  }

  String get paymentStatusLabel => isPaid ? 'مدفوع' : 'غير مدفوع';

  String get paymentMethodLabel {
    switch (paymentMethod) {
      case 'cash':
        return 'نقدي عند الاستلام';
      case 'transfer':
        return 'حوالة / دفع إلكتروني';
      default:
        return paymentMethod ?? 'غير محدد';
    }
  }

  /// تنسيق مختصر لتاريخ إنشاء الطلب (YYYY-MM-DD)
  String get formattedCreatedAt {
    if (createdAt == null || createdAt!.isEmpty) return '';
    return createdAt!.length >= 10 ? createdAt!.substring(0, 10) : createdAt!;
  }

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'] as List? ?? [];
    final parsedItems = rawItems
        .whereType<Map<String, dynamic>>()
        .map(OrderItemModel.fromJson)
        .toList();

    final rawTotal = json['total_price'] ?? json['total'];

    return OrderModel(
      id: (json['id'] as num).toInt(),
      status: json['status'] as String? ?? 'preparing',
      paymentStatus: json['payment_status'] as String? ?? 'unpaid',
      paymentMethod: json['payment_method'] as String?,
      paymentInfo: json['payment_info'] as String?,
      address: json['address'] as String? ?? '',
      lat: _parseNullableDouble(json['lat']),
      lng: _parseNullableDouble(json['lng']),
      items: parsedItems,
      createdAt: json['created_at'] as String?,
      apiTotal: _parseNullableDouble(rawTotal),
    );
  }

  static double? _parseNullableDouble(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }
}