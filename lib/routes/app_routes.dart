import 'package:flutter/material.dart';

/// Named routes for StayAI (used alongside GoRouter for Navigator.pushNamed)
class AppRoutes {
  AppRoutes._();

  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/home';
  static const String propertyList = '/properties';
  static const String propertyDetail = '/property';
  static const String addProperty = '/add-property';
  static const String roommate = '/roommate';
  static const String chats = '/chats';
  static const String chatDetail = '/chat';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String notifications = '/notifications';
  static const String rent = '/rent';
  static const String pgManagement = '/pg-management';
  static const String aiAssistant = '/ai-assistant';
  static const String verification = '/verification';
  static const String admin = '/admin';

  /// Navigate to home and clear stack
  static void goHome(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, home, (_) => false);
  }

  /// Navigate to login and clear stack
  static void goLogin(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, login, (_) => false);
  }
}
