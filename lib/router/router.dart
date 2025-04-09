import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app_v2/screens/auth/login_screen.dart';
import 'package:weather_app_v2/screens/auth/signup_screen.dart';
import 'package:weather_app_v2/screens/home_screen.dart';
import 'package:weather_app_v2/screens/profile_screen.dart';
import 'package:weather_app_v2/screens/splash_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) async {
      final prefs = await SharedPreferences.getInstance();
      final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

      final isGoingToLogin = state.uri.toString() == '/login';
      final isGoingToSignup = state.uri.toString() == '/signup';

      if (!isLoggedIn && !isGoingToLogin && !isGoingToSignup) {
        return '/login';
      }

      if (isLoggedIn && (isGoingToLogin || isGoingToSignup)) {
        return '/home';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/splash', builder: (context, state) => SplashScreen()),
      GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
      GoRoute(path: '/signup', builder: (context, state) => SignupScreen()),
      GoRoute(path: '/home', builder: (context, state) => HomeScreen()),
      GoRoute(path: '/profile', builder: (context, state) => ProfileScreen()),
    ],
  );
}
