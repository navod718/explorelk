import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:explorelk/firebase_options.dart';
import 'package:explorelk/models/saved_place.dart';

class PlacesSnapshot {
  const PlacesSnapshot(this.places, {this.hasPendingWrites = false});

  final List<SavedPlace> places;
  final bool hasPendingWrites;
}

class PlacesRepository {
  String? _uid;

  CollectionReference<Map<String, dynamic>>? get _collection {
    final uid = _uid;
    if (uid == null) return null;
    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('places');
  }

  CollectionReference<Map<String, dynamic>> get _requireCollection {
    final collection = _collection;
    if (collection == null) {
      throw StateError('Cloud sync is not connected.');
    }
    return collection;
  }

  Future<String?> connect() async {
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
      }
      final auth = FirebaseAuth.instance;
      if (auth.currentUser == null) {
        await auth.signInAnonymously();
      }
      if (auth.currentUser == null) {
        return 'Cloud sync unavailable. Browse destinations offline or retry.';
      }
      _uid = auth.currentUser!.uid;
      return null;
    } on FirebaseAuthException catch (e) {
      debugPrint('FirebaseAuthException during connect: ${e.code}');
      return e.code == 'operation-not-allowed' ||
              e.code == 'admin-restricted-operation'
          ? 'Anonymous sign-in is disabled in Firebase Authentication.'
          : 'Cloud sync unavailable. Browse destinations offline or retry.';
    } catch (e) {
      debugPrint('Firebase connect error: $e');
      return 'Cloud sync unavailable. Browse destinations offline or retry.';
    }
  }

  Stream<PlacesSnapshot> watchPlaces() {
    final collection = _collection;
    if (collection == null) {
      return const Stream<PlacesSnapshot>.empty();
    }
    return collection
        .orderBy('updatedAt', descending: true)
        .snapshots(includeMetadataChanges: true)
        .map((snapshot) {
      final places = snapshot.docs
          .map(
            (doc) => SavedPlace.fromMap(
              doc.data(),
              doc.id,
              hasPendingWrites: doc.metadata.hasPendingWrites,
            ),
          )
          .toList();
      return PlacesSnapshot(
        places,
        hasPendingWrites: snapshot.metadata.hasPendingWrites,
      );
    });
  }

  Future<void> addPlace(SavedPlace place) async =>
      _requireCollection.add(place.toMap());

  Future<void> updatePlace(SavedPlace place) async =>
      _requireCollection.doc(place.id).update(place.toMap());

  Future<void> deletePlace(String id) async =>
      _requireCollection.doc(id).delete();
}
