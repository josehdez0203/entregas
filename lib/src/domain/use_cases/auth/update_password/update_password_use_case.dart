import 'package:entregas/src/data/repository/auth/update_password/update_password_repository.dart';
import 'package:entregas/src/domain/interfaces/repositories/interfaces.dart';

abstract class UpdatePasswordUseCase {
  Future<void> execute({required String email});
}

class DefaultUpdatePasswordUseCase extends UpdatePasswordUseCase {
  final UpdatePasswordRepository _updatePasswordRepository;

  DefaultUpdatePasswordUseCase({
    UpdatePasswordRepository? updatePasswordRepository,
  }) : _updatePasswordRepository =
           updatePasswordRepository ?? DefaultUpdatePasswordRepository();

  @override
  Future<void> execute({required String email}) {
    return _updatePasswordRepository.updatePassword(email: email);
  }
}
