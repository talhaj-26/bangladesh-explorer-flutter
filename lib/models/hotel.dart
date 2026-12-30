import 'package:material_ui/material_ui.dart';

class Hotel {
  const Hotel({
    required this.name,
    required this.area,
    required this.category,
    required this.pricePerNight,
    required this.stars,
    required this.rating,
    required this.description,
    required this.amenities,
    required this.icon,
    required this.color,
  });

  final String name;
  final String area;
  final String category;
  final int pricePerNight;
  final int stars;
  final double rating;
  final String description;
  final List<String> amenities;
  final IconData icon;
  final Color color;
}
