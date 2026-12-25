class CategoryModel {
  final int id;
  final String name;
  final String? nameAr;
  final String? nameEn;

  const CategoryModel({
    required this.id,
    required this.name,
    this.nameAr,
    this.nameEn,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    final nameAr = json['name_ar'] as String?;
    final nameEn = json['name_en'] as String?;
    final directName = json['name'] as String?;

    return CategoryModel(
      id: (json['id'] as num).toInt(),
      name: directName ?? nameAr ?? nameEn ?? '',
      nameAr: nameAr,
      nameEn: nameEn,
    );
  }

  /// يرجع الاسم المناسب حسب لغة التطبيق الحالية (ar / en)
  String localizedName(String localeCode) {
    if (localeCode == 'en' && nameEn != null && nameEn!.isNotEmpty) {
      return nameEn!;
    }
    if (localeCode == 'ar' && nameAr != null && nameAr!.isNotEmpty) {
      return nameAr!;
    }
    return name;
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        if (nameAr != null) 'name_ar': nameAr,
        if (nameEn != null) 'name_en': nameEn,
      };
}