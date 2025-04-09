import 'package:go_router/go_router.dart';
import 'package:weather_app_v2/screens/auth/login_screen.dart';
import 'package:weather_app_v2/screens/auth/signup_screen.dart';
import 'package:weather_app_v2/screens/home_screen.dart';
import 'package:weather_app_v2/screens/profile_screen.dart';
import 'package:weather_app_v2/screens/splash_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(path: '/splash', builder: (context, state) => SplashScreen()),
      GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
      GoRoute(path: '/signup', builder: (context, state) => SignupScreen()),
      GoRoute(path: '/home', builder: (context, state) => HomeScreen()),
      GoRoute(path: '/profile', builder: (context, state) => ProfileScreen()),
    ],
  );
}
