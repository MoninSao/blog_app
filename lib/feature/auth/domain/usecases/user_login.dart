// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:blog_app/core/error/failures.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/feature/auth/domain/entities/user.dart';
import 'package:blog_app/feature/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';

class UserLogIn implements Usecase<User, UserLogInParams> {
  final AuthRepository authRepository;
  const UserLogIn(this.authRepository);

  @override
  Future<Either<Failure, User>> call(UserLogInParams params) async {
    return await authRepository.loginWithEmailPassword(
        email: params.email, password: params.password);
  }
}

class UserLogInParams {
  final String email;
  final String password;
  UserLogInParams({
    required this.email,
    required this.password,
  });
}
