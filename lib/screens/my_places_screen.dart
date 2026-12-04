import 'package:material_ui/material_ui.dart';
import 'package:explorelk/screens/add_edit_place_screen.dart';
import 'package:explorelk/screens/travel_summary_screen.dart';

class MyPlacesScreen extends StatelessWidget {
  const MyPlacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'My Places\n(Foundation Placeholder)',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AddEditPlaceScreen(),
                  ),
                );
              },
              child: const Text('Preview Add Place'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TravelSummaryScreen(),
                  ),
                );
              },
              child: const Text('Preview Travel Summary'),
            ),
          ],
        ),
      ),
    );
  }
}