import 'package:material_ui/material_ui.dart';

import '../models/ghat_route.dart';
import 'drive_mode_screen.dart';

class RouteDetailScreen extends StatelessWidget {
  const RouteDetailScreen({super.key, required this.route});

  final GhatRoute route;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(route.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: colorScheme.secondaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.warning_amber_rounded,
                      color: colorScheme.onSecondaryContainer),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      route.weatherAdvisory,
                      style: TextStyle(color: colorScheme.onSecondaryContainer),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _MiniInfo(
                  label: 'Distance',
                  value: '${route.distanceKm} km',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _MiniInfo(
                  label: 'Hairpins',
                  value: '${route.hairpinCount}',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _MiniInfo(
                  label: 'Peak',
                  value: '${route.maxElevationM} m',
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Upcoming Hazard Alerts',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...route.hazards.map(
            (hazard) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Icon(
                  hazard.isHairpin
                      ? Icons.turn_sharp_left
                      : hazard.isDescent
                          ? Icons.trending_down
                          : Icons.foggy,
                  color: hazard.isHairpin
                      ? colorScheme.error
                      : colorScheme.secondary,
                ),
                title: Text(hazard.title),
                subtitle: Text(hazard.instruction),
                trailing: Text(
                  '${hazard.recommendedSpeedKmh} km/h',
                  style: textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Key Landmarks & Safe Stops',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: route.landmarks
                  .map(
                    (spot) => ListTile(
                      leading: const Icon(Icons.location_on_outlined),
                      title: Text(spot),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(54),
            ),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => DriveModeScreen(route: route),
                ),
              );
            },
            icon: const Icon(Icons.navigation),
            label: const Text('Start Hands-Free Drive Mode'),
          ),
        ],
      ),
    );
  }
}

class _MiniInfo extends StatelessWidget {
  const _MiniInfo({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        child: Column(
          children: [
            Text(label, style: textTheme.labelMedium),
            const SizedBox(height: 4),
            Text(
              value,
              style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
