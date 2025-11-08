# Dambe Sugu

Marketplace malienne (squelette Flutter + Firebase)

Ce projet est une base pour l'application mobile "Dambe Sugu" — marketplace de vêtements traditionnels et modernes.

Points importants:
- Architecture: MVC légère (models, services, controllers, pages)
- Firebase: Auth, Firestore, Storage, Messaging (FCM)
- Paiement Mobile Money: `MobileMoneyService` avec méthodes placeholders pour appeler vos endpoints REST
- Navigation: `go_router`

Comment démarrer
1. Installez Flutter et ajoutez au PATH: https://flutter.dev
2. Depuis le dossier du projet:

```powershell
flutter pub get
```

3. Configurez Firebase pour Android / iOS / Web:
- Installez et utilisez `flutterfire` CLI pour générer `firebase_options.dart` et configurez votre projet Firebase.

4. Lancez l'app (ex: appareil Android connecté ou émulateur):

```powershell
flutter run
```

Notes et prochaines étapes
- Ajouter `firebase_options.dart` via `flutterfire configure`.
- Implémenter la logique complète dans `FirestoreService`, `StorageService` et `MobileMoneyService` (endpoints réels).
- Ajouter gestion des images dans `assets/images` et mettre à jour `pubspec.yaml` si vous utilisez des images locales.
