import 'package:flutter/material.dart';

// Page profil : photo, nom, bio, historique
class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
          const SizedBox(height: 12),
          const Text('Nom de l\'utilisateur', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Bio courte présentant le vendeur / client'),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: () => Navigator.of(context).pushReplacementNamed('/login'), child: const Text('Se déconnecter'))
        ]),
      ),
    );
  }
}
