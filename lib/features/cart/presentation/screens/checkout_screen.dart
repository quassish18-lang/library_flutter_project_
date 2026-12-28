import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/location_service.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../orders/presentation/providers/orders_provider.dart';
import '../../../orders/presentation/screens/my_orders_screen.dart';
import '../providers/cart_provider.dart';

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _addressController = TextEditingController();
  final _paymentInfoController = TextEditingController();

  // إحداثيات افتراضية (دمشق) تتحدث تلقائياً عند الضغط على زر GPS
  double _lat = 33.5138;
  double _lng = 36.2765;
  bool _isFetchingLocation = false;
  bool _locationDetected = false;

  String _paymentMethod = 'cash';
  bool _isSubmitting = false;

  @override
  void dispose() {
    _addressController.dispose();
    _paymentInfoController.dispose();
    super.dispose();
  }

  Future<void> _fetchCurrentLocation() async {
    setState(() => _isFetchingLocation = true);
    try {
      final position = await LocationService.getCurrentLocation();
      final lat = position.latitude;
      final lng = position.longitude;

      final resolvedAddress =
          await LocationService.getAddressFromCoordinates(lat, lng);

      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      setState(() {
        _lat = lat;
        _lng = lng;
        _locationDetected = true;
        _addressController.text = resolvedAddress ??
            l10n.gpsLocationCoords(
              lat.toStringAsFixed(5),
              lng.toStringAsFixed(5),
            );
        _addressController.selection = TextSelection.fromPosition(
          TextPosition(offset: _addressController.text.length),
        );
      });

      _showSnack(
        resolvedAddress != null
            ? l10n.locationDetectedAddressFilled
            : l10n.coordinatesCapturedManualEdit,
      );
    } on LocationException catch (e) {
      if (mounted) _showSnack(e.message);
    } catch (_) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        _showSnack(l10n.failedDetectLocation);
      }
    } finally {
      if (mounted) setState(() => _isFetchingLocation = false);
    }
  }

  Future<void> _pickReturnDate(int bookId, DateTime? current) async {
    final l10n = AppLocalizations.of(context)!;
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    final picked = await showDatePicker(
      context: context,
      initialDate: (current != null && current.isAfter(DateTime.now()))
          ? current
          : tomorrow.add(const Duration(days: 6)),
      firstDate: tomorrow,
      lastDate: DateTime.now().add(const Duration(days: 180)),
      helpText: l10n.selectReturnDate,
    );

    if (picked != null) {
      ref.read(cartProvider.notifier).setReturnDate(bookId, picked);
    }
  }

  Future<void> _submitOrder() async {
    if (!_formKey.currentState!.validate()) return;

    final l10n = AppLocalizations.of(context)!;
    final items = ref.read(cartProvider);
    if (items.isEmpty) {
      _showSnack(l10n.cartEmpty);
      return;
    }

    // التحقق من وجود تاريخ إرجاع صالح (بعد اليوم) لكل كتاب
    final today = DateTime.now();
    final todayOnly = DateTime(today.year, today.month, today.day);
    for (final item in items) {
      if (item.returnDate == null || !item.returnDate!.isAfter(todayOnly)) {
        _showSnack(l10n.selectValidReturnDateForBook(item.book.title));
        return;
      }
    }

    setState(() => _isSubmitting = true);
    try {
      final dio = ref.read(dioProvider);
      await dio.post(
        '/orders',
        data: {
          'address': _addressController.text.trim(),
          'lat': _lat,
          'lng': _lng,
          'payment_method': _paymentMethod,
          'payment_info': _paymentInfoController.text.trim().isEmpty
              ? null
              : _paymentInfoController.text.trim(),
          'items': items.map((e) => e.toOrderItemJson()).toList(),
        },
      );

      ref.read(cartProvider.notifier).clear();
      ref.invalidate(ordersProvider);
      if (!mounted) return;
      _showSnack(AppLocalizations.of(context)!.orderSubmittedSuccess);
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const MyOrdersScreen()),
        (route) => route.isFirst,
      );
    } on DioException catch (e) {
      final data = e.response?.data;
      if (!mounted) return;
      String msg = AppLocalizations.of(context)!.errorSubmittingOrder;
      if (data is Map<String, dynamic>) {
        if (data['message'] is String &&
            (data['message'] as String).isNotEmpty) {
          msg = data['message'] as String;
        }
      }
      _showSnack(msg);
    } catch (_) {
      if (mounted) {
        _showSnack(AppLocalizations.of(context)!.serverConnectionTryAgain);
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _showSnack(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        content: Text(message),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final items = ref.watch(cartProvider);
    final total = ref.watch(cartTotalProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.primaryDark),
        title: Text(
          l10n.checkout,
          style: const TextStyle(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            // 1. الكتب وتاريخ الإرجاع لكل كتاب
            Text(
              l10n.bookReturnDates,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
            ),
            const SizedBox(height: 8),
            ...items.map(
              (item) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.book.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${l10n.quantity}: ${item.quantity} · ${item.subtotal.toStringAsFixed(0)} ${l10n.currencySyp}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primaryDark,
                        side: const BorderSide(color: AppColors.inputBorder),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                      ),
                      onPressed: () =>
                          _pickReturnDate(item.book.id, item.returnDate),
                      icon: const Icon(Icons.calendar_today, size: 15),
                      label: Text(
                        item.formattedReturnDate ?? l10n.pickDate,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),

            // 2. الموقع والعنوان (مع زر GPS)
            Text(
              l10n.deliveryAddress,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _addressController,
              maxLines: 2,
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? l10n.addressRequired
                  : null,
              decoration: _inputDecoration(l10n.addressHintExample),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _locationDetected
                      ? AppColors.badgeSuccessText
                      : AppColors.border,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        _locationDetected
                            ? Icons.check_circle_outline
                            : Icons.location_on_outlined,
                        size: 18,
                        color: _locationDetected
                            ? AppColors.badgeSuccessText
                            : AppColors.primary,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          _locationDetected
                              ? l10n.locationCapturedCoords(
                                  _lat.toStringAsFixed(5),
                                  _lng.toStringAsFixed(5),
                                )
                              : l10n.currentCoordinates(
                                  _lat.toStringAsFixed(4),
                                  _lng.toStringAsFixed(4),
                                ),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: _locationDetected
                                ? FontWeight.w600
                                : FontWeight.w400,
                            color: _locationDetected
                                ? AppColors.badgeSuccessText
                                : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primaryDark,
                        side: const BorderSide(color: AppColors.primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed:
                          _isFetchingLocation ? null : _fetchCurrentLocation,
                      icon: _isFetchingLocation
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.primary,
                              ),
                            )
                          : const Icon(Icons.my_location, size: 18),
                      label: Text(
                        _isFetchingLocation
                            ? l10n.detectingLocation
                            : _locationDetected
                                ? l10n.updateCurrentLocation
                                : l10n.detectLocation,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // 3. طريقة الدفع
            Text(
              l10n.paymentMethod,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  RadioListTile<String>(
                    activeColor: AppColors.primary,
                    value: 'cash',
                    groupValue: _paymentMethod,
                    title: Text(l10n.cashOnDelivery),
                    onChanged: (v) => setState(() => _paymentMethod = v!),
                  ),
                  const Divider(height: 1, color: AppColors.border),
                  RadioListTile<String>(
                    activeColor: AppColors.primary,
                    value: 'transfer',
                    groupValue: _paymentMethod,
                    title: Text(l10n.bankTransfer),
                    onChanged: (v) => setState(() => _paymentMethod = v!),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _paymentInfoController,
              decoration: _inputDecoration(
                _paymentMethod == 'cash'
                    ? l10n.paymentNotesOptional
                    : l10n.transactionOrAccountOptional,
              ),
            ),
            const SizedBox(height: 24),

            // 4. ملخص وزر التأكيد
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.totalPrice,
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    '${total.toStringAsFixed(0)} ${l10n.currencySyp}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.card,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: _isSubmitting ? null : _submitOrder,
                child: _isSubmitting
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.card,
                        ),
                      )
                    : Text(
                        l10n.confirmOrder,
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
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
      filled: true,
      fillColor: AppColors.card,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.inputBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.inputBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.primary),
      ),
    );
  }
}