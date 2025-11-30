import 'package:hive/hive.dart';

part 'category.g.dart';

@HiveType(typeId: 1)
class Category {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String colorCode; // hex color like '#3B82F6'

  @HiveField(3)
  String icon; // emoji like '💼'

  Category({
    required this.id,
    required this.name,
    required this.colorCode,
    required this.icon,
  });
}
