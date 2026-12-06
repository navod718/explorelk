import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:explorelk/data/destinations_data.dart';
import 'package:explorelk/models/saved_place.dart';
import 'package:explorelk/viewmodels/my_places_viewmodel.dart';

class AddEditPlaceScreen extends StatefulWidget {
  const AddEditPlaceScreen({super.key, this.place});

  final SavedPlace? place;

  @override
  State<AddEditPlaceScreen> createState() => _AddEditPlaceScreenState();
}

class _AddEditPlaceScreenState extends State<AddEditPlaceScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _locationController;
  late final TextEditingController _notesController;

  late String _selectedCategory;
  late bool _isVisited;

  bool get _isEditing => widget.place != null;

  List<String> get _categories =>
      destinationCategories.where((category) => category != 'All').toList();

  @override
  void initState() {
    super.initState();
    final place = widget.place;
    _nameController = TextEditingController(text: place?.name ?? '');
    _locationController = TextEditingController(text: place?.location ?? '');
    _notesController = TextEditingController(text: place?.notes ?? '');
    _selectedCategory = place?.category ?? _categories.first;
    _isVisited = place?.isVisited ?? false;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _savePlace() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final viewModel = context.read<MyPlacesViewModel>();

    if (_isEditing) {
      viewModel.updatePlace(
        id: widget.place!.id,
        name: _nameController.text,
        location: _locationController.text,
        category: _selectedCategory,
        notes: _notesController.text,
        isVisited: _isVisited,
      );
    } else {
      viewModel.addPlace(
        name: _nameController.text,
        location: _locationController.text,
        category: _selectedCategory,
        notes: _notesController.text,
        isVisited: _isVisited,
      );
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isEditing ? 'Place updated' : 'Place added'),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Place' : 'Add Place'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Place Name *',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a place name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: 'Location *',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a location';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                items: _categories.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedCategory = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notesController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Notes (Optional)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Visited'),
                value: _isVisited,
                onChanged: (value) {
                  setState(() {
                    _isVisited = value ?? false;
                  });
                },
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _savePlace,
                child: const Text('Save Place'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}