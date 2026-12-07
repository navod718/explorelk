import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:explorelk/models/saved_place.dart';
import 'package:explorelk/screens/add_edit_place_screen.dart';
import 'package:explorelk/screens/travel_summary_screen.dart';
import 'package:explorelk/viewmodels/my_places_viewmodel.dart';

class MyPlacesScreen extends StatelessWidget {
  const MyPlacesScreen({super.key});

  Future<void> _confirmDelete(
    BuildContext context,
    SavedPlace place,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Place'),
          content: Text('Delete "${place.name}" from My Places?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && context.mounted) {
      context.read<MyPlacesViewModel>().deletePlace(place.id);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Place deleted')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<MyPlacesViewModel>();
    final places = viewModel.places;
    final errorMessage = viewModel.errorMessage;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AddEditPlaceScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Add Place'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TravelSummaryScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.bar_chart),
                  label: const Text('Travel Summary'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (errorMessage != null) ...[
            Card(
              color: Theme.of(context).colorScheme.tertiary,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Theme.of(context).colorScheme.onTertiary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        errorMessage,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onTertiary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          Expanded(
            child: places.isEmpty
                ? const Center(
                    child: Text(
                      'No saved places yet.\nTap Add Place to create one.',
                      textAlign: TextAlign.center,
                    ),
                  )
                : ListView.builder(
                    itemCount: places.length,
                    itemBuilder: (context, index) {
                      final place = places[index];
                      return Card(
                        child: ListTile(
                          leading: Checkbox(
                            value: place.isVisited,
                            onChanged: (_) {
                              context
                                  .read<MyPlacesViewModel>()
                                  .toggleVisited(place.id);
                            },
                          ),
                          title: Text(place.name),
                          subtitle: Text(
                            place.notes.isEmpty
                                ? '${place.location} • ${place.category}'
                                : '${place.location} • ${place.category}\n${place.notes}',
                          ),
                          isThreeLine: place.notes.isNotEmpty,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: 'Edit',
                                icon: const Icon(Icons.edit_outlined),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          AddEditPlaceScreen(place: place),
                                    ),
                                  );
                                },
                              ),
                              IconButton(
                                tooltip: 'Delete',
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () =>
                                    _confirmDelete(context, place),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}