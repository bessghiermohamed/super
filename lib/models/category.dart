/// نموذج التصنيف - Category Model
class Category {
  final String id;
  final String name;
  final String image;
  final String icon;

  const Category({
    required this.id,
    required this.name,
    required this.image,
    required this.icon,
  });

  /// إنشاء من خريطة (Firestore)
  factory Category.fromMap(Map<String, dynamic> map, String id) {
    return Category(
      id: id,
      name: map['name'] as String? ?? '',
      image: map['image'] as String? ?? '',
      icon: map['icon'] as String? ?? '📦',
    );
  }

  /// التحويل لخريطة (Firestore)
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'image': image,
      'icon': icon,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Category && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Category(id: $id, name: $name)';
}
