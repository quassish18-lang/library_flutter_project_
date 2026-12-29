import 'dart:ui';
import 'package:flutter/material.dart';
import '../../models/library_book_item.dart';

class BooksInventoryTable extends StatelessWidget {
  final List<LibraryBookItem> books;
  final ValueChanged<String> onDeleteBook;

  const BooksInventoryTable({
    super.key,
    required this.books,
    required this.onDeleteBook,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Library Books Catalog",
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00D1FF).withOpacity(0.14),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFF00D1FF).withOpacity(0.45),
                      ),
                    ),
                    child: Text(
                      "${books.length} items",
                      style: const TextStyle(
                        color: Color(0xFF00D1FF),
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (books.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Center(
                    child: Text(
                      "No books added yet. Use the form above to add your first book.",
                      style: TextStyle(
                        fontSize: 14,
                      ),
                    ),
                  ),
                )
              else
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(

                    dataRowColor: WidgetStateProperty.all(Colors.transparent),
                    dividerThickness: 0.6,
                    columns: const [
                      DataColumn(
                        label: Text(
                          "Book Name",
                          style: TextStyle(
                            color: Color(0xFF00D1FF),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "Category",
                          style: TextStyle(
                            color: Color(0xFF00D1FF),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "Author",
                          style: TextStyle(
                            color: Color(0xFF00D1FF),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "Quantity",
                          style: TextStyle(
                            color: Color(0xFF00D1FF),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "Price",
                          style: TextStyle(
                            color: Color(0xFF00D1FF),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "Description",
                          style: TextStyle(
                            color: Color(0xFF00D1FF),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "Actions",
                          style: TextStyle(
                            color: Color(0xFF00D1FF),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                    rows: books.map((book) {
                      return DataRow(
                        cells: [
                          DataCell(
                            Text(
                              book.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          DataCell(
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    const Color(0xFF7C5CFF).withOpacity(0.22),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                book.category,
                                style: const TextStyle(
                                  color: Color(0xFF9E8BFF),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Text(
                              book.author,
                            ),
                          ),
                          DataCell(
                            Text(
                              "${book.availableQuantity}",
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          DataCell(
                            Text(
                              "\$${book.price.toStringAsFixed(2)}",
                              style: const TextStyle(
                                color: Color(0xFF00D1FF),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          DataCell(
                            SizedBox(
                              width: 220,
                              child: Text(
                                book.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12.5,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            IconButton(
                              tooltip: "Delete Book",
                              icon: const Icon(
                                Icons.delete_outline_rounded,
                                color: Color(0xFFFF6B8B),
                                size: 20,
                              ),
                              onPressed: () => onDeleteBook(book.id),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}