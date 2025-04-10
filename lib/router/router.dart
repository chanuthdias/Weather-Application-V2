// router/router.dart
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:weather_app_v2/core/app_states.dart';
import 'package:weather_app_v2/screens/auth/login_screen.dart';
import 'package:weather_app_v2/screens/auth/signup_screen.dart';
import 'package:weather_app_v2/screens/home_screen.dart';
import 'package:weather_app_v2/screens/profile_screen.dart';
import 'package:weather_app_v2/screens/splash_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
    redirect: (context, state) {
      final appStates = Provider.of<AppStates>(context, listen: false);
      final isSplash = state.matchedLocation == '/splash';
      final isLogin = state.matchedLocation == '/login';
      final isSignup = state.matchedLocation == '/signup';

      // If still in splash state and not going to splash screen, redirect to splash
      if (appStates.isSplash && !isSplash) {
        return '/splash';
      }

      // If splash is done and user is not logged in, redirect to login
      if (!appStates.isSplash && !appStates.isLogin && !isLogin && !isSignup) {
        return '/login';
      }

      // If user is logged in and tries to go to login/signup/splash, redirect to home
      if (appStates.isLogin && (isLogin || isSignup || isSplash)) {
        return '/home';
      }

      return null;
    },
  );
}
