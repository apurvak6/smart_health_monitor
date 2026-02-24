import 'package:smart_health_monitor/features/auth/data/datasources/firebase_auth_service.dart';
import 'package:smart_health_monitor/features/auth/domain/entities/app_user.dart';
import 'package:smart_health_monitor/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthService service;

  AuthRepositoryImpl(this.service);

  @override
  Stream<AppUser?> authStateChanges() {
    return service.authStateChanges().map((user) {
      if (user == null) return null;
      return AppUser(uid: user.uid, email: user.email!);
    });
  }

  @override
  Future<AppUser> login(String email, String password) async {
    final credential = await service.login(email, password);
    final user = credential.user!;

    return AppUser(uid: user.uid, email: user.email!);
  }

  @override
  Future<void> logout() async {
    service.logout();
  }

  @override
  Future<AppUser> register(String email, String password) async {
    final credential = await service.register(email, password);
    final user = credential.user!;

    return AppUser(uid: user.uid, email: user.email!);
  }
}
