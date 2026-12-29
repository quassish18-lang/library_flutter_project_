// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'مكتبتي';

  @override
  String get home => 'الرئيسية';

  @override
  String get categories => 'التصنيفات';

  @override
  String get myOrders => 'طلباتي';

  @override
  String get archive => 'الأرشيف';

  @override
  String get reports => 'التقارير';

  @override
  String get cart => 'السلة';

  @override
  String get welcomeBack => 'مرحباً بك';

  @override
  String get whatWillYouReadToday => 'ماذا تقرأ اليوم؟';

  @override
  String get searchBooksHint => 'ابحث باسم الكتاب أو المؤلف أو التصنيف';

  @override
  String get failedLoadCategories => 'تعذر تحميل التصنيفات';

  @override
  String get failedLoadBooks => 'تعذر تحميل الكتب، تأكد من الاتصال بالسيرفر';

  @override
  String get all => 'الكل';

  @override
  String get preparing => 'قيد التحضير';

  @override
  String get shipped => 'تم الإرسال';

  @override
  String get received => 'مستلمة';

  @override
  String get failedLoadOrders => 'تعذر تحميل الطلبات';

  @override
  String get borrowingReport => 'تقرير الاستعارات';

  @override
  String get timePeriod => 'الفترة الزمنية';

  @override
  String get from => 'من';

  @override
  String get to => 'إلى';

  @override
  String get change => 'تغيير';

  @override
  String get groupBy => 'التجميع حسب:';

  @override
  String get monthly => 'شهري';

  @override
  String get daily => 'يومي';

  @override
  String get failedLoadReport => 'تعذر تحميل بيانات التقرير';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get addToCart => 'أضف إلى السلة';

  @override
  String get outOfStock => 'غير متوفر حالياً';

  @override
  String get checkout => 'إتمام الطلب';

  @override
  String get confirmOrder => 'تأكيد طلب الاستعارة';

  @override
  String get deliveryAddress => 'عنوان التوصيل والموقع';

  @override
  String get detectLocation => 'تحديد موقعي الحالي (GPS)';

  @override
  String get paymentMethod => 'طريقة الدفع';

  @override
  String get cashOnDelivery => 'دفع نقدي عند الاستلام';

  @override
  String get bankTransfer => 'حوالة / دفع إلكتروني';

  @override
  String get totalPrice => 'المبلغ الإجمالي';

  @override
  String get markAsReceived => 'تأكيد الاستلام';

  @override
  String get noBooksAvailable => 'لا توجد كتب متوفرة حالياً';

  @override
  String get newArrivals => 'وصل حديثاً';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get mostBorrowed => 'الأكثر استعارة';

  @override
  String get noOrdersInStatus => 'لا توجد طلبات ضمن هذه الحالة';

  @override
  String get previous => 'السابق';

  @override
  String get next => 'التالي';

  @override
  String get oneBook => 'كتاب واحد';

  @override
  String get booksWord => 'كتب';

  @override
  String get orderLabel => 'طلب';

  @override
  String get currencySyp => 'ل.س';

  @override
  String get viewDetails => 'عرض التفاصيل';

  @override
  String get paid => 'مدفوع';

  @override
  String get unpaid => 'غير مدفوع';

  @override
  String get confirmReceiptTitle => 'تأكيد استلام الطلب';

  @override
  String confirmReceiptMessage(Object orderId) {
    return 'هل استلمت جميع كتب الطلب #$orderId بالفعل؟';
  }

  @override
  String get cancel => 'إلغاء';

  @override
  String get yesMarkReceived => 'نعم، تم الاستلام';

  @override
  String get orderMarkedReceivedSuccess =>
      'تم تحديث حالة الطلب إلى مستلمة بنجاح';

  @override
  String get failedUpdateOrderStatus => 'تعذر تحديث حالة الطلب';

  @override
  String get serverConnectionError => 'حدث خطأ في الاتصال بالسيرفر';

  @override
  String get orderDetails => 'تفاصيل الطلب';

  @override
  String get failedLoadOrderDetails => 'تعذر تحميل تفاصيل الطلب';

  @override
  String get paymentStatus => 'حالة الدفع';

  @override
  String get paymentInfo => 'معلومات الدفع';

  @override
  String get address => 'العنوان';

  @override
  String get notSpecified => 'غير محدد';

  @override
  String get orderDate => 'تاريخ الطلب';

  @override
  String get borrowedBooks => 'الكتب المستعارة';

  @override
  String get quantity => 'الكمية';

  @override
  String get returnDateLabel => 'الإرجاع';

  @override
  String overdueDays(Object days) {
    return 'متأخر $days يوم';
  }

  @override
  String remainingDays(Object days) {
    return 'متبقي $days يوم';
  }

  @override
  String get borrowingArchive => 'أرشيف الاستعارات';

  @override
  String get failedLoadArchive => 'تعذر تحميل الأرشيف';

  @override
  String get noArchiveBooksYet => 'لا توجد كتب مستعارة في الأرشيف بعد';

  @override
  String get borrowDate => 'تاريخ الاستعارة';

  @override
  String get selectReportPeriod => 'اختر الفترة الزمنية للتقرير';

  @override
  String get ordersCount => 'عدد الطلبيات';

  @override
  String get ordersChart => 'مخطط الطلبيات';

  @override
  String get borrowedBooksChart => 'مخطط الكتب المستعارة';

  @override
  String get noDataInPeriod => 'لا توجد بيانات خلال الفترة المحددة';

  @override
  String get detailsByPeriod => 'التفاصيل حسب الفترة';

  @override
  String get errorTapToRetry => 'حدث خطأ، اضغط لإعادة المحاولة';

  @override
  String get noBooksInCategory => 'لا توجد كتب ضمن هذا التصنيف';

  @override
  String get searchByTitleOrAuthor => 'ابحث باسم الكتاب أو المؤلف...';

  @override
  String get allCategories => 'كل التصنيفات';

  @override
  String get searchFailed => 'تعذر تنفيذ البحث، حاول مرة أخرى';

  @override
  String get noSearchResults => 'لا توجد نتائج مطابقة لبحثك';

  @override
  String get addedToFavorites => 'تمت الإضافة إلى المفضلة';

  @override
  String get removedFromFavorites => 'تمت الإزالة من المفضلة';

  @override
  String get failedUpdateFavorites => 'تعذر تحديث المفضلة';

  @override
  String get failedLoadBookDetails => 'تعذر تحميل تفاصيل الكتاب';

  @override
  String availableCopies(Object count) {
    return 'متوفر: $count نسخ';
  }

  @override
  String get aboutBook => 'نبذة عن الكتاب';

  @override
  String get noBookDescription => 'لا يوجد وصف متاح لهذا الكتاب.';

  @override
  String get showLess => 'عرض أقل';

  @override
  String get showMore => 'عرض المزيد';

  @override
  String get price => 'السعر';

  @override
  String addedBookToCart(Object title) {
    return 'تمت إضافة \"$title\" إلى السلة';
  }

  @override
  String get maxAvailableQuantityReached => 'وصلت للحد الأقصى للكمية المتوفرة';

  @override
  String get viewCart => 'عرض السلة';

  @override
  String get unavailable => 'غير متوفر';

  @override
  String get borrowCart => 'سلة الاستعارة';

  @override
  String get clearCart => 'تفريغ';

  @override
  String get cartEmpty => 'السلة فارغة حالياً';

  @override
  String get cartEmptySubtitle => 'أضف الكتب التي ترغب باستعارتها لتظهر هنا';

  @override
  String get total => 'الإجمالي';

  @override
  String get proceedToCheckout => 'متابعة إتمام الطلب';

  @override
  String gpsLocationCoords(Object lat, Object lng) {
    return 'موقع محدد عبر GPS ($lat, $lng)';
  }

  @override
  String get locationDetectedAddressFilled =>
      'تم تحديد موقعك وتعبئة العنوان تلقائياً';

  @override
  String get coordinatesCapturedManualEdit =>
      'تم التقاط الإحداثيات وإضافتها للحقل، يمكنك تعديل العنوان يدوياً';

  @override
  String get failedDetectLocation =>
      'تعذر تحديد الموقع، تأكد من تفعيل الـ GPS وحاول مرة أخرى';

  @override
  String get selectReturnDate => 'اختر تاريخ إرجاع الكتاب';

  @override
  String selectValidReturnDateForBook(Object title) {
    return 'يرجى تحديد تاريخ إرجاع بعد اليوم لكتاب: $title';
  }

  @override
  String get orderSubmittedSuccess => 'تم إرسال طلب الاستعارة بنجاح';

  @override
  String get errorSubmittingOrder => 'حدث خطأ أثناء إرسال الطلب';

  @override
  String get serverConnectionTryAgain => 'تعذر الاتصال بالسيرفر، حاول مرة أخرى';

  @override
  String get bookReturnDates => 'تواريخ إرجاع الكتب';

  @override
  String get pickDate => 'اختر تاريخاً';

  @override
  String get addressRequired => 'العنوان مطلوب لإتمام الطلب';

  @override
  String get addressHintExample => 'مثال: دمشق - المزة - شارع الفيلات';

  @override
  String locationCapturedCoords(Object lat, Object lng) {
    return 'تم التقاط موقعك: $lat, $lng';
  }

  @override
  String currentCoordinates(Object lat, Object lng) {
    return 'الإحداثيات الحالية: $lat, $lng';
  }

  @override
  String get detectingLocation => 'جاري تحديد موقعك...';

  @override
  String get updateCurrentLocation => 'تحديث موقعي الحالي (GPS)';

  @override
  String get paymentNotesOptional => 'ملاحظات الدفع (اختياري)';

  @override
  String get transactionOrAccountOptional => 'رقم العملية أو الحساب (اختياري)';

  @override
  String get ownerRole => 'صاحب المكتبة';

  @override
  String get ownerDashboardTitle => 'لوحة التحكم';

  @override
  String get ownerTabBooks => 'الكتب';

  @override
  String get ownerTabOrders => 'الطلبات';

  @override
  String get ownerTabProfile => 'حسابي';

  @override
  String get ownerTotalOrders => 'إجمالي الطلبات';

  @override
  String get ownerNewOrders => 'طلبات جديدة';

  @override
  String get ownerUnpaidOrders => 'غير مدفوعة';

  @override
  String get ownerLowStockBooks => 'كتب قليلة';

  @override
  String get ownerLatestOrders => 'أحدث الطلبات';

  @override
  String get ownerNoOrders => 'لا توجد طلبات حالياً';

  @override
  String get ownerProfilePlaceholder => 'صفحة الحساب (تُربط مع شاشة البروفايل)';

  @override
  String get ownerBooksManagement => 'إدارة الكتب';

  @override
  String get ownerDeleteBookTitle => 'حذف الكتاب';

  @override
  String ownerDeleteBookConfirm(Object title) {
    return 'هل أنت متأكد من حذف \"$title\"؟';
  }

  @override
  String get ownerDelete => 'حذف';

  @override
  String get ownerBookDeleted => 'تم حذف الكتاب بنجاح';

  @override
  String get ownerBookDeleteFailed => 'تعذّر حذف الكتاب';

  @override
  String get ownerNoMatchingBooks => 'لا توجد كتب مطابقة';

  @override
  String get ownerStockOut => 'نفد';

  @override
  String ownerStockLow(Object count) {
    return 'قليل ($count)';
  }

  @override
  String ownerStockAvailable(Object count) {
    return 'متوفر ($count)';
  }

  @override
  String get ownerEdit => 'تعديل';

  @override
  String get ownerAddBookTitle => 'إضافة كتاب جديد';

  @override
  String get ownerEditBookTitle => 'تعديل كتاب';

  @override
  String get ownerBookTitleLabel => 'عنوان الكتاب';

  @override
  String get ownerBookTitleRequired => 'العنوان مطلوب';

  @override
  String get ownerAuthorLabel => 'المؤلف';

  @override
  String get ownerAuthorRequired => 'اسم المؤلف مطلوب';

  @override
  String get ownerCategoryLabel => 'التصنيف';

  @override
  String get ownerCategoryRequired => 'اختر تصنيفاً';

  @override
  String get ownerValidIntRequired => 'أدخل رقماً صحيحاً';

  @override
  String get ownerValidPriceRequired => 'أدخل سعراً صحيحاً';

  @override
  String get ownerDescriptionLabel => 'الوصف';

  @override
  String get ownerDescriptionRequired => 'الوصف مطلوب';

  @override
  String get ownerSaveChanges => 'حفظ التعديلات';

  @override
  String get ownerAddBookBtn => 'إضافة الكتاب';

  @override
  String get ownerBookAdded => 'تمت إضافة الكتاب بنجاح';

  @override
  String get ownerBookUpdated => 'تم تعديل الكتاب بنجاح';

  @override
  String get ownerBookAddFailed => 'تعذّرت إضافة الكتاب';

  @override
  String get ownerBookUpdateFailed => 'تعذّر تعديل الكتاب';

  @override
  String get ownerOrdersTitle => 'طلبات المالك';

  @override
  String get ownerRequestedBooks => 'الكتب المطلوبة';

  @override
  String get ownerMarkShippedBtn => 'تغيير الحالة إلى: تم الإرسال';

  @override
  String get ownerShippedSuccess => 'تم تحديث الحالة إلى: تم الإرسال';

  @override
  String get ownerMarkPaidBtn => 'تغيير الدفع إلى: مدفوع';

  @override
  String get ownerMarkUnpaidBtn => 'تغيير الدفع إلى: غير مدفوع';

  @override
  String get ownerPaidSuccess => 'تم تحديث الدفع إلى: مدفوع';

  @override
  String get ownerUnpaidSuccess => 'تم تحديث الدفع إلى: غير مدفوع';

  @override
  String get ownerPaymentUpdateFailed => 'تعذّر تحديث حالة الدفع';
}
