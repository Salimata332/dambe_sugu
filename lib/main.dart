import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_core/firebase_core.dart';
import 'services/auth_service.dart';
import 'controllers/auth_controller.dart';
import 'pages/splash_page.dart';
import 'pages/auth/login_page.dart';
import 'pages/home_page.dart';
import 'pages/product/product_detail_page.dart';
import 'pages/seller/add_product_page.dart';
import 'pages/seller/seller_page.dart';
import 'pages/cart/cart_page.dart';
import 'pages/checkout/checkout_page.dart';
import 'pages/profile/profile_page.dart';
import 'services/fcm_service.dart';
import 'services/cart_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialisation Firebase. Si vous utilisez flutterfire CLI, générez
  // et importez `firebase_options.dart` et appelez:
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // Ici on initialise sans options (l'utilisateur doit configurer le projet Firebase)
  await Firebase.initializeApp();

  // Initialiser FCM (notifications)
  await FCMService().init();

  runApp(const DambeSuguApp());
}

class DambeSuguApp extends StatelessWidget {
  const DambeSuguApp({Key? key}) : super(key: key);

  // Configuration des routes avec go_router
  @override
  Widget build(BuildContext context) {
    final _router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(path: '/', builder: (context, state) => const SplashPage()),
        GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
        GoRoute(path: '/home', builder: (context, state) => const HomePage()),
        GoRoute(path: '/product/:id', builder: (context, state) {
          // Note: selon la version de go_router la propriété s'appelle
          // pathParameters (plutôt que params). On utilise pathParameters
          // pour compatibilité avec les versions récentes.
          final id = state.pathParameters['id']!;
          return ProductDetailPage(productId: id);
        }),
        GoRoute(path: '/seller', builder: (context, state) => const SellerPage()),
        GoRoute(path: '/add-product', builder: (context, state) => const AddProductPage()),
        GoRoute(path: '/cart', builder: (context, state) => const CartPage()),
        GoRoute(path: '/checkout', builder: (context, state) => const CheckoutPage()),
        GoRoute(path: '/profile', builder: (context, state) => const ProfilePage()),
      ],
    );

    return MultiProvider(
      providers: [
        // Services/Controllers fournis à l'arbre d'UI via Provider
  Provider(create: (_) => AuthService()),
  ChangeNotifierProvider(create: (_) => AuthController()),
  ChangeNotifierProvider(create: (_) => CartService()),
      ],
      child: MaterialApp.router(
        title: 'Dambe Sugu',
        routerDelegate: _router.routerDelegate,
        routeInformationParser: _router.routeInformationParser,
        routeInformationProvider: _router.routeInformationProvider,
        theme: ThemeData(
          primaryColor: const Color(0xFFE67E22), // orange terre cuite
          scaffoldBackgroundColor: const Color(0xFFFDF3E7), // beige clair
          textTheme: Theme.of(context).textTheme.apply(bodyColor: const Color(0xFF1C1C1C)),
          appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFE67E22), foregroundColor: Colors.white),
          floatingActionButtonTheme: const FloatingActionButtonThemeData(backgroundColor: Color(0xFFE67E22)),
        ),
      ),
    );
  }
}
