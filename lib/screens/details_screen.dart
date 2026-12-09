import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:explorelk/data/destinations.dart';
import 'package:explorelk/viewmodels/places_view_model.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({
    super.key,
    required this.destination,
  });

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final viewModel = context.watch<PlacesViewModel>();
    final isSaved = viewModel.isSaved(destination.id);
    final isConnected = viewModel.isConnected;
    final error = viewModel.error;

    return Scaffold(
      appBar: AppBar(
        title: Text(destination.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              destination.imageAsset,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    destination.name,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 18,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        destination.location,
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    destination.description,
                    style: textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: (!isConnected || isSaved)
                          ? null
                          : () {
                              final started = context
                                  .read<PlacesViewModel>()
                                  .saveDestination(destination);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    started
                                        ? 'Saving to My Places...'
                                        : 'Already saved in My Places',
                                  ),
                                ),
                              );
                            },
                      icon: Icon(
                        isSaved ? Icons.check : Icons.bookmark_add_outlined,
                      ),
                      label: Text(
                        !isConnected
                            ? 'Connect to Save'
                            : isSaved
                                ? 'Saved'
                                : 'Save Place',
                      ),
                    ),
                  ),
                  if (!isConnected) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Connect to the internet once to enable saving places.',
                      style: textTheme.bodySmall,
                    ),
                  ],
                  if (error != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      error,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.error,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
