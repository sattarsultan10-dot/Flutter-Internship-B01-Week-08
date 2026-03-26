import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';

class StorageServices {
  FirebaseStorage _storage = FirebaseStorage.instance;
  Future<String> uploadProfileImage(File file) async {
    final ref = _storage.ref().child("profileImage/${DateTime.now()}");
    await ref.putFile(file);
    return await ref.getDownloadURL();
  }
}
