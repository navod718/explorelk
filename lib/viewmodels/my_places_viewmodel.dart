import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:explorelk/models/destination.dart';
import 'package:explorelk/models/saved_place.dart';
import 'package:explorelk/repositories/saved_place_repository.dart';

class MyPlacesViewModel extends ChangeNotifier {
  MyPlacesViewModel({
    SavedPlaceRepository? repository,
    String? initialError,
  })  : _repository = repository ?? InMemorySavedPlaceRepository(),
        _errorMessage = initialError {
    _subscription = _repository.watchPlaces().listen(
      (places) {
        _places
          ..clear()
          ..addAll(places);
        _isLoading = false;
        _errorMessage = null;
        notifyListeners();
      },
      onError: (Object error) {
        _isLoading = false;
        _errorMessage = 'Could not load saved places.';
        notifyListeners();
      },
    );
  }

  final SavedPlaceRepository _repository;
  final List<SavedPlace> _places = [];
  StreamSubscription<List<SavedPlace>>? _subscription;

  bool _isLoading = false;
  String? _errorMessage;

  List<SavedPlace> get places => List.unmodifiable(_places);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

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
    _errorMessage = null;
    notifyListeners();

    unawaited(
      _repository.addPlace(newPlace).catchError((Object _) {
        _errorMessage = 'Failed to save place. Please try again.';
        notifyListeners();
      }),
    );
  }

  void updatePlace({
    required String id,
    required String name,
    required String location,
    required String category,
    String notes = '',
    required bool isVisited,
  }) {
    final index = _places.indexWhere((place) => place.id == id);
    if (index == -1) return;

    final updated = _places[index].copyWith(
      name: name.trim(),
      location: location.trim(),
      category: category,
      notes: notes.trim(),
      isVisited: isVisited,
      updatedAt: DateTime.now(),
    );

    _places[index] = updated;
    _errorMessage = null;
    notifyListeners();

    unawaited(
      _repository.updatePlace(updated).catchError((Object _) {
        _errorMessage = 'Failed to update place. Please try again.';
        notifyListeners();
      }),
    );
  }

  void toggleVisited(String id) {
    final index = _places.indexWhere((place) => place.id == id);
    if (index == -1) return;

    final updated = _places[index].copyWith(
      isVisited: !_places[index].isVisited,
      updatedAt: DateTime.now(),
    );

    _places[index] = updated;
    _errorMessage = null;
    notifyListeners();

    unawaited(
      _repository.updatePlace(updated).catchError((Object _) {
        _errorMessage = 'Failed to update visited status.';
        notifyListeners();
      }),
    );
  }

  void deletePlace(String id) {
    _places.removeWhere((place) => place.id == id);
    _errorMessage = null;
    notifyListeners();

    unawaited(
      _repository.deletePlace(id).catchError((Object _) {
        _errorMessage = 'Failed to delete place.';
        notifyListeners();
      }),
    );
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

  @override
  void dispose() {
    _subscription?.cancel();
    _repository.dispose();
    super.dispose();
  }
}
