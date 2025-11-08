import 'package:flutter/material.dart';
import '../services/auth_service.dart';

// Controller pour gérer l'état d'authentification dans l'UI
class AuthController extends ChangeNotifier {
  final AuthService _service = AuthService();
  bool _loading = false;

  bool get loading => _loading;

  // Méthode pour se connecter
  Future<String?> login(String email, String password) async {
    try {
      _loading = true;
      notifyListeners();
      await _service.login(email, password);
      return null;
    } catch (e) {
      return e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<String?> register(String email, String password) async {
    try {
      _loading = true;
      notifyListeners();
      await _service.register(email, password);
      return null;
    } catch (e) {
      return e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _service.logout();
    notifyListeners();
  }
}
