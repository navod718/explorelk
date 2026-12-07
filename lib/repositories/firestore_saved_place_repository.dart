import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:explorelk/models/saved_place.dart';
import 'package:explorelk/repositories/saved_place_repository.dart';

class FirestoreSavedPlaceRepository implements SavedPlaceRepository {
  FirestoreSavedPlaceRepository({
    required this.uid,
    FirebaseFirestore? firestore,
  }) : _firestore = firestore ?? FirebaseFirestore.instance;

  final String uid;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _placesCollection =>
      _firestore.collection('users').doc(uid).collection('places');

  @override
  Stream<List<SavedPlace>> watchPlaces() {
    return _placesCollection
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => SavedPlace.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  @override
  Future<void> addPlace(SavedPlace place) {
    return _placesCollection.doc(place.id).set(place.toMap());
  }

  @override
  Future<void> updatePlace(SavedPlace place) {
    return _placesCollection.doc(place.id).update(place.toMap());
  }

  @override
  Future<void> deletePlace(String id) {
    return _placesCollection.doc(id).delete();
  }

  @override
  void dispose() {}
}
