import 'package:material_ui/material_ui.dart';
import 'package:explorelk/screens/destination_details_screen.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Explore Destinations\n(Foundation Placeholder)',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const DestinationDetailsScreen(),
                  ),
                );
              },
              child: const Text('Preview Destination Details'),
            ),
          ],
        ),
      ),
    );
  }
}