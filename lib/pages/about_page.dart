import 'package:material_ui/material_ui.dart';

import '../navigation/app_navigation.dart';
import '../widgets/section_header.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  final TextEditingController _feedbackController = TextEditingController();

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void _sendFeedback() {
    final message = _feedbackController.text.trim();
    if (message.isEmpty) {
      showMessage(context, 'Please write a short message first.');
      return;
    }
    _feedbackController.clear();
    FocusScope.of(context).unfocus();
    showMessage(context, 'Thanks! Your feedback has been sent.');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('About & Contact')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        children: [
          const _AppHeader(),
          const SizedBox(height: 24),
          const SectionHeader(title: 'About the app'),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Text(
                'Bangladesh Explorer is a travel companion built for curious minds. '
                'Discover Bangladesh’s beaches, hill valleys, heritage sites and local '
                'flavours in one calm, offline-friendly interface. All data shown here '
                'is for demonstration purposes.',
                style: theme.textTheme.bodyMedium?.copyWith(height: 1.65),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Developer'),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: colorScheme.primaryContainer,
                    child: Icon(Icons.code_rounded, color: colorScheme.primary),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Flutter Explorer Team',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Material 3 design · Flutter & Dart',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'More apps',
                    icon: const Icon(Icons.apps_outlined),
                    onPressed: () =>
                        showMessage(context, 'More apps coming soon!'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeader(
            title: 'Send feedback',
            subtitle: 'Tell us what you loved or what we can improve',
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _feedbackController,
                    maxLines: 4,
                    minLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Write your feedback here...',
                      prefixIcon: Icon(Icons.edit_outlined),
                      alignLabelWithHint: true,
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: _sendFeedback,
                    icon: const Icon(Icons.send_rounded),
                    label: const Text('Send feedback'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Contact'),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                Material(
                  color: Colors.transparent,
                  surfaceTintColor: Colors.transparent,
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colorScheme.primaryContainer,
                      child: Icon(
                        Icons.email_outlined,
                        size: 20,
                        color: colorScheme.primary,
                      ),
                    ),
                    title: const Text('hello@cityexplorer.app'),
                    subtitle: const Text('General enquiries'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () =>
                        showMessage(context, 'Email: hello@cityexplorer.app'),
                  ),
                ),
                Divider(
                  indent: 16,
                  endIndent: 16,
                  color: colorScheme.outlineVariant.withValues(alpha: 0.5),
                ),
                Material(
                  color: Colors.transparent,
                  surfaceTintColor: Colors.transparent,
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colorScheme.secondaryContainer,
                      child: Icon(
                        Icons.public_rounded,
                        size: 20,
                        color: colorScheme.onSecondaryContainer,
                      ),
                    ),
                    title: const Text('www.cityexplorer.app'),
                    subtitle: const Text('Travel guides & updates'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () =>
                        showMessage(context, 'Website: www.cityexplorer.app'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          Center(
            child: Text(
              'Bangladesh Explorer v1.0.0 · Made with Flutter · © 2026',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AppHeader extends StatelessWidget {
  const _AppHeader();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colorScheme.primary, colorScheme.tertiary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colorScheme.onPrimary.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.explore_rounded,
                    size: 44,
                    color: colorScheme.onPrimary,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Bangladesh Explorer',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: colorScheme.onPrimary,
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Travel · Discover · Repeat',
                  style: TextStyle(
                    color: colorScheme.onPrimary.withValues(alpha: 0.9),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.onPrimary.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'Version 1.0.0',
                    style: TextStyle(
                      color: colorScheme.onPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: -30,
            top: -30,
            child: Icon(
              Icons.public_rounded,
              size: 140,
              color: Colors.white.withValues(alpha: 0.08),
            ),
          ),
        ],
      ),
    );
  }
}
