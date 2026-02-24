import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod/legacy.dart';
import 'package:riverpod/riverpod.dart';
import 'package:smart_health_monitor/features/auth/data/datasources/firebase_auth_service.dart';
import 'package:smart_health_monitor/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:smart_health_monitor/features/auth/domain/repositories/auth_repository.dart';

import 'auth_state.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(FirebaseAuthService());
});

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.read(authRepositoryProvider));
});

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository repository;
  AuthNotifier(this.repository) : super(AuthState.initial()) {
    repository.authStateChanges().listen((user) {
      if (user == null) {
        state = AuthState.unauthenticated();
      } else {
        state = AuthState.authenticated(user);
      }
    });
  }

  Future<void> login(String email, String password) async {
    state = AuthState.loading();

    try {
      final user = await repository.login(email, password);
      state = AuthState.authenticated(user);
    } catch (e) {
      state = AuthState.error(e.toString());
    }
  }

  Future<void> register(String email, String password) async {
    state = AuthState.loading();

    try {
      final user = await repository.register(email, password);
      state = AuthState.authenticated(user);
    } catch (e) {
      state = AuthState.error(e.toString());
    }
  }

  Future<void> logout() async {
    await repository.logout();
    state = AuthState.unauthenticated();
  }
}
