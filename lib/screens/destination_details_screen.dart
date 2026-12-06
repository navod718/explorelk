import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:explorelk/models/destination.dart';
import 'package:explorelk/viewmodels/my_places_viewmodel.dart';

class DestinationDetailsScreen extends StatelessWidget {
  const DestinationDetailsScreen({
    super.key,
    required this.destination,
  });

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isSaved = context
        .watch<MyPlacesViewModel>()
        .isDestinationSaved(destination.id);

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
                  Chip(
                    label: Text(destination.category),
                    backgroundColor: colorScheme.secondary,
                    labelStyle: TextStyle(
                      color: colorScheme.onSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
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
                      onPressed: isSaved
                          ? null
                          : () {
                              final saved = context
                                  .read<MyPlacesViewModel>()
                                  .saveFromDestination(destination);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    saved
                                        ? 'Saved to My Places'
                                        : 'Already saved in My Places',
                                  ),
                                ),
                              );
                            },
                      icon: Icon(
                        isSaved ? Icons.check : Icons.bookmark_add_outlined,
                      ),
                      label: Text(isSaved ? 'Saved' : 'Save Place'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}