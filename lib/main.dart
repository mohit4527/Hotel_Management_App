import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

// Core
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'core/services/local_storage_service.dart';

// Providers
import 'features/auth/provider/auth_provider.dart';
import 'features/auth/data/mock_auth_repository.dart';
import 'features/property/provider/property_provider.dart';
import 'features/property/data/mock_property_repository.dart';

// Routes
import 'routes/app_routes.dart';

// Screens
import 'features/onboarding/presentation/splash_screen.dart';
import 'features/onboarding/presentation/onboarding_screen.dart';
import 'features/auth/presentation/login_screen.dart';
import 'features/auth/presentation/signup_screen.dart';
import 'features/auth/presentation/forgot_password_screen.dart';
import 'features/home/presentation/main_shell.dart';
import 'features/property/presentation/property_list_screen.dart';
import 'features/property/presentation/property_detail_screen.dart';
import 'features/property/presentation/add_property_screen.dart';
import 'features/roommate/presentation/roommate_screen.dart';
import 'features/profile/presentation/profile_screen.dart';
import 'features/settings/presentation/settings_screen.dart';
import 'features/notifications/presentation/notifications_screen.dart';
import 'features/chat/presentation/chat_list_screen.dart';
import 'features/chat/presentation/chat_detail_screen.dart';
import 'features/rent/presentation/rent_screen.dart';
import 'features/pg_management/presentation/pg_dashboard_screen.dart';
import 'features/ai_assistant/presentation/ai_assistant_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize local storage
  final localStorage = LocalStorageService();
  await localStorage.init();

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(StayAIApp(localStorage: localStorage));
}

class StayAIApp extends StatelessWidget {
  final LocalStorageService localStorage;

  const StayAIApp({super.key, required this.localStorage});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // ─── Core Services ───────────────────────────────────────────────────
        Provider<LocalStorageService>.value(value: localStorage),

        // ─── Theme Provider ──────────────────────────────────────────────────
        ChangeNotifierProvider<ThemeProvider>(
          create: (_) => ThemeProvider()..init(),
        ),

        // ─── Auth Provider (Mock - no Firebase needed) ───────────────────────
        ChangeNotifierProvider<AuthProvider>(
          create: (context) => AuthProvider(
            MockAuthRepository(context.read<LocalStorageService>()),
          ),
        ),

        // ─── Property Provider (Mock data) ───────────────────────────────────
        ChangeNotifierProvider<PropertyProvider>(
          create: (_) => PropertyProvider(MockPropertyRepository()),
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: 'StayAI',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,
            initialRoute: AppRoutes.splash,
            routes: {
              AppRoutes.splash: (_) => const SplashScreen(),
              AppRoutes.onboarding: (_) => const OnboardingScreen(),
              AppRoutes.login: (_) => const LoginScreen(),
              AppRoutes.signup: (_) => const SignupScreen(),
              AppRoutes.forgotPassword: (_) => const ForgotPasswordScreen(),
              AppRoutes.home: (_) => const MainShell(),
              AppRoutes.propertyList: (_) => const PropertyListScreen(),
              AppRoutes.addProperty: (_) => const AddPropertyScreen(),
              AppRoutes.roommate: (_) => const RoommateScreen(),
              AppRoutes.chats: (_) => const ChatListScreen(),
              AppRoutes.profile: (_) => const ProfileScreen(),
              AppRoutes.settings: (_) => const SettingsScreen(),
              AppRoutes.notifications: (_) => const NotificationsScreen(),
              AppRoutes.rent: (_) => const RentScreen(),
              AppRoutes.pgManagement: (_) => const PgDashboardScreen(),
              AppRoutes.aiAssistant: (_) => const AiAssistantScreen(),
            },
            onGenerateRoute: (settings) {
              final name = settings.name ?? '';
              if (name.startsWith('/property/')) {
                final id = name.split('/').last;
                return MaterialPageRoute(
                  builder: (_) => PropertyDetailScreen(propertyId: id),
                );
              }
              if (name.startsWith('/chat/')) {
                // Handle /chat/id?name=UserName
                final uri = Uri.parse(name);
                final id = uri.pathSegments.last;
                final userName = uri.queryParameters['name'] ?? 'User';
                return MaterialPageRoute(
                  builder: (_) => ChatDetailScreen(chatId: id, userName: userName),
                );
              }
              return null;
            },
          );
        },
      ),
    );
  }
}
