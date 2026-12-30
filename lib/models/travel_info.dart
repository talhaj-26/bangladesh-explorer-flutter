import 'package:material_ui/material_ui.dart';

class WeatherInfo {
  const WeatherInfo({
    required this.season,
    required this.months,
    required this.temperature,
    required this.note,
    required this.icon,
    required this.colors,
  });

  final String season;
  final String months;
  final String temperature;
  final String note;
  final IconData icon;
  final List<Color> colors;
}

class TravelRule {
  const TravelRule({
    required this.title,
    required this.detail,
    required this.icon,
  });

  final String title;
  final String detail;
  final IconData icon;
}

class EmergencyContact {
  const EmergencyContact({
    required this.name,
    required this.number,
    required this.detail,
    required this.icon,
    required this.color,
  });

  final String name;
  final String number;
  final String detail;
  final IconData icon;
  final Color color;
}
