import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'مكتبتي'**
  String get appTitle;

  /// No description provided for @home.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get home;

  /// No description provided for @categories.
  ///
  /// In ar, this message translates to:
  /// **'التصنيفات'**
  String get categories;

  /// No description provided for @myOrders.
  ///
  /// In ar, this message translates to:
  /// **'طلباتي'**
  String get myOrders;

  /// No description provided for @archive.
  ///
  /// In ar, this message translates to:
  /// **'الأرشيف'**
  String get archive;

  /// No description provided for @reports.
  ///
  /// In ar, this message translates to:
  /// **'التقارير'**
  String get reports;

  /// No description provided for @cart.
  ///
  /// In ar, this message translates to:
  /// **'السلة'**
  String get cart;

  /// No description provided for @welcomeBack.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً بك'**
  String get welcomeBack;

  /// No description provided for @whatWillYouReadToday.
  ///
  /// In ar, this message translates to:
  /// **'ماذا تقرأ اليوم؟'**
  String get whatWillYouReadToday;

  /// No description provided for @searchBooksHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم الكتاب أو المؤلف أو التصنيف'**
  String get searchBooksHint;

  /// No description provided for @failedLoadCategories.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل التصنيفات'**
  String get failedLoadCategories;

  /// No description provided for @failedLoadBooks.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل الكتب، تأكد من الاتصال بالسيرفر'**
  String get failedLoadBooks;

  /// No description provided for @all.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get all;

  /// No description provided for @preparing.
  ///
  /// In ar, this message translates to:
  /// **'قيد التحضير'**
  String get preparing;

  /// No description provided for @shipped.
  ///
  /// In ar, this message translates to:
  /// **'تم الإرسال'**
  String get shipped;

  /// No description provided for @received.
  ///
  /// In ar, this message translates to:
  /// **'مستلمة'**
  String get received;

  /// No description provided for @failedLoadOrders.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل الطلبات'**
  String get failedLoadOrders;

  /// No description provided for @borrowingReport.
  ///
  /// In ar, this message translates to:
  /// **'تقرير الاستعارات'**
  String get borrowingReport;

  /// No description provided for @timePeriod.
  ///
  /// In ar, this message translates to:
  /// **'الفترة الزمنية'**
  String get timePeriod;

  /// No description provided for @from.
  ///
  /// In ar, this message translates to:
  /// **'من'**
  String get from;

  /// No description provided for @to.
  ///
  /// In ar, this message translates to:
  /// **'إلى'**
  String get to;

  /// No description provided for @change.
  ///
  /// In ar, this message translates to:
  /// **'تغيير'**
  String get change;

  /// No description provided for @groupBy.
  ///
  /// In ar, this message translates to:
  /// **'التجميع حسب:'**
  String get groupBy;

  /// No description provided for @monthly.
  ///
  /// In ar, this message translates to:
  /// **'شهري'**
  String get monthly;

  /// No description provided for @daily.
  ///
  /// In ar, this message translates to:
  /// **'يومي'**
  String get daily;

  /// No description provided for @failedLoadReport.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل بيانات التقرير'**
  String get failedLoadReport;

  /// No description provided for @retry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry;

  /// No description provided for @addToCart.
  ///
  /// In ar, this message translates to:
  /// **'أضف إلى السلة'**
  String get addToCart;

  /// No description provided for @outOfStock.
  ///
  /// In ar, this message translates to:
  /// **'غير متوفر حالياً'**
  String get outOfStock;

  /// No description provided for @checkout.
  ///
  /// In ar, this message translates to:
  /// **'إتمام الطلب'**
  String get checkout;

  /// No description provided for @confirmOrder.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد طلب الاستعارة'**
  String get confirmOrder;

  /// No description provided for @deliveryAddress.
  ///
  /// In ar, this message translates to:
  /// **'عنوان التوصيل والموقع'**
  String get deliveryAddress;

  /// No description provided for @detectLocation.
  ///
  /// In ar, this message translates to:
  /// **'تحديد موقعي الحالي (GPS)'**
  String get detectLocation;

  /// No description provided for @paymentMethod.
  ///
  /// In ar, this message translates to:
  /// **'طريقة الدفع'**
  String get paymentMethod;

  /// No description provided for @cashOnDelivery.
  ///
  /// In ar, this message translates to:
  /// **'دفع نقدي عند الاستلام'**
  String get cashOnDelivery;

  /// No description provided for @bankTransfer.
  ///
  /// In ar, this message translates to:
  /// **'حوالة / دفع إلكتروني'**
  String get bankTransfer;

  /// No description provided for @totalPrice.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ الإجمالي'**
  String get totalPrice;

  /// No description provided for @markAsReceived.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الاستلام'**
  String get markAsReceived;

  /// No description provided for @noBooksAvailable.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد كتب متوفرة حالياً'**
  String get noBooksAvailable;

  /// No description provided for @newArrivals.
  ///
  /// In ar, this message translates to:
  /// **'وصل حديثاً'**
  String get newArrivals;

  /// No description provided for @viewAll.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get viewAll;

  /// No description provided for @mostBorrowed.
  ///
  /// In ar, this message translates to:
  /// **'الأكثر استعارة'**
  String get mostBorrowed;

  /// No description provided for @noOrdersInStatus.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات ضمن هذه الحالة'**
  String get noOrdersInStatus;

  /// No description provided for @previous.
  ///
  /// In ar, this message translates to:
  /// **'السابق'**
  String get previous;

  /// No description provided for @next.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get next;

  /// No description provided for @oneBook.
  ///
  /// In ar, this message translates to:
  /// **'كتاب واحد'**
  String get oneBook;

  /// No description provided for @booksWord.
  ///
  /// In ar, this message translates to:
  /// **'كتب'**
  String get booksWord;

  /// No description provided for @orderLabel.
  ///
  /// In ar, this message translates to:
  /// **'طلب'**
  String get orderLabel;

  /// No description provided for @currencySyp.
  ///
  /// In ar, this message translates to:
  /// **'ل.س'**
  String get currencySyp;

  /// No description provided for @viewDetails.
  ///
  /// In ar, this message translates to:
  /// **'عرض التفاصيل'**
  String get viewDetails;

  /// No description provided for @paid.
  ///
  /// In ar, this message translates to:
  /// **'مدفوع'**
  String get paid;

  /// No description provided for @unpaid.
  ///
  /// In ar, this message translates to:
  /// **'غير مدفوع'**
  String get unpaid;

  /// No description provided for @confirmReceiptTitle.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد استلام الطلب'**
  String get confirmReceiptTitle;

  /// No description provided for @confirmReceiptMessage.
  ///
  /// In ar, this message translates to:
  /// **'هل استلمت جميع كتب الطلب #{orderId} بالفعل؟'**
  String confirmReceiptMessage(Object orderId);

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// No description provided for @yesMarkReceived.
  ///
  /// In ar, this message translates to:
  /// **'نعم، تم الاستلام'**
  String get yesMarkReceived;

  /// No description provided for @orderMarkedReceivedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث حالة الطلب إلى مستلمة بنجاح'**
  String get orderMarkedReceivedSuccess;

  /// No description provided for @failedUpdateOrderStatus.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحديث حالة الطلب'**
  String get failedUpdateOrderStatus;

  /// No description provided for @serverConnectionError.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ في الاتصال بالسيرفر'**
  String get serverConnectionError;

  /// No description provided for @orderDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الطلب'**
  String get orderDetails;

  /// No description provided for @failedLoadOrderDetails.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل تفاصيل الطلب'**
  String get failedLoadOrderDetails;

  /// No description provided for @paymentStatus.
  ///
  /// In ar, this message translates to:
  /// **'حالة الدفع'**
  String get paymentStatus;

  /// No description provided for @paymentInfo.
  ///
  /// In ar, this message translates to:
  /// **'معلومات الدفع'**
  String get paymentInfo;

  /// No description provided for @address.
  ///
  /// In ar, this message translates to:
  /// **'العنوان'**
  String get address;

  /// No description provided for @notSpecified.
  ///
  /// In ar, this message translates to:
  /// **'غير محدد'**
  String get notSpecified;

  /// No description provided for @orderDate.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ الطلب'**
  String get orderDate;

  /// No description provided for @borrowedBooks.
  ///
  /// In ar, this message translates to:
  /// **'الكتب المستعارة'**
  String get borrowedBooks;

  /// No description provided for @quantity.
  ///
  /// In ar, this message translates to:
  /// **'الكمية'**
  String get quantity;

  /// No description provided for @returnDateLabel.
  ///
  /// In ar, this message translates to:
  /// **'الإرجاع'**
  String get returnDateLabel;

  /// No description provided for @overdueDays.
  ///
  /// In ar, this message translates to:
  /// **'متأخر {days} يوم'**
  String overdueDays(Object days);

  /// No description provided for @remainingDays.
  ///
  /// In ar, this message translates to:
  /// **'متبقي {days} يوم'**
  String remainingDays(Object days);

  /// No description provided for @borrowingArchive.
  ///
  /// In ar, this message translates to:
  /// **'أرشيف الاستعارات'**
  String get borrowingArchive;

  /// No description provided for @failedLoadArchive.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل الأرشيف'**
  String get failedLoadArchive;

  /// No description provided for @noArchiveBooksYet.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد كتب مستعارة في الأرشيف بعد'**
  String get noArchiveBooksYet;

  /// No description provided for @borrowDate.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ الاستعارة'**
  String get borrowDate;

  /// No description provided for @selectReportPeriod.
  ///
  /// In ar, this message translates to:
  /// **'اختر الفترة الزمنية للتقرير'**
  String get selectReportPeriod;

  /// No description provided for @ordersCount.
  ///
  /// In ar, this message translates to:
  /// **'عدد الطلبيات'**
  String get ordersCount;

  /// No description provided for @ordersChart.
  ///
  /// In ar, this message translates to:
  /// **'مخطط الطلبيات'**
  String get ordersChart;

  /// No description provided for @borrowedBooksChart.
  ///
  /// In ar, this message translates to:
  /// **'مخطط الكتب المستعارة'**
  String get borrowedBooksChart;

  /// No description provided for @noDataInPeriod.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد بيانات خلال الفترة المحددة'**
  String get noDataInPeriod;

  /// No description provided for @detailsByPeriod.
  ///
  /// In ar, this message translates to:
  /// **'التفاصيل حسب الفترة'**
  String get detailsByPeriod;

  /// No description provided for @errorTapToRetry.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ، اضغط لإعادة المحاولة'**
  String get errorTapToRetry;

  /// No description provided for @noBooksInCategory.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد كتب ضمن هذا التصنيف'**
  String get noBooksInCategory;

  /// No description provided for @searchByTitleOrAuthor.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم الكتاب أو المؤلف...'**
  String get searchByTitleOrAuthor;

  /// No description provided for @allCategories.
  ///
  /// In ar, this message translates to:
  /// **'كل التصنيفات'**
  String get allCategories;

  /// No description provided for @searchFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تنفيذ البحث، حاول مرة أخرى'**
  String get searchFailed;

  /// No description provided for @noSearchResults.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج مطابقة لبحثك'**
  String get noSearchResults;

  /// No description provided for @addedToFavorites.
  ///
  /// In ar, this message translates to:
  /// **'تمت الإضافة إلى المفضلة'**
  String get addedToFavorites;

  /// No description provided for @removedFromFavorites.
  ///
  /// In ar, this message translates to:
  /// **'تمت الإزالة من المفضلة'**
  String get removedFromFavorites;

  /// No description provided for @failedUpdateFavorites.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحديث المفضلة'**
  String get failedUpdateFavorites;

  /// No description provided for @failedLoadBookDetails.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل تفاصيل الكتاب'**
  String get failedLoadBookDetails;

  /// No description provided for @availableCopies.
  ///
  /// In ar, this message translates to:
  /// **'متوفر: {count} نسخ'**
  String availableCopies(Object count);

  /// No description provided for @aboutBook.
  ///
  /// In ar, this message translates to:
  /// **'نبذة عن الكتاب'**
  String get aboutBook;

  /// No description provided for @noBookDescription.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد وصف متاح لهذا الكتاب.'**
  String get noBookDescription;

  /// No description provided for @showLess.
  ///
  /// In ar, this message translates to:
  /// **'عرض أقل'**
  String get showLess;

  /// No description provided for @showMore.
  ///
  /// In ar, this message translates to:
  /// **'عرض المزيد'**
  String get showMore;

  /// No description provided for @price.
  ///
  /// In ar, this message translates to:
  /// **'السعر'**
  String get price;

  /// No description provided for @addedBookToCart.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة \"{title}\" إلى السلة'**
  String addedBookToCart(Object title);

  /// No description provided for @maxAvailableQuantityReached.
  ///
  /// In ar, this message translates to:
  /// **'وصلت للحد الأقصى للكمية المتوفرة'**
  String get maxAvailableQuantityReached;

  /// No description provided for @viewCart.
  ///
  /// In ar, this message translates to:
  /// **'عرض السلة'**
  String get viewCart;

  /// No description provided for @unavailable.
  ///
  /// In ar, this message translates to:
  /// **'غير متوفر'**
  String get unavailable;

  /// No description provided for @borrowCart.
  ///
  /// In ar, this message translates to:
  /// **'سلة الاستعارة'**
  String get borrowCart;

  /// No description provided for @clearCart.
  ///
  /// In ar, this message translates to:
  /// **'تفريغ'**
  String get clearCart;

  /// No description provided for @cartEmpty.
  ///
  /// In ar, this message translates to:
  /// **'السلة فارغة حالياً'**
  String get cartEmpty;

  /// No description provided for @cartEmptySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أضف الكتب التي ترغب باستعارتها لتظهر هنا'**
  String get cartEmptySubtitle;

  /// No description provided for @total.
  ///
  /// In ar, this message translates to:
  /// **'الإجمالي'**
  String get total;

  /// No description provided for @proceedToCheckout.
  ///
  /// In ar, this message translates to:
  /// **'متابعة إتمام الطلب'**
  String get proceedToCheckout;

  /// No description provided for @gpsLocationCoords.
  ///
  /// In ar, this message translates to:
  /// **'موقع محدد عبر GPS ({lat}, {lng})'**
  String gpsLocationCoords(Object lat, Object lng);

  /// No description provided for @locationDetectedAddressFilled.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديد موقعك وتعبئة العنوان تلقائياً'**
  String get locationDetectedAddressFilled;

  /// No description provided for @coordinatesCapturedManualEdit.
  ///
  /// In ar, this message translates to:
  /// **'تم التقاط الإحداثيات وإضافتها للحقل، يمكنك تعديل العنوان يدوياً'**
  String get coordinatesCapturedManualEdit;

  /// No description provided for @failedDetectLocation.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحديد الموقع، تأكد من تفعيل الـ GPS وحاول مرة أخرى'**
  String get failedDetectLocation;

  /// No description provided for @selectReturnDate.
  ///
  /// In ar, this message translates to:
  /// **'اختر تاريخ إرجاع الكتاب'**
  String get selectReturnDate;

  /// No description provided for @selectValidReturnDateForBook.
  ///
  /// In ar, this message translates to:
  /// **'يرجى تحديد تاريخ إرجاع بعد اليوم لكتاب: {title}'**
  String selectValidReturnDateForBook(Object title);

  /// No description provided for @orderSubmittedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال طلب الاستعارة بنجاح'**
  String get orderSubmittedSuccess;

  /// No description provided for @errorSubmittingOrder.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ أثناء إرسال الطلب'**
  String get errorSubmittingOrder;

  /// No description provided for @serverConnectionTryAgain.
  ///
  /// In ar, this message translates to:
  /// **'تعذر الاتصال بالسيرفر، حاول مرة أخرى'**
  String get serverConnectionTryAgain;

  /// No description provided for @bookReturnDates.
  ///
  /// In ar, this message translates to:
  /// **'تواريخ إرجاع الكتب'**
  String get bookReturnDates;

  /// No description provided for @pickDate.
  ///
  /// In ar, this message translates to:
  /// **'اختر تاريخاً'**
  String get pickDate;

  /// No description provided for @addressRequired.
  ///
  /// In ar, this message translates to:
  /// **'العنوان مطلوب لإتمام الطلب'**
  String get addressRequired;

  /// No description provided for @addressHintExample.
  ///
  /// In ar, this message translates to:
  /// **'مثال: دمشق - المزة - شارع الفيلات'**
  String get addressHintExample;

  /// No description provided for @locationCapturedCoords.
  ///
  /// In ar, this message translates to:
  /// **'تم التقاط موقعك: {lat}, {lng}'**
  String locationCapturedCoords(Object lat, Object lng);

  /// No description provided for @currentCoordinates.
  ///
  /// In ar, this message translates to:
  /// **'الإحداثيات الحالية: {lat}, {lng}'**
  String currentCoordinates(Object lat, Object lng);

  /// No description provided for @detectingLocation.
  ///
  /// In ar, this message translates to:
  /// **'جاري تحديد موقعك...'**
  String get detectingLocation;

  /// No description provided for @updateCurrentLocation.
  ///
  /// In ar, this message translates to:
  /// **'تحديث موقعي الحالي (GPS)'**
  String get updateCurrentLocation;

  /// No description provided for @paymentNotesOptional.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات الدفع (اختياري)'**
  String get paymentNotesOptional;

  /// No description provided for @transactionOrAccountOptional.
  ///
  /// In ar, this message translates to:
  /// **'رقم العملية أو الحساب (اختياري)'**
  String get transactionOrAccountOptional;

  /// No description provided for @ownerRole.
  ///
  /// In ar, this message translates to:
  /// **'صاحب المكتبة'**
  String get ownerRole;

  /// No description provided for @ownerDashboardTitle.
  ///
  /// In ar, this message translates to:
  /// **'لوحة التحكم'**
  String get ownerDashboardTitle;

  /// No description provided for @ownerTabBooks.
  ///
  /// In ar, this message translates to:
  /// **'الكتب'**
  String get ownerTabBooks;

  /// No description provided for @ownerTabOrders.
  ///
  /// In ar, this message translates to:
  /// **'الطلبات'**
  String get ownerTabOrders;

  /// No description provided for @ownerTabProfile.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get ownerTabProfile;

  /// No description provided for @ownerTotalOrders.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي الطلبات'**
  String get ownerTotalOrders;

  /// No description provided for @ownerNewOrders.
  ///
  /// In ar, this message translates to:
  /// **'طلبات جديدة'**
  String get ownerNewOrders;

  /// No description provided for @ownerUnpaidOrders.
  ///
  /// In ar, this message translates to:
  /// **'غير مدفوعة'**
  String get ownerUnpaidOrders;

  /// No description provided for @ownerLowStockBooks.
  ///
  /// In ar, this message translates to:
  /// **'كتب قليلة'**
  String get ownerLowStockBooks;

  /// No description provided for @ownerLatestOrders.
  ///
  /// In ar, this message translates to:
  /// **'أحدث الطلبات'**
  String get ownerLatestOrders;

  /// No description provided for @ownerNoOrders.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات حالياً'**
  String get ownerNoOrders;

  /// No description provided for @ownerProfilePlaceholder.
  ///
  /// In ar, this message translates to:
  /// **'صفحة الحساب (تُربط مع شاشة البروفايل)'**
  String get ownerProfilePlaceholder;

  /// No description provided for @ownerBooksManagement.
  ///
  /// In ar, this message translates to:
  /// **'إدارة الكتب'**
  String get ownerBooksManagement;

  /// No description provided for @ownerDeleteBookTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف الكتاب'**
  String get ownerDeleteBookTitle;

  /// No description provided for @ownerDeleteBookConfirm.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت متأكد من حذف \"{title}\"؟'**
  String ownerDeleteBookConfirm(Object title);

  /// No description provided for @ownerDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get ownerDelete;

  /// No description provided for @ownerBookDeleted.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف الكتاب بنجاح'**
  String get ownerBookDeleted;

  /// No description provided for @ownerBookDeleteFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر حذف الكتاب'**
  String get ownerBookDeleteFailed;

  /// No description provided for @ownerNoMatchingBooks.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد كتب مطابقة'**
  String get ownerNoMatchingBooks;

  /// No description provided for @ownerStockOut.
  ///
  /// In ar, this message translates to:
  /// **'نفد'**
  String get ownerStockOut;

  /// No description provided for @ownerStockLow.
  ///
  /// In ar, this message translates to:
  /// **'قليل ({count})'**
  String ownerStockLow(Object count);

  /// No description provided for @ownerStockAvailable.
  ///
  /// In ar, this message translates to:
  /// **'متوفر ({count})'**
  String ownerStockAvailable(Object count);

  /// No description provided for @ownerEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get ownerEdit;

  /// No description provided for @ownerAddBookTitle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة كتاب جديد'**
  String get ownerAddBookTitle;

  /// No description provided for @ownerEditBookTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل كتاب'**
  String get ownerEditBookTitle;

  /// No description provided for @ownerBookTitleLabel.
  ///
  /// In ar, this message translates to:
  /// **'عنوان الكتاب'**
  String get ownerBookTitleLabel;

  /// No description provided for @ownerBookTitleRequired.
  ///
  /// In ar, this message translates to:
  /// **'العنوان مطلوب'**
  String get ownerBookTitleRequired;

  /// No description provided for @ownerAuthorLabel.
  ///
  /// In ar, this message translates to:
  /// **'المؤلف'**
  String get ownerAuthorLabel;

  /// No description provided for @ownerAuthorRequired.
  ///
  /// In ar, this message translates to:
  /// **'اسم المؤلف مطلوب'**
  String get ownerAuthorRequired;

  /// No description provided for @ownerCategoryLabel.
  ///
  /// In ar, this message translates to:
  /// **'التصنيف'**
  String get ownerCategoryLabel;

  /// No description provided for @ownerCategoryRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختر تصنيفاً'**
  String get ownerCategoryRequired;

  /// No description provided for @ownerValidIntRequired.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقماً صحيحاً'**
  String get ownerValidIntRequired;

  /// No description provided for @ownerValidPriceRequired.
  ///
  /// In ar, this message translates to:
  /// **'أدخل سعراً صحيحاً'**
  String get ownerValidPriceRequired;

  /// No description provided for @ownerDescriptionLabel.
  ///
  /// In ar, this message translates to:
  /// **'الوصف'**
  String get ownerDescriptionLabel;

  /// No description provided for @ownerDescriptionRequired.
  ///
  /// In ar, this message translates to:
  /// **'الوصف مطلوب'**
  String get ownerDescriptionRequired;

  /// No description provided for @ownerSaveChanges.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التعديلات'**
  String get ownerSaveChanges;

  /// No description provided for @ownerAddBookBtn.
  ///
  /// In ar, this message translates to:
  /// **'إضافة الكتاب'**
  String get ownerAddBookBtn;

  /// No description provided for @ownerBookAdded.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة الكتاب بنجاح'**
  String get ownerBookAdded;

  /// No description provided for @ownerBookUpdated.
  ///
  /// In ar, this message translates to:
  /// **'تم تعديل الكتاب بنجاح'**
  String get ownerBookUpdated;

  /// No description provided for @ownerBookAddFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّرت إضافة الكتاب'**
  String get ownerBookAddFailed;

  /// No description provided for @ownerBookUpdateFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تعديل الكتاب'**
  String get ownerBookUpdateFailed;

  /// No description provided for @ownerOrdersTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلبات المالك'**
  String get ownerOrdersTitle;

  /// No description provided for @ownerRequestedBooks.
  ///
  /// In ar, this message translates to:
  /// **'الكتب المطلوبة'**
  String get ownerRequestedBooks;

  /// No description provided for @ownerMarkShippedBtn.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الحالة إلى: تم الإرسال'**
  String get ownerMarkShippedBtn;

  /// No description provided for @ownerShippedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث الحالة إلى: تم الإرسال'**
  String get ownerShippedSuccess;

  /// No description provided for @ownerMarkPaidBtn.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الدفع إلى: مدفوع'**
  String get ownerMarkPaidBtn;

  /// No description provided for @ownerMarkUnpaidBtn.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الدفع إلى: غير مدفوع'**
  String get ownerMarkUnpaidBtn;

  /// No description provided for @ownerPaidSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث الدفع إلى: مدفوع'**
  String get ownerPaidSuccess;

  /// No description provided for @ownerUnpaidSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث الدفع إلى: غير مدفوع'**
  String get ownerUnpaidSuccess;

  /// No description provided for @ownerPaymentUpdateFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحديث حالة الدفع'**
  String get ownerPaymentUpdateFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
