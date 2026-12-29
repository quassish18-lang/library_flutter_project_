import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../books/data/models/book_model.dart';
import '../../../books/presentation/providers/books_provider.dart';

class AddEditBookScreen extends ConsumerStatefulWidget {
  final BookModel? book; // إذا null = إضافة، وإذا موجود = تعديل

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

  bool get isEditing => widget.book != null;

  @override
  void initState() {
    super.initState();
    final b = widget.book;
    _titleController = TextEditingController(text: b?.title ?? '');
    _authorController = TextEditingController(text: b?.author ?? '');
    _quantityController = TextEditingController(
      text: b != null ? b.quantity.toString() : '',
    );
    _priceController = TextEditingController(
      text: b != null ? b.price.toStringAsFixed(0) : '',
    );
    _descriptionController = TextEditingController(text: b?.description ?? '');
    _selectedCategoryId = b?.categoryId ?? b?.category?.id;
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

  void _onSave() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    // الخطوة الجاية: استدعاء createBook أو updateBook من owner_repository.dart
    setState(() => _isSaving = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isEditing ? 'جاهز لربط تعديل الكتاب' : 'جاهز لربط إضافة الكتاب',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categoriesAsync = ref.watch(categoriesProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primaryDark,
        elevation: 0,
        title: Text(
          isEditing ? 'تعديل كتاب' : 'إضافة كتاب جديد',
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
                label: 'اسم الكتاب',
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'اسم الكتاب مطلوب' : null,
              ),
              const SizedBox(height: 14),
              _buildTextField(
                controller: _authorController,
                label: 'اسم المؤلف',
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'اسم المؤلف مطلوب' : null,
              ),
              const SizedBox(height: 14),

              // قائمة التصنيفات من السيرفر عبر categoriesProvider
              categoriesAsync.when(
                loading: () =>
                    const LinearProgressIndicator(color: AppColors.primary),
                error: (_, __) => const Text(
                  'تعذّر تحميل التصنيفات',
                  style: TextStyle(color: AppColors.badgeDangerText),
                ),
                data: (categories) {
                  return DropdownButtonFormField<int>(
                    value: _selectedCategoryId,
                    decoration: _inputDecoration('التصنيف'),
                    items: categories
                        .map(
                          (cat) => DropdownMenuItem<int>(
                            value: cat.id,
                            child: Text(cat.localizedName('ar')),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() => _selectedCategoryId = value);
                    },
                    validator: (v) => v == null ? 'اختر التصنيف' : null,
                  );
                },
              ),
              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _quantityController,
                      label: 'الكمية المتوفرة',
                      keyboardType: TextInputType.number,
                      validator: (v) {
                        final parsed = int.tryParse(v ?? '');
                        if (parsed == null || parsed < 0) {
                          return 'أدخل رقماً صحيحاً';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _priceController,
                      label: 'السعر',
                      keyboardType: TextInputType.number,
                      validator: (v) {
                        final parsed = double.tryParse(v ?? '');
                        if (parsed == null || parsed < 0) {
                          return 'أدخل سعراً صحيحاً';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _buildTextField(
                controller: _descriptionController,
                label: 'وصف الكتاب',
                maxLines: 4,
              ),
              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: _isSaving ? null : _onSave,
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
                        isEditing ? 'حفظ التعديلات' : 'إضافة الكتاب',
                        style: const TextStyle(
                          fontSize: 16,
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
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.inputBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.inputBorder),
      ),
    );
  }
}
