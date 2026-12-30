import 'package:material_ui/material_ui.dart';

class Dish {
  const Dish({
    required this.name,
    required this.localName,
    required this.category,
    required this.price,
    required this.description,
    required this.whereToTry,
    required this.icon,
    required this.color,
    required this.tags,
  });

  final String name;
  final String localName;
  final String category;
  final int price;
  final String description;
  final String whereToTry;
  final IconData icon;
  final Color color;
  final List<String> tags;
}
