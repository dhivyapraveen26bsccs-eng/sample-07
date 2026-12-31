import 'package:material_ui/material_ui.dart';

import '../models/ghat_route.dart';
import 'route_detail_screen.dart';

class RoutesScreen extends StatefulWidget {
  const RoutesScreen({super.key});

  @override
  State<RoutesScreen> createState() => _RoutesScreenState();
}

class _RoutesScreenState extends State<RoutesScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = sampleGhatRoutes.where((route) {
      final q = _query.trim().toLowerCase();
      if (q.isEmpty) return true;
      return route.name.toLowerCase().contains(q) ||
          route.region.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Ghat Routes')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: SearchBar(
              hintText: 'Search hill road or ghat section',
              leading: const Icon(Icons.search),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(child: Text('No matching ghat routes found.'))
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final route = filtered[index];
                      return _RouteCard(
                        route: route,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => RouteDetailScreen(route: route),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _RouteCard extends StatelessWidget {
  const _RouteCard({required this.route, required this.onTap});

  final GhatRoute route;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final difficultyLabel = switch (route.difficulty) {
      Difficulty.easy => 'Easy',
      Difficulty.moderate => 'Moderate',
      Difficulty.steep => 'Steep',
    };

    final difficultyColor = switch (route.difficulty) {
      Difficulty.easy => colorScheme.primary,
      Difficulty.moderate => colorScheme.secondary,
      Difficulty.steep => colorScheme.error,
    };

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      route.name,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Icon(Icons.offline_pin_outlined, size: 20),
                ],
              ),
              const SizedBox(height: 4),
              Text(route.region, style: textTheme.bodySmall),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(
                    label: Text(difficultyLabel),
                    labelStyle: TextStyle(color: difficultyColor),
                    visualDensity: VisualDensity.compact,
                  ),
                  Chip(
                    label: Text('${route.distanceKm} km'),
                    visualDensity: VisualDensity.compact,
                  ),
                  Chip(
                    label: Text('${route.hairpinCount} Hairpins'),
                    visualDensity: VisualDensity.compact,
                  ),
                  Chip(
                    label: Text('Max ${route.maxGradientPercent}% Grade'),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
