// Service pour l'upload d'images sur Firebase Storage
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Upload d'un fichier et récupération de l'URL publique
  Future<String> uploadFile(File file, String path) async {
  final ref = _storage.ref().child(path);
  // Upload and retrieve URL
  await ref.putFile(file);
  final url = await ref.getDownloadURL();
  return url;
  }
}
