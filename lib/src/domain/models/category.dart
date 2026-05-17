class Category {
  final String id;
  final String name;
  final String? parentCategoryId;

  const Category({
    required this.id,
    required this.name,
    this.parentCategoryId,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'parentCategoryId': parentCategoryId,
  };

  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'] as String,
      name: map['name'] as String,
      parentCategoryId: map['parentCategoryId'] as String?,
    );
  }
}