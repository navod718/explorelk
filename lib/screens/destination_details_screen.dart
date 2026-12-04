import 'package:material_ui/material_ui.dart';

class DestinationDetailsScreen extends StatelessWidget {
  const DestinationDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Destination Details'),
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Destination Details\n(Foundation Placeholder)',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}