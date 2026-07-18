// Firebase service placeholder
// Firebase is disabled in demo mode
// To enable: add firebase packages to pubspec.yaml and configure
class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;
  FirebaseService._internal();
}
