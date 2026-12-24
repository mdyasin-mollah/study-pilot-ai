import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseServices {
  FirebaseServices._();
  static bool initialized = false;
  static FirebaseAuth get auth => FirebaseAuth.instance;
  static FirebaseFirestore get firestore => FirebaseFirestore.instance;
  static FirebaseStorage get storage => FirebaseStorage.instance;

  static Future<UserCredential> register(String email, String password) async {
    final result = await auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    await _saveProfile(result.user);
    return result;
  }

  static Future<UserCredential> signIn(String email, String password) async {
    final result = await auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    await _saveProfile(result.user);
    return result;
  }

  static bool _googleInitialized = false;
  static Future<UserCredential> signInWithGoogle() async {
    if (!_googleInitialized) {
      await GoogleSignIn.instance.initialize();
      _googleInitialized = true;
    }
    final account = await GoogleSignIn.instance.authenticate();
    final token = account.authentication.idToken;
    if (token == null) {
      throw FirebaseAuthException(
        code: 'missing-google-id-token',
        message: 'Google sign-in did not return an ID token.',
      );
    }
    final credential = GoogleAuthProvider.credential(idToken: token);
    final result = await auth.signInWithCredential(credential);
    await _saveProfile(result.user);
    return result;
  }

  static Future<void> sendPasswordReset(String email) =>
      auth.sendPasswordResetEmail(email: email.trim());

  static Future<void> signOut() async {
    if (_googleInitialized) await GoogleSignIn.instance.signOut();
    await auth.signOut();
  }

  static Future<void> _saveProfile(User? user) async {
    if (user == null) return;
    try {
      await firestore.collection('users').doc(user.uid).set({
      'uid': user.uid,
      'email': user.email,
      'displayName': user.displayName,
      'photoUrl': user.photoURL,
      'lastSeenAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } on FirebaseException catch (error) {
      // Authentication must not be rolled back because Firestore has not yet
      // been created/enabled in the Firebase Console.
      debugPrint('Firebase profile sync unavailable: ${error.code}');
    }
  }

  static Future<TaskSnapshot> uploadUserFile({
    required String uid,
    required String path,
    required String localFilePath,
  }) => storage.ref('users/$uid/$path').putFile(File(localFilePath));

  static Future<TaskSnapshot> uploadUserBytes({
    required String uid,
    required String path,
    required List<int> bytes,
    required String contentType,
  }) => storage.ref('users/$uid/$path').putData(
        Uint8List.fromList(bytes),
        SettableMetadata(contentType: contentType),
      );
}
