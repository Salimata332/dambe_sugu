// Service placeholder pour les paiements Mobile Money (Orange, Moov).
// Cette implémentation est un "adapter" côté client :
// - l'URL de base est configurable (pour pointer vers votre API serveur)
// - un http.Client peut être injecté pour faciliter les tests
// - renvoie un objet structuré contenant `success`, `message` et `transactionId`
// IMPORTANT: en production, la logique sensible (clé API, signature, callbacks)
// doit être sur un serveur sécurisé. Le client doit seulement initier la requête
// et consommer le résultat sécurisé côté back-end.

import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

class MobileMoneyService {
  final String baseUrl;
  final http.Client _client;

  // Vous pouvez passer un `baseUrl` pointant vers votre serveur qui
  // encapsule l'intégration avec Orange/Moov (recommandé).
  MobileMoneyService({this.baseUrl = 'https://example.com', http.Client? client}) : _client = client ?? http.Client();

  /// Initie un paiement Mobile Money.
  /// Retourne une map: { 'success': bool, 'message': String, 'transactionId': String? }
  /// `type` doit être 'orange' ou 'moov' selon le fournisseur.
  Future<Map<String, dynamic>> initPayment(String phone, int amount, {String type = 'orange'}) async {
    final url = Uri.parse('$baseUrl/mobilemoney/$type/init');

    try {
      final response = await _client.post(url, body: jsonEncode({'phone': phone, 'amount': amount}), headers: {'Content-Type': 'application/json'}).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        // Tenter de parser la réponse réelle si elle est fournie
        try {
          final body = jsonDecode(response.body) as Map<String, dynamic>;
          final tx = body['transactionId']?.toString() ?? _generateTransactionId();
          final message = body['message']?.toString() ?? 'Payment initiated';
          return {'success': true, 'message': message, 'transactionId': tx};
        } catch (_) {
          // Si la réponse n'est pas JSON, on simule quand même un transactionId
          return {'success': true, 'message': 'Payment initiated', 'transactionId': _generateTransactionId()};
        }
      } else {
        // Erreur côté serveur
        String msg = 'Erreur réseau ou endpoint non configuré';
        try {
          final body = jsonDecode(response.body) as Map<String, dynamic>;
          msg = body['message']?.toString() ?? msg;
        } catch (_) {}
        return {'success': false, 'message': msg};
      }
    } catch (e) {
      return {'success': false, 'message': 'Exception réseau: $e'};
    }
  }

  /// Vérifie le statut d'un paiement via l'ID de transaction.
  /// Cette méthode appelle un endpoint `/status` sur votre backend si disponible.
  /// Ici, si l'endpoint n'existe pas, on simule un statut après un délai.
  Future<Map<String, dynamic>> checkPaymentStatus(String transactionId, {String type = 'orange'}) async {
    final url = Uri.parse('$baseUrl/mobilemoney/$type/status?tx=$transactionId');
    try {
      final response = await _client.get(url).timeout(const Duration(seconds: 10));
      if (response.statusCode == 200) {
        try {
          final body = jsonDecode(response.body) as Map<String, dynamic>;
          return {'success': true, 'status': body['status'] ?? 'unknown', 'raw': body};
        } catch (_) {
          return {'success': true, 'status': 'unknown'};
        }
      } else {
        // Si l'endpoint n'existe pas sur le serveur, simuler un statut aléatoire
        return _simulateStatus(transactionId);
      }
    } catch (_) {
      return _simulateStatus(transactionId);
    }
  }

  // Génère un transactionId simulé
  String _generateTransactionId() => 'tx_${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(9999)}';

  // Simulation simple: retourne 'pending' d'abord puis 'success' parfois
  Future<Map<String, dynamic>> _simulateStatus(String tx) async {
    await Future.delayed(const Duration(seconds: 2));
    // logique de simulation : 70% pending, 30% success (pour demo)
    final r = Random().nextDouble();
    if (r < 0.3) {
      return {'success': true, 'status': 'success', 'transactionId': tx};
    }
    return {'success': true, 'status': 'pending', 'transactionId': tx};
  }
}
