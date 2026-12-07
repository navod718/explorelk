import 'dart:async';
import 'package:explorelk/models/saved_place.dart';

abstract class SavedPlaceRepository {
  Stream<List<SavedPlace>> watchPlaces();
  Future<void> addPlace(SavedPlace place);
  Future<void> updatePlace(SavedPlace place);
  Future<void> deletePlace(String id);
  void dispose() {}
}

class InMemorySavedPlaceRepository implements SavedPlaceRepository {
  final List<SavedPlace> _places = [];
  final StreamController<List<SavedPlace>> _controller =
      StreamController<List<SavedPlace>>.broadcast();

  @override
  Stream<List<SavedPlace>> watchPlaces() => _controller.stream;

  @override
  Future<void> addPlace(SavedPlace place) async {
    _places.insert(0, place);
    _controller.add(List.unmodifiable(_places));
  }

  @override
  Future<void> updatePlace(SavedPlace place) async {
    final index = _places.indexWhere((item) => item.id == place.id);
    if (index != -1) {
      _places[index] = place;
      _controller.add(List.unmodifiable(_places));
    }
  }

  @override
  Future<void> deletePlace(String id) async {
    _places.removeWhere((item) => item.id == id);
    _controller.add(List.unmodifiable(_places));
  }

  @override
  void dispose() {
    _controller.close();
  }
}
