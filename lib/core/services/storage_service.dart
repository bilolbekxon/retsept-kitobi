import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Upload avatar image
  Future<String> uploadAvatar(File imageFile) async {
    try {
      final userId = _auth.currentUser?.uid;
      if (userId == null) throw Exception('User not logged in');

      // Create a reference to the file location
      final ref = _storage.ref().child('avatars/$userId.jpg');

      // Upload the file
      final uploadTask = await ref.putFile(imageFile);

      // Get the download URL
      final downloadUrl = await uploadTask.ref.getDownloadURL();

      return downloadUrl;
    } catch (e) {
      throw Exception('Failed to upload avatar: $e');
    }
  }

  // Delete old avatar
  Future<void> deleteAvatar(String avatarUrl) async {
    try {
      if (avatarUrl.contains('firebase')) {
        final ref = _storage.refFromURL(avatarUrl);
        await ref.delete();
      }
    } catch (e) {
      // Avatar might not exist, that's okay
      print('Error deleting avatar: $e');
    }
  }
}
