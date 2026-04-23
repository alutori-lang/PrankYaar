import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens/active_call_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/home_screen.dart';
import 'screens/incoming_call_screen.dart';
import 'screens/setup_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const PrankYaarApp());
}

class PrankYaarApp extends StatelessWidget {
  const PrankYaarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Prank Yaar',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: _router,
    );
  }
}

final _router = GoRouter(
  initialLocation: '/',
  redirect: (context, state) async {
    if (state.matchedLocation == '/') {
      final prefs = await SharedPreferences.getInstance();
      final lang = prefs.getString('language');
      if (lang != null) return '/home';
    }
    return null;
  },
  routes: [
    GoRoute(
      path: '/',
      builder: (_, __) => const WelcomeScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (_, __) => const HomeScreen(),
    ),
    GoRoute(
      path: '/prank/:id',
      builder: (_, state) => DetailScreen(
        prankId: state.pathParameters['id']!,
      ),
    ),
    GoRoute(
      path: '/setup/:id',
      builder: (_, state) => SetupScreen(
        prankId: state.pathParameters['id']!,
      ),
    ),
    GoRoute(
      path: '/call/:id',
      builder: (_, state) => IncomingCallScreen(
        prankId: state.pathParameters['id']!,
        callerName: state.uri.queryParameters['name'] ?? 'Unknown',
        callerNumber: state.uri.queryParameters['number'] ?? '',
        delaySeconds:
            int.tryParse(state.uri.queryParameters['delay'] ?? '0') ?? 0,
      ),
    ),
    GoRoute(
      path: '/active_call/:id',
      builder: (_, state) => ActiveCallScreen(
        prankId: state.pathParameters['id']!,
        callerName: state.uri.queryParameters['name'] ?? 'Unknown',
        callerNumber: state.uri.queryParameters['number'] ?? '',
      ),
    ),
  ],
);
