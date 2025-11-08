// Service minimal pour initialiser Firebase Cloud Messaging (FCM)
// Cette version enregistre le token FCM dans Firestore sous
// `users/<uid>.fcmToken` si un utilisateur est connecté.
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'auth_service.dart';

class FCMService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final AuthService _auth = AuthService();

  /// Initialise FCM: demande les permissions, récupère le token et le
  /// stocke en base pour l'utilisateur connecté. Écoute aussi les
  /// rafraîchissements de token.
  Future<void> init() async {
    // Demander la permission (iOS/macOS)
    await _messaging.requestPermission();

    // Récupérer le token (utile pour associer device -> user côté backend)
    try {
      final token = await _messaging.getToken();
      if (token != null) {
        // Sauvegarder le token dans Firestore si l'utilisateur est connecté
        final uid = _auth.currentUser?.uid;
        if (uid != null) {
          await _saveTokenForUser(uid, token);
        }
        // Log utile en développement
        // ignore: avoid_print
        print('FCM token: $token');
      }
    } catch (e) {
      // ignore: avoid_print
      print('Erreur lors de la récupération du token FCM: $e');
    }

    // Écoute les rafraîchissements du token et met à jour Firestore
    _messaging.onTokenRefresh.listen((newToken) async {
      final uid = _auth.currentUser?.uid;
      if (uid != null) {
        await _saveTokenForUser(uid, newToken);
      }
      // ignore: avoid_print
      print('FCM token refreshed: $newToken');
    });

    // Listener minimal pour messages en foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      // Ici on peut afficher une notification locale ou mettre à jour l'UI
      // ignore: avoid_print
      print('Message foreground: ${message.notification?.title}');
    });
  }

  // Sauvegarde le token FCM dans Firestore pour l'utilisateur donné.
  Future<void> _saveTokenForUser(String uid, String token) async {
    try {
      await _firestore.collection('users').doc(uid).set({'fcmToken': token}, SetOptions(merge: true));
    } catch (e) {
      // ignore: avoid_print
      print('Erreur lors de l\'enregistrement du token FCM en Firestore: $e');
    }
  }
}
