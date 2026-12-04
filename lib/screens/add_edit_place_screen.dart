import 'package:material_ui/material_ui.dart';

class AddEditPlaceScreen extends StatelessWidget {
  const AddEditPlaceScreen({super.key, this.isEditing = false});

  final bool isEditing;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Place' : 'Add Place'),
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Add / Edit Place\n(Foundation Placeholder)',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}