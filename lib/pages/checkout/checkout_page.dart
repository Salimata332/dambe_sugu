import 'package:flutter/material.dart';
import '../../services/mobile_money_service.dart';

// Page checkout et sélection du mode de paiement (Orange Money / Moov Money)
class CheckoutPage extends StatefulWidget {
  const CheckoutPage({Key? key}) : super(key: key);

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  String _payment = 'orange';
  final _phoneCtrl = TextEditingController();
  bool _loading = false;
  final MobileMoneyService _mm = MobileMoneyService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Paiement')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          TextField(controller: _phoneCtrl, decoration: const InputDecoration(labelText: 'Numéro Mobile Money')),
          const SizedBox(height: 12),
          // Utilisation de ChoiceChip pour éviter l'API Radio dépréciée
          Row(children: [
            Expanded(
              child: ChoiceChip(
                label: const Text('Orange Money'),
                selected: _payment == 'orange',
                onSelected: (sel) => setState(() {
                  if (sel) _payment = 'orange';
                }),
                selectedColor: const Color(0xFFE67E22),
                labelStyle: TextStyle(color: _payment == 'orange' ? Colors.white : Colors.black),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ChoiceChip(
                label: const Text('Moov Money'),
                selected: _payment == 'moov',
                onSelected: (sel) => setState(() {
                  if (sel) _payment = 'moov';
                }),
                selectedColor: const Color(0xFFE67E22),
                labelStyle: TextStyle(color: _payment == 'moov' ? Colors.white : Colors.black),
              ),
            ),
          ]),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _loading
                ? null
                : () async {
                    final phone = _phoneCtrl.text.trim();
                    if (phone.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Veuillez saisir un numéro Mobile Money')));
                      return;
                    }

                    // Montant simulé pour la démonstration (en FCFA).
                    // Dans l'app réelle, remplacez par le total du panier.
                    final amount = 1000;

                    setState(() => _loading = true);
                    try {
                      final res = await _mm.initPayment(phone, amount, type: _payment);
                      final success = res['success'] == true;
                      final message = res['message'] ?? (success ? 'Paiement initié' : 'Erreur paiement');
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
                      if (success) {
                        // Ici vous pouvez enregistrer la commande en Firestore et
                        // envoyer une notification au vendeur via FCM.
                        Navigator.of(context).pushReplacementNamed('/home');
                      }
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Erreur: $e')));
                    } finally {
                      if (mounted) setState(() => _loading = false);
                    }
                  },
            child: _loading ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Payer'))
        ]),
      ),
    );
  }
}
