import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class FirebaseService {
  FirebaseService([this._auth]);

  FirebaseAuth? _auth;
  String? _errorMessage;

  String? get uid => _auth?.currentUser?.uid;
  bool get isReady => uid != null;
  String? get errorMessage => _errorMessage;

  Future<bool> initialize({required FirebaseOptions options}) async {
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(options: options);
      }
      _auth ??= FirebaseAuth.instance;
      if (_auth!.currentUser == null) {
        await _auth!.signInAnonymously();
      }
      _errorMessage = null;
      return true;
    } on FirebaseAuthException catch (e) {
      debugPrint('FirebaseAuthException during init: ${e.code} - ${e.message}');
      _errorMessage = e.code == 'operation-not-allowed' ||
              e.code == 'admin-restricted-operation'
          ? 'Anonymous sign-in is not enabled in Firebase Authentication.'
          : 'Cloud sync unavailable. You can still browse destinations offline.';
      return false;
    } catch (e) {
      debugPrint('Firebase init error: $e');
      _errorMessage =
          'Cloud sync unavailable. You can still browse destinations offline.';
      return false;
    }
  }
}
