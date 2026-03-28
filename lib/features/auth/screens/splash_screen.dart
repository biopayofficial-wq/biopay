import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/routing/app_router.dart';

/// BioPay Splash Screen.
/// Displays an animated logo for [AppConstants.splashDuration] then
/// auto-navigates to the Onboarding screen.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double>   _logoScale;
  late Animation<double>   _logoOpacity;
  late Animation<double>   _textOpacity;
  late Animation<Offset>   _textSlide;

  @override
  void initState() {
    super.initState();

    // Animation controller: 1.2s total
    _controller = AnimationController(
      vsync:    this,
      duration: const Duration(milliseconds: 1200),
    );

    // Logo pops in with scale + fade
    _logoScale = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve:  const Interval(0.0, 0.6, curve: Curves.elasticOut),
      ),
    );

    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve:  const Interval(0.0, 0.4, curve: Curves.easeIn),
      ),
    );

    // App name slides up after logo appears
    _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve:  const Interval(0.5, 0.9, curve: Curves.easeIn),
      ),
    );

    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.6),
      end:   Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve:  const Interval(0.5, 0.9, curve: Curves.easeOutCubic),
      ),
    );

    // Start animation then wait for splash duration
    _controller.forward().then((_) {
      Future.delayed(const Duration(milliseconds: 1000), _navigateNext);
    });
  }

  void _navigateNext() {
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(AppRouter.onboarding);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Stack(
        children: [
          // Subtle radial glow behind logo
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 0.85,
                  colors: [
                    AppColors.primaryMid.withOpacity(0.7),
                    AppColors.backgroundDark,
                  ],
                ),
              ),
            ),
          ),

          // Centered logo + text
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo mark
                AnimatedBuilder(
                  animation: _controller,
                  builder:   (_, __) => FadeTransition(
                    opacity: _logoOpacity,
                    child:   ScaleTransition(
                      scale: _logoScale,
                      child: _LogoMark(),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // App name + tagline
                AnimatedBuilder(
                  animation: _controller,
                  builder:   (_, __) => FadeTransition(
                    opacity: _textOpacity,
                    child:   SlideTransition(
                      position: _textSlide,
                      child:    Column(
                        children: [
                          Text(
                            AppConstants.appName,
                            style: AppTypography.displayLargeOnDark.copyWith(
                              fontSize:      40,
                              fontWeight:    FontWeight.w800,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Pay with your identity',
                            style: AppTypography.bodyMediumOnDark.copyWith(
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom version
          Positioned(
            bottom: 40,
            left:   0,
            right:  0,
            child:  Center(
              child: Text(
                'v${AppConstants.appVersion}',
                style: AppTypography.bodySmall.copyWith(
                  color: Colors.white.withOpacity(0.3),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// BioPay logo mark widget — fingerprint icon in a gradient circle.
class _LogoMark extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width:     100,
      height:    100,
      decoration: BoxDecoration(
        gradient:     AppColors.accentGradient,
        shape:        BoxShape.circle,
        boxShadow:    [
          BoxShadow(
            color:      AppColors.accent.withOpacity(0.4),
            blurRadius: 32,
            spreadRadius: 8,
          ),
        ],
      ),
      child: const Icon(
        Icons.fingerprint_rounded,
        size:  56,
        color: AppColors.primaryDark,
      ),
    );
  }
}
