import 'package:dio/dio.dart';

class MockInterceptor extends Interceptor {
  int _nextOrderId = 104;

final Set<int> _favoriteIds = {};
  final List<Map<String, dynamic>> _categories =   [
    {'id': 1, 'name': 'روايات', 'slug': 'novels', 'books_count': 2},
    {'id': 2, 'name': 'تاريخ', 'slug': 'history', 'books_count': 1},
    {'id': 3, 'name': 'تطوير ذات', 'slug': 'self-dev', 'books_count': 1},
    {'id': 4, 'name': 'تقنية وبرمجة', 'slug': 'tech', 'books_count': 2},
  ];

  final List<Map<String, dynamic>> _books = [
    {
      'id': 1,
      'title': 'قواعد العشق الأربعون',
      'author': 'إليف شافاق',
      'description':
          'رواية تمزج بين قصة معاصرة ورحلة تاريخية حول جلال الدين الرومي وشمس التبريزي.',
      'price': 25000,
      'quantity': 5,
      'available_quantity': 5,
      'is_available': true,
      'category_id': 1,
      'category': {'id': 1, 'name': 'روايات'},
      'cover_url': null,
      'cover_image': null,
      'isbn': '978-9953-0-0001-1',
      'publisher': 'دار الآداب',
      'publish_year': 2012,
      'pages': 512,
    },
    {
      'id': 2,
      'title': 'ثلاثية غرناطة',
      'author': 'رضوى عاشور',
      'description':
          'عمل أدبي يروي حياة عائلة أندلسية في غرناطة عبر عدة أجيال بعد سقوطها.',
      'price': 30000,
      'quantity': 3,
      'available_quantity': 3,
      'is_available': true,
      'category_id': 1,
      'category': {'id': 1, 'name': 'روايات'},
      'cover_url': null,
      'cover_image': null,
      'isbn': '978-9770-9-1122-3',
      'publisher': 'دار الشروق',
      'publish_year': 1994,
      'pages': 504,
    },
    {
      'id': 3,
      'title': 'مقدمة ابن خلدون',
      'author': 'عبد الرحمن ابن خلدون',
      'description':
          'كتاب مؤسس في علم الاجتماع والتاريخ وتحليل قيام الدول وعمرانها.',
      'price': 40000,
      'quantity': 2,
      'available_quantity': 2,
      'is_available': true,
      'category_id': 2,
      'category': {'id': 2, 'name': 'تاريخ'},
      'cover_url': null,
      'cover_image': null,
      'isbn': '978-9953-0-2233-4',
      'publisher': 'دار الفكر',
      'publish_year': 1377,
      'pages': 680,
    },
    {
      'id': 4,
      'title': 'العادات الذرية',
      'author': 'جيمس كلير',
      'description':
          'دليل عملي لبناء عادات إيجابية صغيرة تحقق نتائج كبيرة مع الوقت.',
      'price': 22000,
      'quantity': 4,
      'available_quantity': 4,
      'is_available': true,
      'category_id': 3,
      'category': {'id': 3, 'name': 'تطوير ذات'},
      'cover_url': null,
      'cover_image': null,
      'isbn': '978-0735-2-1129-2',
      'publisher': 'التنوير',
      'publish_year': 2018,
      'pages': 320,
    },
    {
      'id': 5,
      'title': 'الكود النظيف (Clean Code)',
      'author': 'روبرت مارتن',
      'description':
          'مبادئ عملية لكتابة كود برمجي قابل للقراءة والصيانة وسهل الاختبار.',
      'price': 35000,
      'quantity': 6,
      'available_quantity': 6,
      'is_available': true,
      'category_id': 4,
      'category': {'id': 4, 'name': 'تقنية وبرمجة'},
      'cover_url': null,
      'cover_image': null,
      'isbn': '978-0132-3-5088-4',
      'publisher': 'Prentice Hall',
      'publish_year': 2008,
      'pages': 464,
    },
    {
      'id': 6,
      'title': 'تطوير تطبيقات Flutter',
      'author': 'مؤلف تقني',
      'description':
          'نسخة حالياً نفدت من المخزون لتجربة حالة الكتاب غير المتوفر في الواجهة.',
      'price': 28000,
      'quantity': 0,
      'available_quantity': 0,
      'is_available': false,
      'category_id': 4,
      'category': {'id': 4, 'name': 'تقنية وبرمجة'},
      'cover_url': null,
      'cover_image': null,
      'isbn': '978-1111-1-1111-1',
      'publisher': 'الدار التقنية',
      'publish_year': 2025,
      'pages': 380,
    },
  ];

