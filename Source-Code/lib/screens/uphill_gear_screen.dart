import 'package:material_ui/material_ui.dart';

import '../utils/uphill_gear_advisor.dart';

class UphillGearScreen extends StatefulWidget {
  const UphillGearScreen({super.key});

  @override
  State<UphillGearScreen> createState() => _UphillGearScreenState();
}

class _UphillGearScreenState extends State<UphillGearScreen> {
  double _slopePercent = 11;
  double _speedKmh = 25;
  VehicleLoad _load = VehicleLoad.moderate;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final recommendation = UphillGearAdvisor.recommend(
      slopePercent: _slopePercent,
      speedKmh: _speedKmh,
      load: _load,
    );

    final bannerBg = recommendation.isCritical
        ? colorScheme.errorContainer
        : colorScheme.primaryContainer;
    final bannerFg = recommendation.isCritical
        ? colorScheme.onErrorContainer
        : colorScheme.onPrimaryContainer;

    return Scaffold(
      appBar: AppBar(title: const Text('Uphill Gear Advisor')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: bannerBg,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                Text(
                  'Recommended Gear',
                  style: textTheme.labelLarge?.copyWith(color: bannerFg),
                ),
                const SizedBox(height: 8),
                Text(
                  recommendation.gear,
                  style: textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: bannerFg,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Safe Speed: ${recommendation.safeSpeedRange}',
                  style: textTheme.titleMedium?.copyWith(color: bannerFg),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Road Gradient (Slope)',
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${_slopePercent.round()}%',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: _slopePercent,
                    min: 2,
                    max: 20,
                    divisions: 18,
                    label: '${_slopePercent.round()}%',
                    onChanged: (value) => setState(() => _slopePercent = value),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Current Speed',
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${_speedKmh.round()} km/h',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: _speedKmh,
                    min: 5,
                    max: 60,
                    divisions: 11,
                    label: '${_speedKmh.round()} km/h',
                    onChanged: (value) => setState(() => _speedKmh = value),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Vehicle Load',
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SegmentedButton<VehicleLoad>(
                    segments: const [
                      ButtonSegment(
                        value: VehicleLoad.light,
                        label: Text('Light'),
                      ),
                      ButtonSegment(
                        value: VehicleLoad.moderate,
                        label: Text('Moderate'),
                      ),
                      ButtonSegment(
                        value: VehicleLoad.heavy,
                        label: Text('Heavy'),
                      ),
                    ],
                    selected: {_load},
                    onSelectionChanged: (selection) {
                      setState(() => _load = selection.first);
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: Icon(Icons.speed, color: colorScheme.primary),
              title: const Text('Torque & Throttle Tip'),
              subtitle: Text(recommendation.rpmTip),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: Icon(
                Icons.shield_outlined,
                color: recommendation.isCritical
                    ? colorScheme.error
                    : colorScheme.secondary,
              ),
              title: const Text('Uphill Safety Note'),
              subtitle: Text(recommendation.safetyNote),
            ),
          ),
        ],
      ),
    );
  }
}
