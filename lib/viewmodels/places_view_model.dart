import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:explorelk/data/destinations.dart';
import 'package:explorelk/models/saved_place.dart';
import 'package:explorelk/repositories/places_repository.dart';

class PlacesViewModel extends ChangeNotifier {
  PlacesViewModel() {
    unawaited(connect());
  }

  final PlacesRepository _repository = PlacesRepository();
  final Set<String> _pendingDestinationIds = {};
  List<SavedPlace> _places = [];
  StreamSubscription<PlacesSnapshot>? _subscription;

  bool _loading = false;
  bool _connected = false;
  bool _hasPendingSync = false;
  bool _disposed = false;
  String? _error;

  List<SavedPlace> get places => List.unmodifiable(_places);
  bool get isLoading => _loading;
  bool get isConnected => _connected;
  bool get hasPendingSync => _hasPendingSync;
  String? get error => _error;

  Future<void> connect() async {
    if (_loading || _disposed) return;

    _loading = true;
    _error = null;
    notifyListeners();

    final error = await _repository.connect();
    if (_disposed) return;

    if (error != null) {
      _loading = false;
      _connected = false;
      _error = error;
      notifyListeners();
      return;
    }

    _connected = true;
    unawaited(_subscription?.cancel());
    _subscription = null;

    _subscription = _repository.watchPlaces().listen(
      (snapshot) {
        if (_disposed) return;
        _places = snapshot.places;
        _hasPendingSync = snapshot.hasPendingWrites;
        _pendingDestinationIds.removeWhere(
          (id) => _places.any((place) => place.sourceDestinationId == id),
        );
        _loading = false;
        _error = null;
        notifyListeners();
      },
      onError: (Object _) {
        if (_disposed) return;
        _loading = false;
        _connected = false;
        _error = 'Could not load saved places. Tap Retry to reconnect.';
        notifyListeners();
      },
      onDone: () {
        if (_disposed) return;
        _loading = false;
        _connected = false;
        _error ??= 'Saved places stream closed. Tap Retry to reconnect.';
        notifyListeners();
      },
    );
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  bool isSaved(String destinationId) {
    return _pendingDestinationIds.contains(destinationId) ||
        _places.any((place) => place.sourceDestinationId == destinationId);
  }

  bool _runWrite(
    Future<void> Function() action,
    String failureMessage, {
    VoidCallback? onFailure,
  }) {
    if (!_connected) {
      _error = 'Cloud sync unavailable. Retry connection first.';
      notifyListeners();
      return false;
    }

    _error = null;
    unawaited(
      action().catchError((Object _) {
        if (_disposed) return;
        onFailure?.call();
        _error = failureMessage;
        notifyListeners();
      }),
    );
    return true;
  }

  bool addPlace({
    required String name,
    required String location,
    bool isVisited = false,
    String? sourceDestinationId,
  }) {
    final newPlace = SavedPlace(
      id: '',
      name: name.trim(),
      location: location.trim(),
      isVisited: isVisited,
      sourceDestinationId: sourceDestinationId,
      updatedAt: DateTime.now().toUtc(),
    );

    return _runWrite(
      () => _repository.addPlace(newPlace),
      'Failed to save place. Please try again.',
      onFailure: sourceDestinationId == null
          ? null
          : () => _pendingDestinationIds.remove(sourceDestinationId),
    );
  }

  bool updatePlace({
    required String id,
    required String name,
    required String location,
    required bool isVisited,
  }) {
    final index = _places.indexWhere((place) => place.id == id);
    if (index == -1) {
      _error = 'Place not found. It may have been deleted.';
      notifyListeners();
      return false;
    }

    final updated = _places[index].copyWith(
      name: name.trim(),
      location: location.trim(),
      isVisited: isVisited,
      updatedAt: DateTime.now().toUtc(),
    );

    return _runWrite(
      () => _repository.updatePlace(updated),
      'Failed to update place. Please try again.',
    );
  }

  void toggleVisited(String id) {
    final index = _places.indexWhere((place) => place.id == id);
    if (index == -1) return;

    final place = _places[index];
    updatePlace(
      id: place.id,
      name: place.name,
      location: place.location,
      isVisited: !place.isVisited,
    );
  }

  void deletePlace(String id) {
    _runWrite(
      () => _repository.deletePlace(id),
      'Failed to delete place. Please try again.',
    );
  }

  bool saveDestination(Destination destination) {
    if (!_connected || isSaved(destination.id)) {
      return false;
    }

    _pendingDestinationIds.add(destination.id);
    notifyListeners();

    return addPlace(
      name: destination.name,
      location: destination.location,
      sourceDestinationId: destination.id,
    );
  }

  @override
  void dispose() {
    _disposed = true;
    _subscription?.cancel();
    super.dispose();
  }
}
