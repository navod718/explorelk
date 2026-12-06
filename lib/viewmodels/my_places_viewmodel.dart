import 'package:material_ui/material_ui.dart';
import 'package:explorelk/models/destination.dart';
import 'package:explorelk/models/saved_place.dart';

class MyPlacesViewModel extends ChangeNotifier {
  // Temporary storage until Firebase is connected.
  final List<SavedPlace> _places = [];

  List<SavedPlace> get places => List.unmodifiable(_places);

  bool isDestinationSaved(String destinationId) {
    return _places.any(
      (place) => place.sourceDestinationId == destinationId,
    );
  }

  void addPlace({
    required String name,
    required String location,
    required String category,
    String notes = '',
    bool isVisited = false,
    String? sourceDestinationId,
  }) {
    final now = DateTime.now();

    final newPlace = SavedPlace(
      id: now.microsecondsSinceEpoch.toString(),
      name: name.trim(),
      location: location.trim(),
      category: category,
      notes: notes.trim(),
      isVisited: isVisited,
      sourceDestinationId: sourceDestinationId,
      createdAt: now,
      updatedAt: now,
    );

    _places.insert(0, newPlace);
    notifyListeners();
  }

  void updatePlace({
    required String id,
    required String name,
    required String location,
    required String category,
    required String notes,
    required bool isVisited,
  }) {
    final index = _places.indexWhere((place) => place.id == id);

    if (index == -1) return;

    _places[index] = _places[index].copyWith(
      name: name.trim(),
      location: location.trim(),
      category: category,
      notes: notes.trim(),
      isVisited: isVisited,
      updatedAt: DateTime.now(),
    );

    notifyListeners();
  }

  void toggleVisited(String id) {
    final index = _places.indexWhere((place) => place.id == id);

    if (index == -1) return;

    _places[index] = _places[index].copyWith(
      isVisited: !_places[index].isVisited,
      updatedAt: DateTime.now(),
    );

    notifyListeners();
  }

  void deletePlace(String id) {
    _places.removeWhere((place) => place.id == id);
    notifyListeners();
  }

  bool saveFromDestination(Destination destination) {
    if (isDestinationSaved(destination.id)) {
      return false;
    }

    addPlace(
      name: destination.name,
      location: destination.location,
      category: destination.category,
      notes: destination.description,
      sourceDestinationId: destination.id,
    );

    return true;
  }
}