import 'dart:async';
import 'package:dartz/dartz.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/errors/failures.dart';
import '../../../core/models/user_model.dart';
import '../../../core/services/local_storage_service.dart';
import '../domain/auth_repository.dart';

/// Mock Auth Repository - works without Firebase
/// Perfect for demo/development without backend setup
class MockAuthRepository implements AuthRepository {
  final LocalStorageService _storage;
  final _authController = StreamController<UserModel?>.broadcast();

  UserModel? _currentUser;

  MockAuthRepository(this._storage) {
    _init();
  }

  Future<void> _init() async {
    final userId = _storage.getUserId();
    if (userId != null) {
      _currentUser = _getDemoUser(userId);
      _authController.add(_currentUser);
    } else {
      _authController.add(null);
    }
  }

  UserModel _getDemoUser(String id) {
    return UserModel(
      id: id,
      name: 'Rahul Sharma',
      email: 'rahul@stayai.com',
      phone: '9876543210',
      role: AppConstants.roleTenant,
      profileImage: null,
      bio: 'Looking for a good PG in Bangalore',
      city: 'Bangalore',
      state: 'Karnataka',
      isVerified: true,
      isActive: true,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<Either<Failure, UserModel>> signInWithEmail({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network

    // Accept any email/password for demo
    if (email.isEmpty || password.isEmpty) {
      return const Left(AuthFailure(message: 'Email and password required'));
    }

    final user = UserModel(
      id: 'demo_user_001',
      name: email.split('@').first.replaceAll('.', ' ').split(' ').map((w) {
        if (w.isEmpty) return w;
        return w[0].toUpperCase() + w.substring(1);
      }).join(' '),
      email: email,
      phone: '9876543210',
      role: AppConstants.roleTenant,
      city: 'Bangalore',
      state: 'Karnataka',
      isVerified: true,
      isActive: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    _currentUser = user;
    await _storage.saveUserId(user.id);
    await _storage.saveUserRole(user.role);
    _authController.add(user);
    return Right(user);
  }

  @override
  Future<Either<Failure, UserModel>> signUpWithEmail({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String role,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    final user = UserModel(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      phone: phone,
      role: role,
      city: 'Bangalore',
      state: 'Karnataka',
      isVerified: false,
      isActive: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    _currentUser = user;
    await _storage.saveUserId(user.id);
    await _storage.saveUserRole(user.role);
    _authController.add(user);
    return Right(user);
  }

  @override
  Future<Either<Failure, UserModel>> signInWithGoogle() async {
    await Future.delayed(const Duration(seconds: 1));

    final user = UserModel(
      id: 'google_user_001',
      name: 'Google User',
      email: 'user@gmail.com',
      phone: '9876543210',
      role: AppConstants.roleTenant,
      city: 'Bangalore',
      state: 'Karnataka',
      isVerified: true,
      isActive: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    _currentUser = user;
    await _storage.saveUserId(user.id);
    await _storage.saveUserRole(user.role);
    _authController.add(user);
    return Right(user);
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = null;
    await _storage.clearAuth();
    _authController.add(null);
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> sendPasswordResetEmail(String email) async {
    await Future.delayed(const Duration(seconds: 1));
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> sendOtp(String phone) async {
    await Future.delayed(const Duration(seconds: 1));
    return const Right(null);
  }

  @override
  Future<Either<Failure, UserModel>> verifyOtp({
    required String phone,
    required String otp,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    if (otp == '123456') {
      final user = UserModel(
        id: 'otp_user_001',
        name: 'OTP User',
        email: '',
        phone: phone,
        role: AppConstants.roleTenant,
        isVerified: true,
        isActive: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      _currentUser = user;
      _authController.add(user);
      return Right(user);
    }
    return const Left(AuthFailure(message: 'Invalid OTP. Use 123456 for demo'));
  }

  @override
  Future<Either<Failure, UserModel?>> getCurrentUser() async {
    final userId = _storage.getUserId();
    if (userId == null) return const Right(null);
    if (_currentUser != null) return Right(_currentUser);
    final user = _getDemoUser(userId);
    _currentUser = user;
    return Right(user);
  }

  @override
  Future<Either<Failure, UserModel>> updateProfile(UserModel user) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = user;
    _authController.add(user);
    return Right(user);
  }

  @override
  Stream<UserModel?> get authStateChanges => _authController.stream;
}
