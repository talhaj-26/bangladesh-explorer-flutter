import 'package:material_ui/material_ui.dart';

class Destination {
  const Destination({
    required this.id,
    required this.name,
    required this.city,
    required this.tag,
    required this.rating,
    required this.description,
    required this.history,
    required this.entryFee,
    required this.bestTime,
    required this.openingHours,
    required this.icon,
    required this.colors,
    required this.highlights,
  });

  final String id;
  final String name;
  final String city;
  final String tag;
  final double rating;
  final String description;
  final String history;
  final String entryFee;
  final String bestTime;
  final String openingHours;
  final IconData icon;
  final List<Color> colors;
  final List<String> highlights;
}