  late final List<Map<String, dynamic>> _orders = [
    {
      'id': 101,
      'status': 'preparing',
      'payment_status': 'unpaid',
      'payment_method': 'cash',
      'payment_info': 'الاتصال قبل التوصيل',
      'address': 'دمشق - المزة - شارع الفيلات',
      'lat': 33.5012,
      'lng': 36.2564,
      'created_at': '${_todayPlus(-1)} 11:20:00',
      'total_price': 25000,
      'items': [
        {
          'id': 1,
          'book_id': 1,
          'quantity': 1,
          'price': 25000,
          'return_date': _todayPlus(10),
          'returned_at': null,
          'days_left': 10,
          'book': _books[0],
        },
      ],
    },
    {
      // هذا الطلب بحالة shipped لحتى تجرّب زر "تم الاستلام" فوراً
      'id': 102,
      'status': 'shipped',
      'payment_status': 'paid',
      'payment_method': 'transfer',
      'payment_info': 'TXN-88412',
      'address': 'دمشق - البرامكة - قرب تجمع الهمك',
      'lat': 33.5089,
      'lng': 36.2903,
      'created_at': '${_todayPlus(-4)} 14:05:00',
      'total_price': 57000,
      'items': [
        {
          'id': 2,
          'book_id': 4,
          'quantity': 1,
          'price': 22000,
          'return_date': _todayPlus(2),
          'returned_at': null,
          'days_left': 2,
          'book': _books[3],
        },
        {
          'id': 3,
          'book_id': 5,
          'quantity': 1,
          'price': 35000,
          'return_date': _todayPlus(6),
          'returned_at': null,
          'days_left': 6,
          'book': _books[4],
        },
      ],
    },
    {
      // هذا الطلب بحالة received لحتى يظهر في شاشة الأرشيف مباشرة
      'id': 103,
      'status': 'received',
      'payment_status': 'paid',
      'payment_method': 'cash',
      'payment_info': null,
      'address': 'دمشق - أبو رمانة',
      'lat': 33.5210,
      'lng': 36.2801,
      'created_at': '${_todayPlus(-15)} 09:40:00',
      'total_price': 30000,
      'items': [
        {
          'id': 4,
          'book_id': 2,
          'quantity': 1,
          'price': 30000,
          'return_date': _todayPlus(-2),
          'returned_at': _todayPlus(-2),
          'days_left': -2,
          'book': _books[1],
        },
      ],
    },
  ];

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // محاكاة تأخير شبكة بسيط لحتى تشوف مؤشر التحميل
    await Future.delayed(const Duration(milliseconds: 250));
for (final b in _books) {
  b['is_favorite'] = _favoriteIds.contains(b['id']);
}
    final method = options.method.toUpperCase();
    var path = options.uri.path;
    if (path.startsWith('/api/v1')) {
      path = path.substring('/api/v1'.length);
    }
    if (!path.startsWith('/')) path = '/$path';
    if (path.length > 1 && path.endsWith('/')) {
      path = path.substring(0, path.length - 1);
    }

    final params = options.queryParameters;

    // 1. التصنيفات
    if (method == 'GET' && path == '/categories') {
      return _respond(handler, options, {'data': _categories});
    }

    // 2. كتب تصنيف معيّن (/categories/{id}/books)
    final catBooksMatch = RegExp(r'^/categories/(\d+)/books$').firstMatch(path);
    if (method == 'GET' && catBooksMatch != null) {
      final catId = int.parse(catBooksMatch.group(1)!);
      final filtered = _books.where((b) => b['category_id'] == catId).toList();
      return _respond(handler, options, _paginated(filtered));
    }

    // 3. قائمة الكتب والبحث
    if (method == 'GET' && (path == '/books' || path == '/books/search')) {
      final catId = int.tryParse(params['category_id']?.toString() ?? '');
      final query = (params['search'] ?? params['q'] ?? params['keyword'] ?? '')
          .toString()
          .trim()
          .toLowerCase();

      final filtered = _books.where((b) {
        final matchCat = catId == null || b['category_id'] == catId;
        final title = (b['title'] as String).toLowerCase();
        final author = (b['author'] as String).toLowerCase();
        final matchQuery =
            query.isEmpty || title.contains(query) || author.contains(query);
        return matchCat && matchQuery;
      }).toList();

      return _respond(handler, options, _paginated(filtered));
    }

