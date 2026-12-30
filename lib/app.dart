import 'package:material_ui/material_ui.dart';

import 'models/destination.dart';
import 'pages/about_page.dart';
import 'pages/destination_details_page.dart';
import 'pages/main_shell.dart';
import 'theme/app_theme.dart';

/// Root widget: configures the Material 3 theme and all named routes.
class TravelExplorerApp extends StatelessWidget {
  const TravelExplorerApp({super.key});

  static const String homeRoute = '/';
  static const String destinationRoute = '/destination';
  static const String aboutRoute = '/about';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bangladesh Explorer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      initialRoute: homeRoute,
      routes: {
        homeRoute: (_) => const MainShell(),
        destinationRoute: (context) {
          final destination = ModalRoute.of(context)!.settings.arguments as Destination;
          return DestinationDetailsPage(destination: destination);
        },
        aboutRoute: (_) => const AboutPage(),
      },
      onUnknownRoute: (_) => MaterialPageRoute<void>(
        builder: (_) => const MainShell(),
      ),
    );
  }
}
