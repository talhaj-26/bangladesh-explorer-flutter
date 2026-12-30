import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../navigation/app_navigation.dart';
import '../widgets/app_drawer.dart';
import 'destinations_page.dart';
import 'food_page.dart';
import 'home_page.dart';
import 'hotels_page.dart';
import 'tips_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  static const List<Widget> _pages = [
    HomePage(),
    DestinationsPage(),
    HotelsPage(),
    FoodPage(),
    TipsPage(),
  ];

  static const List<String> _titles = [
    'Explore Bangladesh',
    'Destinations',
    'Hotels & Stays',
    'Local Food Guide',
    'Travel Tips',
  ];

  int _index = 0;

  @override
  void initState() {
    super.initState();
    _index = activeTab.value;
    activeTab.addListener(_syncTab);
  }

  @override
  void dispose() {
    activeTab.removeListener(_syncTab);
    super.dispose();
  }

  void _syncTab() {
    if (!mounted || activeTab.value == _index) return;
    setState(() => _index = activeTab.value);
  }

  void _selectTab(int index) {
    activeTab.value = index;
    if (_index != index) setState(() => _index = index);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_index]),
        actions: [
          IconButton(
            tooltip: 'Search destinations',
            icon: const Icon(Icons.search_rounded),
            onPressed: () => _selectTab(1),
          ),
          IconButton(
            tooltip: 'About & contact',
            icon: const Icon(Icons.info_outline_rounded),
            onPressed: () => Navigator.of(context).pushNamed(TravelExplorerApp.aboutRoute),
          ),
          const SizedBox(width: 4),
        ],
      ),
      drawer: AppDrawer(
        selectedTab: _index,
        onTabSelected: _selectTab,
        onAbout: () => Navigator.of(context).pushNamed(TravelExplorerApp.aboutRoute),
      ),
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: _selectTab,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurfaceVariant,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.place_outlined),
            activeIcon: Icon(Icons.place_rounded),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.hotel_outlined),
            activeIcon: Icon(Icons.hotel_rounded),
            label: 'Stays',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_outlined),
            activeIcon: Icon(Icons.restaurant_rounded),
            label: 'Food',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.health_and_safety_outlined),
            activeIcon: Icon(Icons.health_and_safety_rounded),
            label: 'Tips',
          ),
        ],
      ),
    );
  }
}
