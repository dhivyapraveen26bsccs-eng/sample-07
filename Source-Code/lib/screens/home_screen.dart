import 'package:material_ui/material_ui.dart';

import '../models/ghat_route.dart';
import '../theme/app_theme.dart';
import 'uphill_gear_screen.dart';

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

  void _showSafetyTipsSheet(BuildContext context) {
    final tips = const [
      (
        Icons.arrow_upward,
        'Uphill Right of Way',
        'Vehicles climbing uphill always have the right of way on narrow ghats.'
      ),
      (
        Icons.trending_down,
        'Use Engine Braking',
        'On long descents, shift to 2nd or 3rd gear instead of riding the brakes.'
      ),
      (
        Icons.volume_up_outlined,
        'Horn at Blind Bends',
        'Give a short horn before blind hairpin turns and keep strictly to the left.'
      ),
      (
        Icons.foggy,
        'Fog & Low Visibility',
        'Switch on fog lamps/low beam and avoid overtaking in mist or rain.'
      ),
      (
        Icons.local_parking_outlined,
        'Safe Parking',
        'Never park on curves; use designated viewpoints with hazard lights on.'
      ),
    ];

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        children: [
          Text(
            'Road Safety Tips',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),
          ...tips.map(
            (tip) => ListTile(
              leading: Icon(tip.$1, color: Theme.of(context).colorScheme.primary),
              title: Text(tip.$2,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(tip.$3),
            ),
          ),
        ],
      ),
    );
  }

  void _showWeatherAlertsSheet(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final alerts = const [
      (
        Icons.foggy,
        'Light Fog Advisory',
        'Silver Cascade – Kodaikanal Ghat • Expected after 4:00 PM',
        true,
      ),
      (
        Icons.water_drop_outlined,
        'Slippery Road Patches',
        'Valparai Bends 15–28 • Light drizzle reported earlier today',
        false,
      ),
      (
        Icons.wb_sunny_outlined,
        'Clear Morning Visibility',
        'Kotagiri – Ooty Section • Good driving conditions until noon',
        false,
      ),
    ];

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        children: [
          Text(
            'Weather Alerts',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),
          ...alerts.map(
            (alert) => Card(
              color: alert.$4
                  ? colorScheme.secondaryContainer
                  : colorScheme.surfaceContainerHighest,
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Icon(
                  alert.$1,
                  color: alert.$4
                      ? colorScheme.onSecondaryContainer
                      : colorScheme.primary,
                ),
                title: Text(
                  alert.$2,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(alert.$3),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showNearbyServicesSheet(BuildContext context) {
    final services = const [
      (
        Icons.local_gas_station_outlined,
        'Fuel Station — Batlagundu Base',
        '4.2 km • Open 24 hours',
      ),
      (
        Icons.local_hospital_outlined,
        'Kodaikanal Govt. Hospital',
        '11.8 km • Emergency care available',
      ),
      (
        Icons.car_repair_outlined,
        'Hillside Tire & Brake Repair',
        '6.5 km • Towing & puncture support',
      ),
      (
        Icons.local_cafe_outlined,
        'Forest Checkpost & Rest Area',
        '8.0 km • Parking, water & restrooms',
      ),
    ];

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        children: [
          Text(
            'Nearby Services',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),
          ...services.map(
            (service) => ListTile(
              leading: Icon(service.$1,
                  color: Theme.of(context).colorScheme.primary),
              title: Text(service.$2,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(service.$3),
              trailing: const Icon(Icons.directions_outlined),
            ),
          ),
        ],
      ),
    );
  }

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
                  FilledButton.icon(
                    onPressed: onStartDrive,
                    icon: const Icon(Icons.navigation_outlined),
                    label: const Text('Start Drive Mode'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Quick Options',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _QuickActionCard(
                  icon: Icons.alt_route,
                  title: 'Hill Route Navigation',
                  subtitle: 'Ghats & hairpins',
                  color: colorScheme.primary,
                  onTap: onOpenRoutes,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _QuickActionCard(
                  icon: Icons.shield_outlined,
                  title: 'Road Safety Tips',
                  subtitle: 'Steep & fog guides',
                  color: colorScheme.tertiary,
                  onTap: () => _showSafetyTipsSheet(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _QuickActionCard(
                  icon: Icons.cloud_outlined,
                  title: 'Weather Alerts',
                  subtitle: 'Fog & rain updates',
                  color: colorScheme.secondary,
                  onTap: () => _showWeatherAlertsSheet(context),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _QuickActionCard(
                  icon: Icons.local_gas_station_outlined,
                  title: 'Nearby Services',
                  subtitle: 'Fuel, repair & help',
                  color: colorScheme.primary,
                  onTap: () => _showNearbyServicesSheet(context),
                ),
              ),
            ],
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
              leading: Icon(Icons.settings_suggest_outlined,
                  color: colorScheme.primary),
              title: const Text('Uphill Gear Advisor'),
              subtitle: const Text(
                  'Get gear recommendations for steep climbs & loads'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const UphillGearScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: Icon(Icons.checklist_rtl, color: colorScheme.primary),
              title: const Text('Pre-Trip Vehicle Checklist'),
              subtitle:
                  Text('$checklistCompleted of $checklistTotal checks completed'),
              trailing: const Icon(Icons.chevron_right),
              onTap: onOpenChecklist,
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

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: color.withValues(alpha: 0.14),
                foregroundColor: color,
                child: Icon(icon),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: textTheme.bodySmall,
              ),
            ],
          ),
        ),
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
