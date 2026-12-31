import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class SosScreen extends StatelessWidget {
  const SosScreen({super.key});

  static const String _sampleCoords = '10.2381° N, 77.4892° E • Elev 1,420 m';

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency SOS')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: colorScheme.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.sos_rounded,
                    size: 48,
                    color: colorScheme.onErrorContainer,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Need Urgent Help?',
                    textAlign: TextAlign.center,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onErrorContainer,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Dial 112 (National Emergency) or Highway Patrol.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: colorScheme.onErrorContainer),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: colorScheme.error,
                      foregroundColor: colorScheme.onError,
                      minimumSize: const Size.fromHeight(50),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Emergency dialer shortcut: 112'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.call),
                    label: const Text('Call Emergency (112)'),
                  ),
                ],
              ),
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
                    children: [
                      Icon(Icons.location_on, color: colorScheme.primary),
                      const SizedBox(width: 8),
                      Text(
                        'Last Known GPS Coordinates',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const SelectableText(
                    _sampleCoords,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Works offline — copy and send via SMS when a weak signal appears.',
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () {
                      Clipboard.setData(
                        const ClipboardData(
                          text:
                              'HillDriveGuide SOS: Need assistance at $_sampleCoords',
                        ),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Offline SOS coordinates copied.'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.copy),
                    label: const Text('Copy Offline SMS Message'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Important Hill Contacts',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.local_police_outlined),
                  title: Text('National Emergency / Police'),
                  subtitle: Text('112 / 100'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.local_hospital_outlined),
                  title: Text('Ambulance Service'),
                  subtitle: Text('108'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.car_repair_outlined),
                  title: Text('Highway Patrol / Breakdown'),
                  subtitle: Text('1033'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
