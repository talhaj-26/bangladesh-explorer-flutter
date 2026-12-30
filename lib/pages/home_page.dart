import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../data/travel_data.dart';
import '../models/destination.dart';
import '../navigation/app_navigation.dart';
import '../widgets/destination_card.dart';
import '../widgets/section_header.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const List<String> _categories = [
    'Beach',
    'Hills',
    'Nature',
    'Forest',
    'Heritage',
  ];

  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Destination> get _featured {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return TravelData.destinations.take(4).toList();
    return TravelData.destinations
        .where(
          (destination) =>
              destination.name.toLowerCase().contains(query) ||
              destination.city.toLowerCase().contains(query) ||
              destination.tag.toLowerCase().contains(query) ||
              destination.description.toLowerCase().contains(query),
        )
        .toList();
  }

  void _openDetails(Destination destination) {
    Navigator.of(context).pushNamed(
      TravelExplorerApp.destinationRoute,
      arguments: destination,
    );
  }

  void _setQuery(String value) {
    setState(() {
      _query = value;
      _searchController.text = value;
    });
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        _WelcomeBanner(onExplore: () => goToTab(context, 1)),
        const SizedBox(height: 20),
        TextField(
          controller: _searchController,
          textInputAction: TextInputAction.search,
          onChanged: (value) => setState(() => _query = value),
          onSubmitted: (_) => FocusScope.of(context).unfocus(),
          decoration: InputDecoration(
            hintText: 'Search beaches, tea gardens, places...',
            prefixIcon: Icon(Icons.search_rounded, color: colorScheme.primary),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.close_rounded),
                    tooltip: 'Clear search',
                    onPressed: () => _setQuery(''),
                  ),
          ),
        ),
        const SizedBox(height: 22),
        SectionHeader(title: 'Quick categories'),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _categories.map((category) {
            final icon = switch (category) {
              'Beach' => Icons.beach_access_outlined,
              'Hills' => Icons.landscape_outlined,
              'Nature' => Icons.park_outlined,
              'Forest' => Icons.eco_outlined,
              _ => Icons.account_balance_outlined,
            };
            return ChoiceChip(
              avatar: Icon(icon, size: 18, color: colorScheme.primary),
              label: Text(category),
              selected: _query == category,
              selectedColor: colorScheme.primaryContainer,
              onSelected: (_) => _setQuery(_query == category ? '' : category),
            );
          }).toList(),
        ),
        const SizedBox(height: 24),
        SectionHeader(
          title: 'Featured destinations',
          subtitle: 'Handpicked for your first visit',
          actionLabel: 'See all',
          onAction: () => goToTab(context, 1),
        ),
        const SizedBox(height: 12),
        if (_featured.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                children: [
                  Icon(Icons.travel_explore, size: 40, color: colorScheme.primary),
                  const SizedBox(height: 10),
                  Text(
                    'No destinations match "$_query"',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _featured.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.82,
            ),
            itemBuilder: (context, index) => FeaturedDestinationCard(
              destination: _featured[index],
              onTap: () => _openDetails(_featured[index]),
            ),
          ),
        const SizedBox(height: 24),
        const _StatsRow(),
      ],
    );
  }
}

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner({required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(22, 24, 22, 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colorScheme.primary, colorScheme.tertiary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'WELCOME TO ${TravelData.cityName.toUpperCase()}',
                  style: TextStyle(
                    color: colorScheme.onPrimary.withValues(alpha: 0.85),
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.6,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Discover the heart\nof Bengal',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: colorScheme.onPrimary,
                        fontWeight: FontWeight.w800,
                        height: 1.15,
                      ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Long sea beaches, misty hills, tea gardens and unforgettable flavours — your Bangladesh journey starts here.',
                  style: TextStyle(
                    color: colorScheme.onPrimary.withValues(alpha: 0.9),
                    fontSize: 13,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: onExplore,
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: const Text('Start exploring'),
                  style: FilledButton.styleFrom(
                    backgroundColor: colorScheme.onPrimary,
                    foregroundColor: colorScheme.primary,
                    minimumSize: const Size(0, 44),
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: -38,
            top: -34,
            child: Icon(
              Icons.explore_rounded,
              size: 190,
              color: Colors.white.withValues(alpha: 0.1),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stats = [
      ('120+', 'Places to see', Icons.place_outlined),
      ('4.9', 'Explorer rating', Icons.star_outline_rounded),
      ('24/7', 'Travel support', Icons.support_agent_outlined),
    ];

    return Row(
      children: stats.map((stat) {
        return Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
              child: Column(
                children: [
                  Icon(stat.$3, size: 22, color: theme.colorScheme.primary),
                  const SizedBox(height: 8),
                  Text(
                    stat.$1,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    stat.$2,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
