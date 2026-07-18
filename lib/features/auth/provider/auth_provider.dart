import 'package:flutter/material.dart';
import '../../../core/models/user_model.dart';
import '../domain/auth_repository.dart';

/// Auth state enum
enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

/// Auth Provider - manages authentication state
class AuthProvider extends ChangeNotifier {
  final AuthRepository _repository;

  AuthProvider(this._repository) {
    _listenToAuthChanges();
  }

  // ─── State ───────────────────────────────────────────────────────────────────
  AuthStatus _status = AuthStatus.initial;
  UserModel? _user;
  String? _errorMessage;
  bool _isLoading = false;

  // ─── Getters ─────────────────────────────────────────────────────────────────
  AuthStatus get status => _status;
  UserModel? get user => _user;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _status == AuthStatus.authenticated && _user != null;
  bool get isOwner => _user?.isOwner ?? false;
  bool get isTenant => _user?.isTenant ?? false;
  bool get isPgManager => _user?.isPgManager ?? false;
  bool get isAdmin => _user?.isAdmin ?? false;

  // ─── Listen to Firebase auth state ──────────────────────────────────────────
  void _listenToAuthChanges() {
    _repository.authStateChanges.listen((user) {
      _user = user;
      _status = user != null
          ? AuthStatus.authenticated
          : AuthStatus.unauthenticated;
      notifyListeners();
    });
  }

  /// Initialize - check current auth state
  Future<void> init() async {
    final result = await _repository.getCurrentUser();
    result.fold(
      (_) {
        _status = AuthStatus.unauthenticated;
        notifyListeners();
      },
      (user) {
        _user = user;
        _status = user != null
            ? AuthStatus.authenticated
            : AuthStatus.unauthenticated;
        notifyListeners();
      },
    );
  }

  // ─── Sign In with Email ──────────────────────────────────────────────────────
  Future<bool> signInWithEmail({
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    final result = await _repository.signInWithEmail(
      email: email,
      password: password,
    );
    return result.fold(
      (failure) {
        _setError(failure.message);
        return false;
      },
      (user) {
        _user = user;
        _status = AuthStatus.authenticated;
        _setLoading(false);
        return true;
      },
    );
  }

  // ─── Sign Up with Email ──────────────────────────────────────────────────────
  Future<bool> signUpWithEmail({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String role,
  }) async {
    _setLoading(true);
    final result = await _repository.signUpWithEmail(
      name: name,
      email: email,
      password: password,
      phone: phone,
      role: role,
    );
    return result.fold(
      (failure) {
        _setError(failure.message);
        return false;
      },
      (user) {
        _user = user;
        _status = AuthStatus.authenticated;
        _setLoading(false);
        return true;
      },
    );
  }

  // ─── Google Sign In ──────────────────────────────────────────────────────────
  Future<bool> signInWithGoogle() async {
    _setLoading(true);
    final result = await _repository.signInWithGoogle();
    return result.fold(
      (failure) {
        _setError(failure.message);
        return false;
      },
      (user) {
        _user = user;
        _status = AuthStatus.authenticated;
        _setLoading(false);
        return true;
      },
    );
  }

  // ─── Sign Out ────────────────────────────────────────────────────────────────
  Future<void> signOut() async {
    _setLoading(true);
    await _repository.signOut();
    _user = null;
    _status = AuthStatus.unauthenticated;
    _setLoading(false);
  }

  // ─── Forgot Password ─────────────────────────────────────────────────────────
  Future<bool> sendPasswordResetEmail(String email) async {
    _setLoading(true);
    final result = await _repository.sendPasswordResetEmail(email);
    return result.fold(
      (failure) {
        _setError(failure.message);
        return false;
      },
      (_) {
        _setLoading(false);
        return true;
      },
    );
  }

  // ─── Update Profile ──────────────────────────────────────────────────────────
  Future<bool> updateProfile(UserModel updatedUser) async {
    _setLoading(true);
    final result = await _repository.updateProfile(updatedUser);
    return result.fold(
      (failure) {
        _setError(failure.message);
        return false;
      },
      (user) {
        _user = user;
        _setLoading(false);
        return true;
      },
    );
  }

  // ─── Helpers ─────────────────────────────────────────────────────────────────
  void _setLoading(bool value) {
    _isLoading = value;
    if (value) _errorMessage = null;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    _isLoading = false;
    _status = AuthStatus.error;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
