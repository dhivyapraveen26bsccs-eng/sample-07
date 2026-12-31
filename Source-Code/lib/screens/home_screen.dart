import 'package:material_ui/material_ui.dart';

import '../models/ghat_route.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onStartDrive,
    required this.onOpenRoutes,
    required this.onOpenChecklist,
    required this.onOpenSos,
    required this.checklistCompleted,
    required this.checklistTotal,
    required this.themeOption,
    required this.onThemeChanged,
  });

  final VoidCallback onStartDrive;
  final VoidCallback onOpenRoutes;
  final VoidCallback onOpenChecklist;
  final VoidCallback onOpenSos;
  final int checklistCompleted;
  final int checklistTotal;
  final AppThemeOption themeOption;
  final ValueChanged<AppThemeOption> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final featuredRoute = sampleGhatRoutes.first;

    return Scaffold(
      appBar: AppBar(
        title: const Text('HillDriveGuide'),
        actions: [
          PopupMenuButton<AppThemeOption>(
            tooltip: 'Switch Display Mode',
            icon: Icon(
              themeOption == AppThemeOption.fogNight
                  ? Icons.foggy
                  : Icons.contrast_outlined,
            ),
            onSelected: onThemeChanged,
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: AppThemeOption.system,
                child: Text('System Theme'),
              ),
              PopupMenuItem(
                value: AppThemeOption.light,
                child: Text('Day Mode (Light)'),
              ),
              PopupMenuItem(
                value: AppThemeOption.dark,
                child: Text('Night Mode (Dark)'),
              ),
              PopupMenuItem(
                value: AppThemeOption.fogNight,
                child: Text('Fog Night Mode (High Contrast)'),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(
                avatar: const Icon(Icons.gps_fixed, size: 18),
                label: const Text('Offline Ready'),
                backgroundColor: colorScheme.primaryContainer,
              ),
              Chip(
                avatar: Icon(
                  Icons.foggy,
                  size: 18,
                  color: colorScheme.secondary,
                ),
                label: const Text('Fog Advisory Active'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            color: colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Safe Ghat Companion',
                    style: textTheme.labelLarge?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    featuredRoute.name,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${featuredRoute.distanceKm.toStringAsFixed(0)} km • ${featuredRoute.hairpinCount} Hairpin Bends • Max ${featuredRoute.maxElevationM} m',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      FilledButton.icon(
                        onPressed: onStartDrive,
                        icon: const Icon(Icons.navigation_outlined),
                        label: const Text('Start Drive Mode'),
                      ),
                      OutlinedButton.icon(
                        onPressed: onOpenRoutes,
                        icon: const Icon(Icons.alt_route),
                        label: const Text('Browse Routes'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  icon: Icons.terrain,
                  label: 'Altitude',
                  value: '1,420 m',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  icon: Icons.trending_down,
                  label: 'Gradient',
                  value: '9% Slope',
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: Icon(Icons.checklist_rtl, color: colorScheme.primary),
              title: const Text('Pre-Trip Vehicle Checklist'),
              subtitle: Text('$checklistCompleted of $checklistTotal checks completed'),
              trailing: const Icon(Icons.chevron_right),
              onTap: onOpenChecklist,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.lightbulb_outline, color: colorScheme.secondary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hill Driving Safety Tip',
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Always give way to vehicles climbing uphill. On long descents, shift to a lower gear for engine braking instead of riding the brakes.',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: colorScheme.errorContainer,
            child: ListTile(
              leading: Icon(Icons.sos, color: colorScheme.onErrorContainer),
              title: Text(
                'Offline Emergency SOS',
                style: TextStyle(
                  color: colorScheme.onErrorContainer,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                'Quick dial 112 & share last known GPS coordinates',
                style: TextStyle(color: colorScheme.onErrorContainer),
              ),
              trailing: Icon(
                Icons.chevron_right,
                color: colorScheme.onErrorContainer,
              ),
              onTap: onOpenSos,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: colorScheme.primary),
            const SizedBox(height: 8),
            Text(label, style: textTheme.labelMedium),
            const SizedBox(height: 2),
            Text(
              value,
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
