import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_health_monitor/features/auth/presentation/screens/splash_screen.dart';

import '../features/auth/presentation/providers/auth_provider.dart';
import '../features/auth/presentation/providers/auth_state.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/home/presentation/home_screen.dart';

class SmartHealthMonitorApp extends ConsumerWidget {
  const SmartHealthMonitorApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Health Monitor',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: authState.when(
        initial: () => SplashScreen(),
        loading: () => SplashScreen(),
        authenticated: (_) => HomeScreen(),
        unauthenticated: () => LoginScreen(),
        error: (message) => Scaffold(body: Center(child: Text(message))),
      ),
    );
  }
}
