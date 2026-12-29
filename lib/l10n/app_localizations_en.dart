// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'My Library';

  @override
  String get home => 'Home';

  @override
  String get categories => 'Categories';

  @override
  String get myOrders => 'My Orders';

  @override
  String get archive => 'Archive';

  @override
  String get reports => 'Reports';

  @override
  String get cart => 'Cart';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get whatWillYouReadToday => 'What will you read today?';

  @override
  String get searchBooksHint => 'Search by book, author, or category';

  @override
  String get failedLoadCategories => 'Failed to load categories';

  @override
  String get failedLoadBooks => 'Failed to load books, check server connection';

  @override
  String get all => 'All';

  @override
  String get preparing => 'Preparing';

  @override
  String get shipped => 'Shipped';

  @override
  String get received => 'Received';

  @override
  String get failedLoadOrders => 'Failed to load orders';

  @override
  String get borrowingReport => 'Borrowing Report';

  @override
  String get timePeriod => 'Time Period';

  @override
  String get from => 'From';

  @override
  String get to => 'To';

  @override
  String get change => 'Change';

  @override
  String get groupBy => 'Group by:';

  @override
  String get monthly => 'Monthly';

  @override
  String get daily => 'Daily';

  @override
  String get failedLoadReport => 'Failed to load report data';

  @override
  String get retry => 'Retry';

  @override
  String get addToCart => 'Add to Cart';

  @override
  String get outOfStock => 'Out of Stock';

  @override
  String get checkout => 'Checkout';

  @override
  String get confirmOrder => 'Confirm Borrow Order';

  @override
  String get deliveryAddress => 'Delivery Address & Location';

  @override
  String get detectLocation => 'Detect My Location (GPS)';

  @override
  String get paymentMethod => 'Payment Method';

  @override
  String get cashOnDelivery => 'Cash on Delivery';

  @override
  String get bankTransfer => 'Transfer / Electronic Payment';

  @override
  String get totalPrice => 'Total Amount';

  @override
  String get markAsReceived => 'Mark as Received';

  @override
  String get noBooksAvailable => 'No books available right now';

  @override
  String get newArrivals => 'New Arrivals';

  @override
  String get viewAll => 'View All';

  @override
  String get mostBorrowed => 'Most Borrowed';

  @override
  String get noOrdersInStatus => 'No orders in this status';

  @override
  String get previous => 'Previous';

  @override
  String get next => 'Next';

  @override
  String get oneBook => '1 book';

  @override
  String get booksWord => 'books';

  @override
  String get orderLabel => 'Order';

  @override
  String get currencySyp => 'SYP';

  @override
  String get viewDetails => 'View Details';

  @override
  String get paid => 'Paid';

  @override
  String get unpaid => 'Unpaid';

  @override
  String get confirmReceiptTitle => 'Confirm Order Receipt';

  @override
  String confirmReceiptMessage(Object orderId) {
    return 'Have you received all books in order #$orderId?';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get yesMarkReceived => 'Yes, Received';

  @override
  String get orderMarkedReceivedSuccess =>
      'Order status updated to received successfully';

  @override
  String get failedUpdateOrderStatus => 'Failed to update order status';

  @override
  String get serverConnectionError => 'Server connection error';

  @override
  String get orderDetails => 'Order Details';

  @override
  String get failedLoadOrderDetails => 'Failed to load order details';

  @override
  String get paymentStatus => 'Payment Status';

  @override
  String get paymentInfo => 'Payment Info';

  @override
  String get address => 'Address';

  @override
  String get notSpecified => 'Not specified';

  @override
  String get orderDate => 'Order Date';

  @override
  String get borrowedBooks => 'Borrowed Books';

  @override
  String get quantity => 'Quantity';

  @override
  String get returnDateLabel => 'Return';

  @override
  String overdueDays(Object days) {
    return 'Overdue by $days days';
  }

  @override
  String remainingDays(Object days) {
    return '$days days left';
  }

  @override
  String get borrowingArchive => 'Borrowing Archive';

  @override
  String get failedLoadArchive => 'Failed to load archive';

  @override
  String get noArchiveBooksYet => 'No borrowed books in the archive yet';

  @override
  String get borrowDate => 'Borrow Date';

  @override
  String get selectReportPeriod => 'Select report time period';

  @override
  String get ordersCount => 'Orders Count';

  @override
  String get ordersChart => 'Orders Chart';

  @override
  String get borrowedBooksChart => 'Borrowed Books Chart';

  @override
  String get noDataInPeriod => 'No data for the selected period';

  @override
  String get detailsByPeriod => 'Details by Period';

  @override
  String get errorTapToRetry => 'An error occurred, tap to retry';

  @override
  String get noBooksInCategory => 'No books found in this category';

  @override
  String get searchByTitleOrAuthor => 'Search by book title or author...';

  @override
  String get allCategories => 'All Categories';

  @override
  String get searchFailed => 'Search failed, please try again';

  @override
  String get noSearchResults => 'No results matching your search';

  @override
  String get addedToFavorites => 'Added to favorites';

  @override
  String get removedFromFavorites => 'Removed from favorites';

  @override
  String get failedUpdateFavorites => 'Failed to update favorites';

  @override
  String get failedLoadBookDetails => 'Failed to load book details';

  @override
  String availableCopies(Object count) {
    return 'Available: $count copies';
  }

  @override
  String get aboutBook => 'About the Book';

  @override
  String get noBookDescription => 'No description available for this book.';

  @override
  String get showLess => 'Show less';

  @override
  String get showMore => 'Show more';

  @override
  String get price => 'Price';

  @override
  String addedBookToCart(Object title) {
    return 'Added \"$title\" to cart';
  }

  @override
  String get maxAvailableQuantityReached =>
      'Maximum available quantity reached';

  @override
  String get viewCart => 'View Cart';

  @override
  String get unavailable => 'Unavailable';

  @override
  String get borrowCart => 'Borrowing Cart';

  @override
  String get clearCart => 'Clear';

  @override
  String get cartEmpty => 'Your cart is currently empty';

  @override
  String get cartEmptySubtitle =>
      'Add the books you want to borrow to see them here';

  @override
  String get total => 'Total';

  @override
  String get proceedToCheckout => 'Proceed to Checkout';

  @override
  String gpsLocationCoords(Object lat, Object lng) {
    return 'GPS Location ($lat, $lng)';
  }

  @override
  String get locationDetectedAddressFilled =>
      'Location detected and address filled automatically';

  @override
  String get coordinatesCapturedManualEdit =>
      'Coordinates captured and added, you can edit the address manually';

  @override
  String get failedDetectLocation =>
      'Failed to detect location, make sure GPS is enabled and try again';

  @override
  String get selectReturnDate => 'Select book return date';

  @override
  String selectValidReturnDateForBook(Object title) {
    return 'Please select a return date after today for: $title';
  }

  @override
  String get orderSubmittedSuccess => 'Borrow order submitted successfully';

  @override
  String get errorSubmittingOrder =>
      'An error occurred while submitting the order';

  @override
  String get serverConnectionTryAgain =>
      'Unable to connect to the server, please try again';

  @override
  String get bookReturnDates => 'Book Return Dates';

  @override
  String get pickDate => 'Pick a date';

  @override
  String get addressRequired => 'Address is required to complete the order';

  @override
  String get addressHintExample => 'e.g., Damascus - Mazzeh - Villat St.';

  @override
  String locationCapturedCoords(Object lat, Object lng) {
    return 'Location captured: $lat, $lng';
  }

  @override
  String currentCoordinates(Object lat, Object lng) {
    return 'Current coordinates: $lat, $lng';
  }

  @override
  String get detectingLocation => 'Detecting your location...';

  @override
  String get updateCurrentLocation => 'Update My Location (GPS)';

  @override
  String get paymentNotesOptional => 'Payment notes (optional)';

  @override
  String get transactionOrAccountOptional =>
      'Transaction or account number (optional)';

  @override
  String get ownerRole => 'Library Owner';

  @override
  String get ownerDashboardTitle => 'Dashboard';

  @override
  String get ownerTabBooks => 'Books';

  @override
  String get ownerTabOrders => 'Orders';

  @override
  String get ownerTabProfile => 'Profile';

  @override
  String get ownerTotalOrders => 'Total Orders';

  @override
  String get ownerNewOrders => 'New Orders';

  @override
  String get ownerUnpaidOrders => 'Unpaid';

  @override
  String get ownerLowStockBooks => 'Low Stock';

  @override
  String get ownerLatestOrders => 'Latest Orders';

  @override
  String get ownerNoOrders => 'No orders yet';

  @override
  String get ownerProfilePlaceholder => 'Profile screen (to be connected)';

  @override
  String get ownerBooksManagement => 'Books Management';

  @override
  String get ownerDeleteBookTitle => 'Delete Book';

  @override
  String ownerDeleteBookConfirm(Object title) {
    return 'Are you sure you want to delete \"$title\"?';
  }

  @override
  String get ownerDelete => 'Delete';

  @override
  String get ownerBookDeleted => 'Book deleted successfully';

  @override
  String get ownerBookDeleteFailed => 'Failed to delete book';

  @override
  String get ownerNoMatchingBooks => 'No matching books';

  @override
  String get ownerStockOut => 'Out';

  @override
  String ownerStockLow(Object count) {
    return 'Low ($count)';
  }

  @override
  String ownerStockAvailable(Object count) {
    return 'In stock ($count)';
  }

  @override
  String get ownerEdit => 'Edit';

  @override
  String get ownerAddBookTitle => 'Add New Book';

  @override
  String get ownerEditBookTitle => 'Edit Book';

  @override
  String get ownerBookTitleLabel => 'Book Title';

  @override
  String get ownerBookTitleRequired => 'Title is required';

  @override
  String get ownerAuthorLabel => 'Author';

  @override
  String get ownerAuthorRequired => 'Author is required';

  @override
  String get ownerCategoryLabel => 'Category';

  @override
  String get ownerCategoryRequired => 'Please select a category';

  @override
  String get ownerValidIntRequired => 'Enter a valid integer';

  @override
  String get ownerValidPriceRequired => 'Enter a valid price';

  @override
  String get ownerDescriptionLabel => 'Description';

  @override
  String get ownerDescriptionRequired => 'Description is required';

  @override
  String get ownerSaveChanges => 'Save Changes';

  @override
  String get ownerAddBookBtn => 'Add Book';

  @override
  String get ownerBookAdded => 'Book added successfully';

  @override
  String get ownerBookUpdated => 'Book updated successfully';

  @override
  String get ownerBookAddFailed => 'Failed to add book';

  @override
  String get ownerBookUpdateFailed => 'Failed to update book';

  @override
  String get ownerOrdersTitle => 'Owner Orders';

  @override
  String get ownerRequestedBooks => 'Requested Books';

  @override
  String get ownerMarkShippedBtn => 'Change status to: Shipped';

  @override
  String get ownerShippedSuccess => 'Status updated to: Shipped';

  @override
  String get ownerMarkPaidBtn => 'Change payment to: Paid';

  @override
  String get ownerMarkUnpaidBtn => 'Change payment to: Unpaid';

  @override
  String get ownerPaidSuccess => 'Payment updated to: Paid';

  @override
  String get ownerUnpaidSuccess => 'Payment updated to: Unpaid';

  @override
  String get ownerPaymentUpdateFailed => 'Failed to update payment status';
}
