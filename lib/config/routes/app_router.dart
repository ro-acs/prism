import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../features/splash/screens/splash_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/home/screens/home_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final auth = FirebaseAuth.instance;

  return GoRouter(
    initialLocation: '/',

    redirect: (context, state) {
      final user = auth.currentUser;

      final loggingIn =
          state.matchedLocation == '/login' ||
          state.matchedLocation == '/register';

      // ❌ Not logged in → go login
      if (user == null && !loggingIn) {
        return '/login';
      }

      // ❌ Logged in → block auth screens
      if (user != null && loggingIn) {
        return '/home';
      }

      return null;
    },

    routes: [

      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),

      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),

      // ✅ MAIN APP
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
    ],
  );
});