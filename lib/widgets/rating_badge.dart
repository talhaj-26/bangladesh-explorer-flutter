import 'package:material_ui/material_ui.dart';

class RatingBadge extends StatelessWidget {
  const RatingBadge({super.key, required this.rating, this.compact = false});

  final double rating;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: colorScheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.star_rounded,
            size: compact ? 14 : 16,
            color: colorScheme.onTertiaryContainer,
          ),
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: themeStyle(context, compact),
          ),
        ],
      ),
    );
  }

  TextStyle themeStyle(BuildContext context, bool compact) {
    final colorScheme = Theme.of(context).colorScheme;
    return (compact ? Theme.of(context).textTheme.labelSmall : Theme.of(context).textTheme.labelMedium)!
        .copyWith(
          color: colorScheme.onTertiaryContainer,
          fontWeight: FontWeight.w700,
        );
  }
}
