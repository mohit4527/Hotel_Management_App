import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/auth/presentation/signup_screen.dart';
import '../features/auth/presentation/forgot_password_screen.dart';
import '../features/auth/presentation/splash_screen.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/home/presentation/main_shell.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/property/presentation/property_list_screen.dart';
import '../features/property/presentation/property_detail_screen.dart';
import '../features/property/presentation/add_property_screen.dart';
import '../features/roommate/presentation/roommate_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/notifications/presentation/notifications_screen.dart';
import '../features/chat/presentation/chat_list_screen.dart';
import '../features/chat/presentation/chat_detail_screen.dart';
import '../features/rent/presentation/rent_screen.dart';
import '../features/pg_management/presentation/pg_dashboard_screen.dart';
import '../features/ai_assistant/presentation/ai_assistant_screen.dart';

/// App Router using GoRouter
class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    debugLogDiagnostics: true,
    routes: [
      // ─── Splash ──────────────────────────────────────────────────────────────
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),

      // ─── Onboarding ──────────────────────────────────────────────────────────
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      // ─── Auth ────────────────────────────────────────────────────────────────
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        name: 'signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        name: 'forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      // ─── Main Shell with Bottom Nav ──────────────────────────────────────────
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: '/home',
            name: 'home',
            pageBuilder: (context, state) => NoTransitionPage(
              child: const HomeScreen(),
            ),
          ),
          GoRoute(
            path: '/properties',
            name: 'properties',
            pageBuilder: (context, state) => NoTransitionPage(
              child: const PropertyListScreen(),
            ),
          ),
          GoRoute(
            path: '/roommate',
            name: 'roommate',
            pageBuilder: (context, state) => NoTransitionPage(
              child: const RoommateScreen(),
            ),
          ),
          GoRoute(
            path: '/chats',
            name: 'chats',
            pageBuilder: (context, state) => NoTransitionPage(
              child: const ChatListScreen(),
            ),
          ),
          GoRoute(
            path: '/profile',
            name: 'profile',
            pageBuilder: (context, state) => NoTransitionPage(
              child: const ProfileScreen(),
            ),
          ),
        ],
      ),

      // ─── Property Details ────────────────────────────────────────────────────
      GoRoute(
        path: '/property/:id',
        name: 'property-detail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return PropertyDetailScreen(propertyId: id);
        },
      ),

      // ─── Add Property ────────────────────────────────────────────────────────
      GoRoute(
        path: '/add-property',
        name: 'add-property',
        builder: (context, state) => const AddPropertyScreen(),
      ),

      // ─── Chat Detail ─────────────────────────────────────────────────────────
      GoRoute(
        path: '/chat/:id',
        name: 'chat-detail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          final name = state.uri.queryParameters['name'] ?? 'Chat';
          return ChatDetailScreen(chatId: id, userName: name);
        },
      ),

      // ─── Rent ────────────────────────────────────────────────────────────────
      GoRoute(
        path: '/rent',
        name: 'rent',
        builder: (context, state) => const RentScreen(),
      ),

      // ─── PG Management ───────────────────────────────────────────────────────
      GoRoute(
        path: '/pg-management',
        name: 'pg-management',
        builder: (context, state) => const PgDashboardScreen(),
      ),

      // ─── AI Assistant ────────────────────────────────────────────────────────
      GoRoute(
        path: '/ai-assistant',
        name: 'ai-assistant',
        builder: (context, state) => const AiAssistantScreen(),
      ),

      // ─── Notifications ───────────────────────────────────────────────────────
      GoRoute(
        path: '/notifications',
        name: 'notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),

      // ─── Settings ────────────────────────────────────────────────────────────
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}
