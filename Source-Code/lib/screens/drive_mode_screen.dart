import 'package:material_ui/material_ui.dart';

import '../models/ghat_route.dart';

class DriveModeScreen extends StatefulWidget {
  const DriveModeScreen({super.key, required this.route});

  final GhatRoute route;

  @override
  State<DriveModeScreen> createState() => _DriveModeScreenState();
}

class _DriveModeScreenState extends State<DriveModeScreen> {
  int _hazardIndex = 0;
  bool _voiceMuted = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final hazard = widget.route.hazards[_hazardIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Drive Mode HUD'),
        actions: [
          IconButton(
            tooltip: _voiceMuted ? 'Unmute Voice Alerts' : 'Mute Voice Alerts',
            onPressed: () => setState(() => _voiceMuted = !_voiceMuted),
            icon: Icon(_voiceMuted ? Icons.volume_off : Icons.volume_up),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.route.name,
                textAlign: TextAlign.center,
                style: textTheme.labelLarge,
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: hazard.isHairpin
                      ? colorScheme.errorContainer
                      : colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    Icon(
                      hazard.isHairpin
                          ? Icons.turn_sharp_left
                          : hazard.isDescent
                              ? Icons.trending_down
                              : Icons.foggy,
                      size: 56,
                      color: hazard.isHairpin
                          ? colorScheme.onErrorContainer
                          : colorScheme.onSecondaryContainer,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      hazard.title,
                      textAlign: TextAlign.center,
                      style: textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: hazard.isHairpin
                            ? colorScheme.onErrorContainer
                            : colorScheme.onSecondaryContainer,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'In ${hazard.distanceMeters} m • ${hazard.instruction}',
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(
                        color: hazard.isHairpin
                            ? colorScheme.onErrorContainer
                            : colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Safe Speed', style: textTheme.labelLarge),
                              const SizedBox(height: 8),
                              Text(
                                '${hazard.recommendedSpeedKmh}',
                                style: textTheme.displayLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text('km/h'),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Suggested Gear', style: textTheme.labelLarge),
                              const SizedBox(height: 8),
                              Text(
                                hazard.recommendedGear,
                                textAlign: TextAlign.center,
                                style: textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: colorScheme.primary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                hazard.isDescent
                                    ? 'Engine Braking'
                                    : 'Steady Control',
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () {
                      setState(() {
                        _hazardIndex =
                            (_hazardIndex + 1) % widget.route.hazards.length;
                      });
                    },
                    icon: const Icon(Icons.skip_next),
                    label: const Text('Next Hazard Preview'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Hazard logged locally for offline review.'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.report_problem_outlined),
                    label: const Text('Log Hazard'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              FilledButton.tonalIcon(
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(54),
                ),
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.stop_circle_outlined),
                label: const Text('End Drive Mode'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
