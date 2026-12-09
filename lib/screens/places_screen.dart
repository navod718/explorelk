import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:explorelk/models/saved_place.dart';
import 'package:explorelk/screens/place_form_screen.dart';
import 'package:explorelk/screens/summary_screen.dart';
import 'package:explorelk/viewmodels/places_view_model.dart';

class PlacesScreen extends StatelessWidget {
  const PlacesScreen({super.key});

  Future<void> _confirmDelete(BuildContext context, SavedPlace place) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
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
      ),
    );

    if (confirmed == true && context.mounted) {
      context.read<PlacesViewModel>().deletePlace(place.id);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Deleting place...')),
      );
    }
  }

  Widget _buildBody(BuildContext context, PlacesViewModel viewModel) {
    final places = viewModel.places;

    if (viewModel.isLoading && places.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (places.isEmpty) {
      return Center(
        child: Text(
          viewModel.isConnected
              ? 'No saved places yet.\nTap Add Place to create one.'
              : 'Cloud sync unavailable.\nTap Retry above when connected.',
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.builder(
      itemCount: places.length,
      itemBuilder: (context, index) {
        final place = places[index];
        return Card(
          child: ListTile(
            leading: Checkbox(
              value: place.isVisited,
              onChanged: viewModel.isConnected
                  ? (_) => viewModel.toggleVisited(place.id)
                  : null,
            ),
            title: Text(place.name),
            subtitle: Text(
              place.hasPendingWrites
                  ? '${place.location} • Pending sync'
                  : place.location,
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: 'Edit',
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: viewModel.isConnected
                      ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PlaceFormScreen(place: place),
                            ),
                          );
                        }
                      : null,
                ),
                IconButton(
                  tooltip: 'Delete',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: viewModel.isConnected
                      ? () => _confirmDelete(context, place)
                      : null,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PlacesViewModel>();
    final error = viewModel.error;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: viewModel.isConnected
                      ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const PlaceFormScreen(),
                            ),
                          );
                        }
                      : null,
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
                        builder: (_) => const SummaryScreen(),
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
          if (error != null) ...[
            Card(
              color: colorScheme.errorContainer,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: colorScheme.onErrorContainer,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        error,
                        style: TextStyle(color: colorScheme.onErrorContainer),
                      ),
                    ),
                    TextButton(
                      onPressed: viewModel.isConnected
                          ? viewModel.clearError
                          : viewModel.connect,
                      child: Text(viewModel.isConnected ? 'Dismiss' : 'Retry'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          if (viewModel.hasPendingSync) ...[
            Card(
              color: colorScheme.secondaryContainer,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.cloud_upload_outlined,
                      size: 18,
                      color: colorScheme.onSecondaryContainer,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Pending offline sync — changes upload automatically.',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          Expanded(child: _buildBody(context, viewModel)),
        ],
      ),
    );
  }
}
