import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/library_book_item.dart';

class AddBookFormCard extends StatefulWidget {
  final ValueChanged<LibraryBookItem> onAddBook;

  const AddBookFormCard({super.key, required this.onAddBook});

  @override
  State<AddBookFormCard> createState() => _AddBookFormCardState();
}

class _AddBookFormCardState extends State<AddBookFormCard> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _quantityController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();

  String _selectedCategory = "Programming";

  final List<String> _categories = [
    "Programming",
    "AI & ML",
    "Literature",
    "History",
    "Science",
    "Self Growth",
  ];

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;

    final newBook = LibraryBookItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      category: _selectedCategory,
      author: _authorController.text.trim(),
      availableQuantity: int.parse(_quantityController.text.trim()),
      price: double.parse(_priceController.text.trim()),
      description: _descriptionController.text.trim(),
    );

    widget.onAddBook(newBook);

    _titleController.clear();
    _authorController.clear();
    _quantityController.clear();
    _priceController.clear();
    _descriptionController.clear();
    setState(() => _selectedCategory = _categories.first);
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

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(

            borderRadius: BorderRadius.circular(26),
          ),
          child: Form(
            key: _formKey,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 680;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFF7C5CFF).withOpacity(0.20),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFF7C5CFF).withOpacity(0.5),
                            ),
                          ),
                          child: const Icon(
                            Icons.library_add_rounded,
                            color: Color(0xFF00D1FF),
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Add New Book",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                "Enter book details to publish it to the library catalog",
                                style: TextStyle(
                                  color: Colors.white60,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),

                    if (isWide)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: _buildBookTitleField()),
                          const SizedBox(width: 16),
                          Expanded(child: _buildCategoryDropdown()),
                        ],
                      )
                    else ...[
                      _buildBookTitleField(),
                      const SizedBox(height: 14),
                      _buildCategoryDropdown(),
                    ],

                    const SizedBox(height: 16),

                    if (isWide)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 2, child: _buildAuthorField()),
                          const SizedBox(width: 16),
                          Expanded(child: _buildQuantityField()),
                          const SizedBox(width: 16),
                          Expanded(child: _buildPriceField()),
                        ],
                      )
                    else ...[
                      _buildAuthorField(),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(child: _buildQuantityField()),
                          const SizedBox(width: 12),
                          Expanded(child: _buildPriceField()),
                        ],
                      ),
                    ],

                    const SizedBox(height: 16),

                    _buildDescriptionField(),

                    const SizedBox(height: 22),

                    Align(
                      alignment: Alignment.centerRight,
                      child: SizedBox(
                        width: isWide ? 230 : double.infinity,
                        height: 50,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF7C5CFF), Color(0xFF00D1FF)],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    const Color(0xFF7C5CFF).withOpacity(0.38),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: ElevatedButton.icon(
                            onPressed: _submitForm,
                            icon: const Icon(Icons.add_rounded, size: 20),
                            label: const Text(
                              "Add Book",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBookTitleField() {
    return _LabeledField(
      label: "Book Name (اسم الكتاب)",
      child: TextFormField(
        controller: _titleController,
        validator: (val) =>
            (val == null || val.trim().isEmpty) ? "Book name is required" : null,
        decoration: _fieldDecoration(
          hint: "e.g. Clean Code",
          icon: Icons.book_rounded,
        ),
      ),
    );
  }

  Widget _buildCategoryDropdown() {
    return _LabeledField(
      label: "Category (التصنيف)",
      child: DropdownButtonFormField<String>(
        value: _selectedCategory,
        dropdownColor: const Color(0xFF141A33),
        icon: const Icon(
          Icons.keyboard_arrow_down_rounded,
          color: Color(0xFF00D1FF),
        ),
        decoration: _fieldDecoration(
          hint: "Select category",
          icon: Icons.category_outlined,
        ),
        items: _categories
            .map(
              (cat) => DropdownMenuItem(
                value: cat,
                child: Text(cat),
              ),
            )
            .toList(),
        onChanged: (val) {
          if (val != null) setState(() => _selectedCategory = val);
        },
      ),
    );
  }

  Widget _buildAuthorField() {
    return _LabeledField(
      label: "Author Name (اسم المؤلف)",
      child: TextFormField(
        controller: _authorController,
        validator: (val) => (val == null || val.trim().isEmpty)
            ? "Author name is required"
            : null,
        decoration: _fieldDecoration(
          hint: "e.g. Robert C. Martin",
          icon: Icons.person_outline_rounded,
        ),
      ),
    );
  }

  Widget _buildQuantityField() {
    return _LabeledField(
      label: "Available Quantity (الكمية المتوفرة)",
      child: TextFormField(
        controller: _quantityController,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        validator: (val) {
          if (val == null || val.trim().isEmpty) return "Required";
          final parsed = int.tryParse(val.trim());
          if (parsed == null || parsed <= 0) return "Invalid";
          return null;
        },
        decoration: _fieldDecoration(
          hint: "e.g. 10",
          icon: Icons.numbers_rounded,
        ),
      ),
    );
  }

  Widget _buildPriceField() {
    return _LabeledField(
      label: "Price (السعر)",
      child: TextFormField(
        controller: _priceController,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
        ],
        validator: (val) {
          if (val == null || val.trim().isEmpty) return "Required";
          final parsed = double.tryParse(val.trim());
          if (parsed == null || parsed < 0) return "Invalid";
          return null;
        },
        decoration: _fieldDecoration(
          hint: "e.g. 15.00",
          icon: Icons.attach_money_rounded,
        ),
      ),
    );
  }

  Widget _buildDescriptionField() {
    return _LabeledField(
      label: "Book Description (وصف عن الكتاب)",
      child: TextFormField(
        controller: _descriptionController,
        maxLines: 3,
        validator: (val) => (val == null || val.trim().isEmpty)
            ? "Please add a short description"
            : null,
        decoration: _fieldDecoration(
          hint: "Write a brief summary or notes about the book...",
          icon: Icons.description_outlined,
        ),
      ),
    );
  }

  InputDecoration _fieldDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        fontSize: 13.5,
      ),
      prefixIcon: Icon(icon, color: const Color(0xFF9E8BFF), size: 20),
      filled: true,
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFF00D1FF), width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFFF6B8B)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFFF6B8B), width: 1.5),
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  final String label;
  final Widget child;

  const _LabeledField({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}