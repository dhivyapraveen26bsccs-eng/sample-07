import 'package:material_ui/material_ui.dart';

import '../models/checklist_item.dart';

class ChecklistScreen extends StatelessWidget {
  const ChecklistScreen({
    super.key,
    required this.checkedIds,
    required this.onToggle,
    required this.onReset,
  });

  final Set<String> checkedIds;
  final ValueChanged<String> onToggle;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final total = defaultChecklistItems.length;
    final completed = checkedIds.length;
    final progress = total == 0 ? 0.0 : completed / total;

    final categories = defaultChecklistItems
        .map((e) => e.category)
        .toSet()
        .toList(growable: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pre-Trip Checklist'),
        actions: [
          IconButton(
            tooltip: 'Reset Checklist',
            onPressed: onReset,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: completed == total
                ? colorScheme.primaryContainer
                : colorScheme.surfaceContainerHighest,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        completed == total
                            ? 'Ready for the Ghat!'
                            : 'Vehicle Readiness',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(
                        '$completed / $total',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...categories.map((category) {
            final items = defaultChecklistItems
                .where((item) => item.category == category)
                .toList();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    category,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.primary,
                        ),
                  ),
                ),
                Card(
                  child: Column(
                    children: items.map((item) {
                      final isChecked = checkedIds.contains(item.id);
                      return CheckboxListTile(
                        value: isChecked,
                        onChanged: (_) => onToggle(item.id),
                        title: Text(item.title),
                        subtitle: Text(item.subtitle),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            );
          }),
        ],
      ),
    );
  }
}
