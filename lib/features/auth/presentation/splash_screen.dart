import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/services/local_storage_service.dart';
import '../provider/auth_provider.dart';
import '../../../routes/app_routes.dart';

/// Animated splash screen for StayAI
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _navigate();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(milliseconds: 2800));
    if (!mounted) return;

    final storage = LocalStorageService();
    final authProvider = context.read<AuthProvider>();

    if (!storage.isOnboardingDone()) {
      context.go(AppRoutes.onboarding);
    } else if (authProvider.isAuthenticated) {
      context.go(AppRoutes.home);
    } else {
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
        child: Stack(
          children: [
            // Background circles
            Positioned(
              top: -80,
              right: -80,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.05),
                ),
              ),
            ),
            Positioned(
              bottom: -100,
              left: -60,
              child: Container(
                width: 350,
                height: 350,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.05),
                ),
              ),
            ),
            Positioned(
              top: 200,
              left: -40,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.04),
                ),
              ),
            ),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo container with glow
                  AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, child) {
                      return Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withOpacity(
                                  0.1 + _pulseController.value * 0.15),
                              blurRadius: 30 + _pulseController.value * 20,
                              spreadRadius: 5 + _pulseController.value * 10,
                            ),
                          ],
                        ),
                        child: child,
                      );
                    },
                    child: const Icon(
                      Icons.home_work_rounded,
                      size: 60,
                      color: Colors.white,
                    ),
                  )
                      .animate()
                      .scale(
                        duration: 600.ms,
                        curve: Curves.elasticOut,
                        begin: const Offset(0.3, 0.3),
                        end: const Offset(1, 1),
                      )
                      .fadeIn(duration: 400.ms),

                  const SizedBox(height: 28),

                  // App name
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'Stay',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 42,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: -1,
                          ),
                        ),
                        TextSpan(
                          text: 'AI',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 42,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF93C5FD),
                            letterSpacing: -1,
                          ),
                        ),
                      ],
                    ),
                  )
                      .animate(delay: 300.ms)
                      .slideY(
                        begin: 0.5,
                        end: 0,
                        duration: 500.ms,
                        curve: Curves.easeOut,
                      )
                      .fadeIn(duration: 500.ms),

                  const SizedBox(height: 8),

                  // Tagline
                  Text(
                    'STAY SMART, LIVE BETTER',
                    style: AppTextStyles.overline.copyWith(
                      color: Colors.white.withOpacity(0.75),
                      letterSpacing: 3,
                    ),
                  )
                      .animate(delay: 500.ms)
                      .fadeIn(duration: 500.ms)
                      .slideY(begin: 0.3, end: 0),

                  const SizedBox(height: 80),

                  // Loading dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(3, (i) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.6),
                        ),
                      )
                          .animate(
                            delay: Duration(milliseconds: 800 + i * 150),
                            onPlay: (c) => c.repeat(reverse: true),
                          )
                          .scaleXY(
                            begin: 0.5,
                            end: 1.2,
                            duration: 600.ms,
                            curve: Curves.easeInOut,
                          )
                          .fadeIn();
                    }),
                  ),
                ],
              ),
            ),

            // Version at bottom
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Text(
                'v1.0.0',
                textAlign: TextAlign.center,
                style: AppTextStyles.caption.copyWith(
                  color: Colors.white.withOpacity(0.4),
                ),
              ).animate(delay: 600.ms).fadeIn(),
            ),
          ],
        ),
      ),
    );
  }
}
