import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/localization/locale_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../books/data/models/book_model.dart';
import '../../../books/presentation/providers/books_provider.dart';
import '../providers/owner_provider.dart';

class AddEditBookScreen extends ConsumerStatefulWidget {
  final BookModel? book;

  const AddEditBookScreen({super.key, this.book});

  @override
  ConsumerState<AddEditBookScreen> createState() => _AddEditBookScreenState();
}

class _AddEditBookScreenState extends ConsumerState<AddEditBookScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _authorController;
  late final TextEditingController _quantityController;
  late final TextEditingController _priceController;
  late final TextEditingController _descriptionController;

  int? _selectedCategoryId;
  bool _isSaving = false;

  bool get _isEditing => widget.book != null;

  @override
  void initState() {
    super.initState();
    final book = widget.book;
    _titleController = TextEditingController(text: book?.title ?? '');
    _authorController = TextEditingController(text: book?.author ?? '');
    _quantityController = TextEditingController(
      text: book != null ? '${book.quantity}' : '',
    );
    _priceController = TextEditingController(
      text: book != null ? book.price.toStringAsFixed(0) : '',
    );
    _descriptionController = TextEditingController(
      text: book?.description ?? '',
    );
    _selectedCategoryId = book?.categoryId;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _saveBook(AppLocalizations l10n) async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCategoryId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.ownerCategoryRequired)));
      return;
    }

    setState(() => _isSaving = true);

    final repo = ref.read(ownerRepositoryProvider);
    final title = _titleController.text.trim();
    final author = _authorController.text.trim();
    final quantity = int.parse(_quantityController.text.trim());
    final price = double.parse(_priceController.text.trim());
    final description = _descriptionController.text.trim();

    try {
      if (_isEditing) {
        await repo.updateBook(
          bookId: widget.book!.id,
          title: title,
          author: author,
          categoryId: _selectedCategoryId!,
          quantity: quantity,
          price: price,
          description: description,
        );
      } else {
        await repo.createBook(
          title: title,
          author: author,
          categoryId: _selectedCategoryId!,
          quantity: quantity,
          price: price,
          description: description,
        );
      }

      ref.invalidate(booksProvider);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing ? l10n.ownerBookUpdated : l10n.ownerBookAdded,
          ),
        ),
      );
      Navigator.pop(context);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing ? l10n.ownerBookUpdateFailed : l10n.ownerBookAddFailed,
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = ref.watch(localeProvider);
    final categoriesAsync = ref.watch(categoriesProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primaryDark,
        elevation: 0,
        title: Text(
          _isEditing ? l10n.ownerEditBookTitle : l10n.ownerAddBookTitle,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildTextField(
                controller: _titleController,
                label: l10n.ownerBookTitleLabel,
                validator: (v) => v == null || v.trim().isEmpty
                    ? l10n.ownerBookTitleRequired
                    : null,
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _authorController,
                label: l10n.ownerAuthorLabel,
                validator: (v) => v == null || v.trim().isEmpty
                    ? l10n.ownerAuthorRequired
                    : null,
              ),
              const SizedBox(height: 12),
              categoriesAsync.when(
                loading: () => const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                ),
                error: (_, __) => Text(
                  l10n.failedLoadCategories,
                  style: const TextStyle(color: AppColors.badgeDangerText),
                ),
                data: (categories) {
                  final validIds = categories.map((c) => c.id).toSet();
                  final initialValue = validIds.contains(_selectedCategoryId)
                      ? _selectedCategoryId
                      : null;

                  return DropdownButtonFormField<int>(
                    value: initialValue,
                    decoration: _inputDecoration(l10n.ownerCategoryLabel),
                    items: categories
                        .map(
                          (cat) => DropdownMenuItem<int>(
                            value: cat.id,
                            child: Text(cat.localizedName(locale.languageCode)),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() => _selectedCategoryId = value);
                    },
                    validator: (v) =>
                        v == null ? l10n.ownerCategoryRequired : null,
                  );
                },
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _quantityController,
                      label: l10n.quantity,
                      keyboardType: TextInputType.number,
                      validator: (v) {
                        final parsed = int.tryParse(v?.trim() ?? '');
                        if (parsed == null || parsed < 0) {
                          return l10n.ownerValidIntRequired;
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _priceController,
                      label: '${l10n.price} (${l10n.currencySyp})',
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      validator: (v) {
                        final parsed = double.tryParse(v?.trim() ?? '');
                        if (parsed == null || parsed <= 0) {
                          return l10n.ownerValidPriceRequired;
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: _descriptionController,
                label: l10n.ownerDescriptionLabel,
                maxLines: 4,
                validator: (v) => v == null || v.trim().isEmpty
                    ? l10n.ownerDescriptionRequired
                    : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isSaving ? null : () => _saveBook(l10n),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.card,
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: _isSaving
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.card,
                        ),
                      )
                    : Text(
                        _isEditing
                            ? l10n.ownerSaveChanges
                            : l10n.ownerAddBookBtn,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    TextInputType? keyboardType,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      decoration: _inputDecoration(label),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: AppColors.card,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.inputBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.inputBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primary),
      ),
    );
  }
}
