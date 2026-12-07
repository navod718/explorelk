import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:explorelk/viewmodels/my_places_viewmodel.dart';

class TravelSummaryScreen extends StatelessWidget {
  const TravelSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final places = context.watch<MyPlacesViewModel>().places;
    final total = places.length;
    final visited = places.where((place) => place.isVisited).length;
    final remaining = total - visited;
    final progress = total == 0 ? 0.0 : visited / total;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Travel Summary'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Travel Progress',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: progress,
                      minHeight: 10,
                      borderRadius: BorderRadius.circular(8),
                      backgroundColor: colorScheme.secondary,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      total == 0
                          ? '0% completed'
                          : '${(progress * 100).round()}% completed ($visited of $total visited)',
                      style: textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            _SummaryTile(label: 'Total Saved Places', value: '$total'),
            const SizedBox(height: 8),
            _SummaryTile(label: 'Visited Places', value: '$visited'),
            const SizedBox(height: 8),
            _SummaryTile(label: 'Remaining Places', value: '$remaining'),
          ],
        ),
      ),
    );
  }
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: ListTile(
        title: Text(label, style: textTheme.bodyLarge),
        trailing: Text(
          value,
          style: textTheme.titleLarge?.copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
