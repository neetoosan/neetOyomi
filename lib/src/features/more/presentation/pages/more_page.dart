import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/theme_provider.dart';

class MorePage extends ConsumerWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('More'),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 16),
          _buildSection(
            context,
            title: 'Library',
            children: [
              _buildListTile(
                icon: Icons.download,
                title: 'Downloads',
                subtitle: 'Manage offline content',
                onTap: () {
                  // Navigate to downloads
                },
              ),
              _buildListTile(
                icon: Icons.history,
                title: 'History',
                subtitle: 'Reading and watching history',
                onTap: () {
                  // Navigate to history
                },
              ),
              _buildListTile(
                icon: Icons.backup,
                title: 'Backup & Restore',
                subtitle: 'Save and restore your data',
                onTap: () {
                  // Navigate to backup
                },
              ),
            ],
          ),
          _buildSection(
            context,
            title: 'Appearance',
            children: [
              _buildListTile(
                icon: Icons.palette,
                title: 'Theme',
                subtitle: 'Change app appearance',
                onTap: () {
                  _showThemeDialog(context, ref);
                },
              ),
              _buildListTile(
                icon: Icons.color_lens,
                title: 'Color Scheme',
                subtitle: 'Customize colors',
                onTap: () {
                  _showColorDialog(context, ref);
                },
              ),
            ],
          ),
          _buildSection(
            context,
            title: 'Settings',
            children: [
              _buildListTile(
                icon: Icons.settings,
                title: 'General',
                subtitle: 'Basic app settings',
                onTap: () {
                  // Navigate to general settings
                },
              ),
              _buildListTile(
                icon: Icons.book,
                title: 'Reader',
                subtitle: 'Reading preferences',
                onTap: () {
                  // Navigate to reader settings
                },
              ),
              _buildListTile(
                icon: Icons.play_circle,
                title: 'Player',
                subtitle: 'Video player settings',
                onTap: () {
                  // Navigate to player settings
                },
              ),
            ],
          ),
          _buildSection(
            context,
            title: 'About',
            children: [
              _buildListTile(
                icon: Icons.info,
                title: 'About NeetOyomi',
                subtitle: 'Version 0.16.4',
                onTap: () {
                  _showAboutDialog(context);
                },
              ),
              _buildListTile(
                icon: Icons.help,
                title: 'Help & FAQ',
                subtitle: 'Get support',
                onTap: () {
                  // Open help
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        ...children,
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  void _showThemeDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Choose Theme'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<ThemeMode>(
              title: const Text('System'),
              value: ThemeMode.system,
              groupValue: ref.read(themeModeProvider),
              onChanged: (mode) {
                if (mode != null) {
                  ref.read(themeModeProvider.notifier).setThemeMode(mode);
                  Navigator.pop(context);
                }
              },
            ),
            RadioListTile<ThemeMode>(
              title: const Text('Light'),
              value: ThemeMode.light,
              groupValue: ref.read(themeModeProvider),
              onChanged: (mode) {
                if (mode != null) {
                  ref.read(themeModeProvider.notifier).setThemeMode(mode);
                  Navigator.pop(context);
                }
              },
            ),
            RadioListTile<ThemeMode>(
              title: const Text('Dark'),
              value: ThemeMode.dark,
              groupValue: ref.read(themeModeProvider),
              onChanged: (mode) {
                if (mode != null) {
                  ref.read(themeModeProvider.notifier).setThemeMode(mode);
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showColorDialog(BuildContext context, WidgetRef ref) {
    final colors = [
      Colors.blue,
      Colors.red,
      Colors.green,
      Colors.purple,
      Colors.orange,
      Colors.teal,
      Colors.pink,
      Colors.indigo,
    ];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Choose Color'),
        content: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: colors.map((color) {
            return GestureDetector(
              onTap: () {
                ref.read(seedColorProvider.notifier).setSeedColor(color);
                Navigator.pop(context);
              },
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: ref.read(seedColorProvider) == color
                        ? Theme.of(context).colorScheme.outline
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: ref.read(seedColorProvider) == color
                    ? const Icon(Icons.check, color: Colors.white)
                    : null,
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'NeetOyomi',
      applicationVersion: '0.16.4',
      applicationLegalese: '© 2024 NeetOyomi',
      children: [
        const SizedBox(height: 16),
        const Text(
          'A comprehensive anime and manga reader/viewer app with streaming, '
          'library management, and tracking features.',
        ),
      ],
    );
  }
}
