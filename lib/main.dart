import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'models/cart_model.dart';
import 'firebase_options.dart';
import 'utils/theme.dart';
import 'screens/splash_screen.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    runApp(
      ChangeNotifierProvider(
        create: (_) => CartModel(),
        child: const ProjectEmberApp(),
      ),
    );
  } catch (e) {
    //  Firebase init failed — show friendly message
    runApp(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text(
              'Firebase Initialization Failed\n$e',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: Colors.redAccent),
            ),
          ),
        ),
      ),
    );
  }
}

class ProjectEmberApp extends StatelessWidget {
  const ProjectEmberApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Project Ember',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: const SplashScreen(),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        Widget child;

        // ⏳ Loading state
        if (snapshot.connectionState == ConnectionState.waiting) {
          child = const Center(
            child: CircularProgressIndicator(color: Colors.deepOrange),
          );
        }
        // 🔥 User is logged in
        else if (snapshot.hasData) {
          child = const HomeScreen();
        }
        // User is not logged in
        else {
          child = const LoginScreen();
        }

        // Slide-Up + Fade — signature KFC smoothness
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (widget, animation) {
            final offsetAnim = Tween<Offset>(
              begin: const Offset(0, 0.1),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeOut,
            ));

            return FadeTransition(
              opacity: animation,
              child: SlideTransition(position: offsetAnim, child: widget),
            );
          },
          child: child,
        );
      },
    );
  }
}
