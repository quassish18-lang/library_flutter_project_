import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';
import '../models/book_model.dart';
import '../models/borrow_request_model.dart';
import '../widgets/borrow_book_summary_card.dart';
import '../widgets/borrow_location_section.dart';
import '../widgets/borrow_payment_selector.dart';



class BookCoverAssetWidget extends StatelessWidget {
  final String assetPath;
  final String fallbackTitle;
  final double width;
  final double height;

  const BookCoverAssetWidget({
    super.key,
    required this.assetPath,
    required this.fallbackTitle,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.beige,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.sand),
        ),
        child: Image.asset(
          assetPath,
          width: width,
          height: height,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) {
            return Container(
              padding: const EdgeInsets.all(8),
              alignment: AlignmentDirectional.bottomStart,
              color: AppColors.beige,
              child: Text(
                fallbackTitle,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.amiri(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkBrown,
                  height: 1.15,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class BorrowBookScreen extends StatefulWidget {
  final BookModel book;
  final ValueChanged<BorrowRequestModel>? onConfirmBorrow;

  const BorrowBookScreen({super.key, required this.book, this.onConfirmBorrow});

  @override
  State<BorrowBookScreen> createState() => _BorrowBookScreenState();
}

class _BorrowBookScreenState extends State<BorrowBookScreen> {
  late DateTime _selectedReturnDate;
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _paymentDetailsController =
      TextEditingController();
  PaymentMethodType _paymentMethod = PaymentMethodType.cash;

  @override
  void initState() {
    super.initState();
    final safeDays = widget.book.loanDays > 0 ? widget.book.loanDays : 14;
    _selectedReturnDate = DateTime.now().add(Duration(days: safeDays));
  }

  int get _borrowDurationDays {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final end = DateTime(
      _selectedReturnDate.year,
      _selectedReturnDate.month,
      _selectedReturnDate.day,
    );
    final diff = end.difference(start).inDays;
    return diff < 1 ? 1 : diff;
  }

  String _formatDate(DateTime date) {
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');
    return "$d/$m/${date.year}";
  }

  Future<void> _pickReturnDate() async {
    final now = DateTime.now();
    final firstDate = DateTime(
      now.year,
      now.month,
      now.day,
    ).add(const Duration(days: 1));
    final lastDate = now.add(const Duration(days: 90));

    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedReturnDate.isBefore(firstDate)
          ? firstDate
          : _selectedReturnDate,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.brown,
              onPrimary: AppColors.paper,
              surface: AppColors.paper,
              onSurface: AppColors.espresso,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() => _selectedReturnDate = picked);
    }
  }

  void _submitRequest() {
    final locationText = _locationController.text.trim();
    if (locationText.isEmpty) {
      Get.snackbar(
        'Missing Location'.tr,
        'Please enter your pickup or delivery location.'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.paper,
        colorText: AppColors.danger,
        margin: const EdgeInsets.all(16),
        borderColor: AppColors.danger,
        borderWidth: 1,
      );
      return;
    }

    final request = BorrowRequestModel(
      book: widget.book,
      returnDate: _selectedReturnDate,
      location: locationText,
      paymentMethod: _paymentMethod,
      paymentDetails: _paymentDetailsController.text.trim().isEmpty
          ? null
          : _paymentDetailsController.text.trim(),
    );

    widget.onConfirmBorrow?.call(request);

    Get.snackbar(
      'Request Submitted'.tr,
      '${widget.book.title} • ${'Return'.tr}: ${_formatDate(_selectedReturnDate)}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.paper,
      colorText: AppColors.darkBrown,
      margin: const EdgeInsets.all(16),
      borderColor: AppColors.sand,
      borderWidth: 1,
    );

    Get.back(result: request);
  }

  @override
  void dispose() {
    _locationController.dispose();
    _paymentDetailsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.paper,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.sand),
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: AppColors.darkBrown,
                      ),
                      onPressed: () => Get.back(),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Request to Borrow'.tr,
                          style: GoogleFonts.amiri(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            color: AppColors.darkBrown,
                            height: 1.15,
                          ),
                        ),
                        Text(
                          'Set return date, location & payment'.tr,
                          style: const TextStyle(
                            color: AppColors.muted,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              BorrowBookSummaryCard(book: widget.book),

              const SizedBox(height: 18),

              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.paper,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE1D3BA)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Return Date'.tr,
                          style: const TextStyle(
                            color: AppColors.darkBrown,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.beige,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.sand),
                          ),
                          child: Text(
                            '$_borrowDurationDays ${'days'.tr}',
                            style: const TextStyle(
                              color: AppColors.brown,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: _pickReturnDate,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.cream,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.sand),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.event_available_rounded,
                              color: AppColors.brown,
                              size: 20,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Directionality(
                                textDirection: TextDirection.ltr,
                                child: Text(
                                  _formatDate(_selectedReturnDate),
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.espresso,
                                  ),
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.edit_calendar_rounded,
                              size: 20,
                              color: AppColors.muted,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    BorrowLocationSection(
                      locationController: _locationController,
                      onChanged: (_) => setState(() {}),
                    ),

                    const SizedBox(height: 20),

                    BorrowPaymentSelector(
                      selectedMethod: _paymentMethod,
                      onMethodChanged: (method) {
                        setState(() {
                          _paymentMethod = method;
                          _paymentDetailsController.clear();
                        });
                      },
                      detailsController: _paymentDetailsController,
                    ),

                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _submitRequest,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.brown,
                          foregroundColor: AppColors.paper,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          'Confirm Borrow Request'.tr,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}