import 'package:smart_health_monitor/features/auth/domain/entities/app_user.dart';
import 'package:smart_health_monitor/features/auth/domain/repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<AppUser> call(String email, String password) {
    return repository.register(email, password);
  }
}
