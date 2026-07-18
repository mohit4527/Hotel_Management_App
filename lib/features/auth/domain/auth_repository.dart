import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../../core/models/user_model.dart';

/// Abstract auth repository contract
abstract class AuthRepository {
  Future<Either<Failure, UserModel>> signInWithEmail({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserModel>> signUpWithEmail({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String role,
  });

  Future<Either<Failure, UserModel>> signInWithGoogle();

  Future<Either<Failure, void>> signOut();

  Future<Either<Failure, void>> sendPasswordResetEmail(String email);

  Future<Either<Failure, void>> sendOtp(String phone);

  Future<Either<Failure, UserModel>> verifyOtp({
    required String phone,
    required String otp,
  });

  Future<Either<Failure, UserModel?>> getCurrentUser();

  Future<Either<Failure, UserModel>> updateProfile(UserModel user);

  Stream<UserModel?> get authStateChanges;
}
