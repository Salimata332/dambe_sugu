import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/auth_controller.dart';

// Page de connexion basique (email / mot de passe)
class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthController>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Connexion')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          TextField(controller: _emailCtrl, decoration: const InputDecoration(labelText: 'Email')),
          TextField(controller: _passCtrl, decoration: const InputDecoration(labelText: 'Mot de passe'), obscureText: true),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: auth.loading
                ? null
                : () async {
                    final err = await auth.login(_emailCtrl.text.trim(), _passCtrl.text.trim());
                    if (err == null) {
                      Navigator.of(context).pushReplacementNamed('/home');
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
                    }
                  },
            child: auth.loading ? const CircularProgressIndicator() : const Text('Se connecter'),
          ),
          TextButton(onPressed: () => Navigator.of(context).pushNamed('/register'), child: const Text('Créer un compte'))
        ]),
      ),
    );
  }
}
