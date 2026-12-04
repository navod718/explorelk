import 'package:material_ui/material_ui.dart';

class TravelSummaryScreen extends StatelessWidget {
  const TravelSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Travel Summary'),
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Travel Summary\n(Foundation Placeholder)',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}