    // 4. تفاصيل كتاب
    final bookMatch = RegExp(r'^/books/(\d+)$').firstMatch(path);
    if (method == 'GET' && bookMatch != null) {
      final id = int.parse(bookMatch.group(1)!);
      final book = _books.where((b) => b['id'] == id).firstOrNull;
      if (book == null) {
        return _respond(
          handler,
          options,
          {'message': 'الكتاب غير موجود'},
          statusCode: 404,
        );
      }
      return _respond(handler, options, {'data': book});
    }

    // 5. الأرشيف (يجب فحصه قبل /orders/{id})
    if (method == 'GET' && path == '/orders/archive') {
      final archived =
          _orders.where((o) => o['status'] == 'received').toList();
      return _respond(handler, options, {'data': archived});
    }

    // 6. قائمة الطلبات مع الفلترة بالحالة
    if (method == 'GET' && path == '/orders') {
      final status = params['status']?.toString();
      final filtered = (status == null || status.isEmpty)
          ? _orders
          : _orders.where((o) => o['status'] == status).toList();
      return _respond(handler, options, _paginated(filtered));
    }

    // 7. إنشاء طلب جديد من شاشة Checkout
    if (method == 'POST' && path == '/orders') {
      final body = options.data is Map<String, dynamic>
          ? options.data as Map<String, dynamic>
          : <String, dynamic>{};
      final rawItems = body['items'] is List ? body['items'] as List : [];

      double totalPrice = 0;
      final orderItems = <Map<String, dynamic>>[];
      for (var i = 0; i < rawItems.length; i++) {
        final raw = rawItems[i];
        if (raw is! Map<String, dynamic>) continue;

        final bookId = (raw['book_id'] as num?)?.toInt() ?? 0;
        final qty = (raw['quantity'] as num?)?.toInt() ?? 1;
        final returnDate = raw['return_date']?.toString() ?? _todayPlus(7);
        final book = _books.where((b) => b['id'] == bookId).firstOrNull;
        final price = book != null ? (book['price'] as num).toDouble() : 0.0;
        totalPrice += price * qty;

        orderItems.add({
          'id': DateTime.now().millisecondsSinceEpoch + i,
          'book_id': bookId,
          'quantity': qty,
          'price': price,
          'return_date': returnDate,
          'returned_at': null,
          'days_left': _daysLeft(returnDate),
          'book': book ?? {'id': bookId, 'title': 'كتاب', 'author': ''},
        });
      }

      final newOrder = {
        'id': _nextOrderId++,
        'status': 'preparing',
        'payment_status': 'unpaid',
        'payment_method': body['payment_method'] ?? 'cash',
        'payment_info': body['payment_info'],
        'address': body['address'] ?? '',
        'lat': body['lat'],
        'lng': body['lng'],
        'created_at': '${_todayPlus(0)} 12:00:00',
        'total_price': totalPrice,
        'items': orderItems,
      };

      _orders.insert(0, newOrder);
      return _respond(
        handler,
        options,
        {'data': newOrder, 'message': 'تم إنشاء الطلب بنجاح'},
        statusCode: 201,
      );
    }

    // 8. تفاصيل طلب معيّن
    final orderMatch = RegExp(r'^/orders/(\d+)$').firstMatch(path);
    if (method == 'GET' && orderMatch != null) {
      final id = int.parse(orderMatch.group(1)!);
      final order = _orders.where((o) => o['id'] == id).firstOrNull;
      if (order == null) {
        return _respond(
          handler,
          options,
          {'message': 'الطلب غير موجود'},
          statusCode: 404,
        );
      }
      return _respond(handler, options, {'data': order});
    }

    // 9. تغيير حالة الطلب (زر "تم الاستلام")
    final statusMatch = RegExp(r'^/orders/(\d+)/status$').firstMatch(path);
    if (method == 'PATCH' && statusMatch != null) {
      final id = int.parse(statusMatch.group(1)!);
      final order = _orders.where((o) => o['id'] == id).firstOrNull;
      if (order == null) {
        return _respond(
          handler,
          options,
          {'message': 'الطلب غير موجود'},
          statusCode: 404,
        );
      }
      final body = options.data is Map<String, dynamic>
          ? options.data as Map<String, dynamic>
          : <String, dynamic>{};
      order['status'] = body['status'] ?? 'received';
      return _respond(handler, options, {'data': order});
    }

