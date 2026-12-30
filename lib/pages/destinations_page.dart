import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../data/travel_data.dart';
import '../models/destination.dart';
import '../widgets/destination_card.dart';
import '../widgets/section_header.dart';

class DestinationsPage extends StatefulWidget {
  const DestinationsPage({super.key});

  @override
  State<DestinationsPage> createState() => _DestinationsPageState();
}

class _DestinationsPageState extends State<DestinationsPage> {
  static const List<String> _filters = [
    'All',
    'Beach',
    'Hills',
    'Nature',
    'Forest',
    'Heritage',
  ];

  String _filter = 'All';

  List<Destination> get _visible {
    if (_filter == 'All') return TravelData.destinations;
    return TravelData.destinations
        .where((destination) => destination.tag == _filter)
        .toList();
  }

  void _openDetails(Destination destination) {
    Navigator.of(context).pushNamed(
      TravelExplorerApp.destinationRoute,
      arguments: destination,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: SectionHeader(
              title: 'Popular places',
              subtitle: '${TravelData.destinations.length} handpicked spots across Bangladesh',
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _filters.map((filter) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(filter),
                      selected: _filter == filter,
                      selectedColor: colorScheme.primaryContainer,
                      showCheckmark: false,
                      onSelected: (_) => setState(() => _filter = filter),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.78,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final destination = _visible[index];
                return DestinationListCard(
                  destination: destination,
                  onTap: () => _openDetails(destination),
                );
              },
              childCount: _visible.length,
            ),
          ),
        ),
      ],
    );
  }
}
