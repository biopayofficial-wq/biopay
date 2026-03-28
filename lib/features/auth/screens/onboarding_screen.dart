import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/routing/app_router.dart';
import '../../../shared/widgets/primary_button.dart';

/// BioPay Onboarding Screen.
/// 3-page carousel explaining BioPay's core value propositions.
/// Includes animated page indicator, skip option, and Get Started CTA.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageCtrl = PageController();
  int _currentPage = 0;

  bool get _isLastPage => _currentPage == AppStrings.onboardingData.length - 1;

  void _next() {
    if (_isLastPage) {
      _navigateToAuth();
    } else {
      _pageCtrl.nextPage(
        duration: AppConstants.durationNormal,
        curve:    Curves.easeInOut,
      );
    }
  }

  void _navigateToAuth() {
    Navigator.of(context).pushReplacementNamed(AppRouter.login);
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.topRight,
              child:     Padding(
                padding: const EdgeInsets.all(AppConstants.paddingM),
                child:   TextButton(
                  onPressed: _navigateToAuth,
                  child:     Text(AppStrings.skip,
                    style: AppTypography.titleSmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            ),

            // Page content
            Expanded(
              child: PageView.builder(
                controller: _pageCtrl,
                itemCount:  AppStrings.onboardingData.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (_, i) =>
                    _OnboardingPage(data: AppStrings.onboardingData[i], index: i),
              ),
            ),

            // Bottom controls
            Padding(
              padding: const EdgeInsets.all(AppConstants.screenPadding),
              child:   Column(
                children: [
                  // Page indicator
                  SmoothPageIndicator(
                    controller: _pageCtrl,
                    count:      AppStrings.onboardingData.length,
                    effect:     ExpandingDotsEffect(
                      activeDotColor: AppColors.primaryDark,
                      dotColor:       AppColors.primaryDark.withOpacity(0.2),
                      dotHeight:      8,
                      dotWidth:       8,
                      expansionFactor: 3,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // CTA button
                  AnimatedSwitcher(
                    duration: AppConstants.durationFast,
                    child:    PrimaryButton(
                      key:       ValueKey(_isLastPage),
                      label:     _isLastPage
                          ? AppStrings.getStarted
                          : AppStrings.continueBtn,
                      onPressed: _next,
                      gradient:  _isLastPage
                          ? AppColors.accentGradient
                          : AppColors.primaryGradient,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Sign in link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(AppStrings.haveAnAccount,
                        style: AppTypography.bodySmall,
                      ),
                      GestureDetector(
                        onTap: _navigateToAuth,
                        child: Text(AppStrings.signIn,
                          style: AppTypography.bodySmall.copyWith(
                            color:      AppColors.primaryDark,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Single onboarding page content.
class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({required this.data, required this.index});

  final Map<String, String> data;
  final int                 index;

  // Distinct subtle background color per page
  static const List<Color> _bgColors = [
    Color(0xFFEEF2FF),
    Color(0xFFECFDF5),
    Color(0xFFF0F9FF),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.screenPadding),
      child:   Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration container
          Container(
            width:  220,
            height: 220,
            decoration: BoxDecoration(
              color:        _bgColors[index % _bgColors.length],
              shape:        BoxShape.circle,
            ),
            child: Center(
              child: Text(
                data['emoji']!,
                style: const TextStyle(fontSize: 90),
              ),
            ),
          ),

          const SizedBox(height: 48),

          // Title
          Text(
            data['title']!,
            style:     AppTypography.headlineLarge,
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 16),

          // Description
          Text(
            data['description']!,
            style:     AppTypography.bodyMedium.copyWith(height: 1.7),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