    // 10. تقرير عدد الطلبيات
    if (method == 'GET' && path == '/reports/orders') {
      final group = params['group']?.toString() ?? 'month';
      final series = group == 'day'
          ? [
              {'label': _todayPlus(-6), 'count': 1},
              {'label': _todayPlus(-4), 'count': 2},
              {'label': _todayPlus(-2), 'count': 1},
              {'label': _todayPlus(0), 'count': _orders.length > 3 ? 2 : 1},
            ]
          : [
              {'label': '2026-10', 'count': 2},
              {'label': '2026-11', 'count': 4},
              {'label': '2026-12', 'count': _orders.length},
            ];
      final total =
          series.fold<int>(0, (sum, p) => sum + (p['count'] as int));
      return _respond(handler, options, {
        'data': {'total': total, 'series': series},
      });
    }

    // 11. تقرير عدد الكتب المستعارة
    if (method == 'GET' && path == '/reports/borrowed-books') {
      final series = [
        {'label': '2026-10', 'count': 3},
        {'label': '2026-11', 'count': 6},
        {
          'label': '2026-12',
          'count': _orders.fold<int>(
            0,
            (sum, o) => sum + (o['items'] as List).length,
          ),
        },
      ];
      final total =
          series.fold<int>(0, (sum, p) => sum + (p['count'] as int));
      return _respond(handler, options, {
        'data': {'total': total, 'series': series},
      });
    }
// 12. جلب قائمة المفضلة
if (method == 'GET' &&
    (path == '/favorites' ||
        path == '/books/favorites' ||
        path == '/me/favorites')) {
  final favBooks =
      _books.where((b) => _favoriteIds.contains(b['id'])).toList();
  return _respond(handler, options, _paginated(favBooks));
}

// 13. إضافة / إزالة / تبديل كتاب في المفضلة
final favIdMatch = RegExp(
  r'^/(?:favorites|books)/(\d+)(?:/favorite|/favorites|/toggle)?$',
).firstMatch(path);

final isFavActionPath = path == '/favorites' ||
    path == '/favorites/toggle' ||
    (favIdMatch != null &&
        (path.startsWith('/favorites/') ||
            path.endsWith('/favorite') ||
            path.endsWith('/favorites')));

if ((method == 'POST' || method == 'DELETE') && isFavActionPath) {
  final body = options.data is Map<String, dynamic>
      ? options.data as Map<String, dynamic>
      : <String, dynamic>{};

  final bookId = favIdMatch != null
      ? int.tryParse(favIdMatch.group(1)!)
      : (body['book_id'] as num?)?.toInt();

  if (bookId == null) {
    return _respond(
      handler,
      options,
      {'message': 'معرّف الكتاب غير صالح'},
      statusCode: 422,
    );
  }

  bool isFav;
  if (method == 'DELETE') {
    _favoriteIds.remove(bookId);
    isFav = false;
  } else {
    if (_favoriteIds.contains(bookId)) {
      _favoriteIds.remove(bookId);
      isFav = false;
    } else {
      _favoriteIds.add(bookId);
      isFav = true;
    }
  }

  Map<String, dynamic>? book;
  for (final b in _books) {
    if (b['id'] == bookId) {
      b['is_favorite'] = isFav;
      book = b;
      break;
    }
  }

  return _respond(handler, options, {
    'data': book ?? {'id': bookId, 'is_favorite': isFav},
    'is_favorite': isFav,
    'favorited': isFav,
    'message': isFav ? 'تمت الإضافة إلى المفضلة' : 'تمت الإزالة من المفضلة',
  });
}
    return handler.next(options);
  }

 Map<String, dynamic> _paginated(List<Map<String, dynamic>> items) => {
      'data': items,
      'meta': {
        'current_page': 1,
        'last_page': 1,
        'total': items.length,
      },
    };

  void _respond(
    RequestInterceptorHandler handler,
    RequestOptions options,
    dynamic data, {
    int statusCode = 200,
  }) {
    handler.resolve(
      Response<dynamic>(
        requestOptions: options,
        statusCode: statusCode,
        data: data,
      ),
    );
  }

  String _todayPlus(int days) {
    final d = DateTime.now().add(Duration(days: days));
    final y = d.year.toString().padLeft(4, '0');
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '$y-$m-$day';
  }

  int _daysLeft(String returnDate) {
    final target = DateTime.tryParse(returnDate);
    if (target == null) return 0;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return DateTime(target.year, target.month, target.day)
        .difference(today)
        .inDays;
  }
}