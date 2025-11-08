// Service d'authentification Firebase
// Fournit les méthodes de base pour inscription, connexion et déconnexion.

import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Inscription avec email et mot de passe
  Future<UserCredential> register(String email, String password) async {
    return await _auth.createUserWithEmailAndPassword(email: email, password: password);
  }

  // Connexion
  Future<UserCredential> login(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  // Déconnexion
  Future<void> logout() async {
    await _auth.signOut();
  }

  // Récupère l'utilisateur courant (ou null)
  User? get currentUser => _auth.currentUser;
}
