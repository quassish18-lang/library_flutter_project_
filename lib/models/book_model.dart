class BookModel {
  final String id;
  final String title;
  final String author;
  final String category;
  final String coverUrl;
  final bool isAvailable;
  final int loanDays;
  final String description;

  const BookModel({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.coverUrl,
    this.isAvailable = true,
    this.loanDays = 14,
    this.description =
        "A curated book available for borrowing through the library community.",
  });
}

const List<BookModel> sampleBooks = [
  BookModel(
    id: "1",
    title: "Clean Architecture",
    author: "Robert C. Martin",
    category: "Programming",
    coverUrl: "",
    isAvailable: true,
    loanDays: 14,
    description:
        "Practical guide to structuring maintainable software systems with clear boundaries.",
  ),
  BookModel(
    id: "2",
    title: "Deep Learning",
    author: "Ian Goodfellow",
    category: "AI & ML",
    coverUrl: "",
    isAvailable: true,
    loanDays: 21,
    description:
        "Foundational mathematical and practical concepts behind modern neural networks.",
  ),
  BookModel(
    id: "3",
    title: "Atomic Habits",
    author: "James Clear",
    category: "Self Growth",
    coverUrl: "",
    isAvailable: false,
    loanDays: 10,
    description:
        "An easy and proven way to build good habits and break bad ones.",
  ),
  BookModel(
    id: "4",
    title: "Design Patterns",
    author: "Erich Gamma",
    category: "Programming",
    coverUrl: "",
    isAvailable: true,
    loanDays: 14,
    description:
        "Classic reusable object-oriented solutions to common software design problems.",
  ),
  BookModel(
    id: "5",
    title: "The Pragmatic Programmer",
    author: "David Thomas",
    category: "Programming",
    coverUrl: "",
    isAvailable: true,
    loanDays: 14,
    description:
        "Timeless craft principles for writing clean, adaptable, and resilient code.",
  ),
];