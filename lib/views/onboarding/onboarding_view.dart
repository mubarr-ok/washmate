import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../core/constants/app_colors.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<_OnboardingPage> _pages = [
    _OnboardingPage(
      image: 'assets/images/onboarding_pickup.jpg',
      title: 'Pick Up',
      description: 'One click to get the best laundry service.',
    ),
    _OnboardingPage(
      image: 'assets/images/onboarding_wash.jpg',
      title: 'Wash',
      description: 'Professional and Hygienic laundry methods.',
    ),
    _OnboardingPage(
      image: 'assets/images/onboarding_delivery.jpg',
      title: 'Delivery',
      description: 'Express Delivery within 48 hours on request.',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_currentPage < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      _goToLogin();
    }
  }

  void _goToLogin() {
    Navigator.pushReplacementNamed(context, '/login');
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Choose Your Language',
          style: TextStyle(fontWeight: FontWeight.w800),
          textAlign: TextAlign.center,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _langOption('🇺🇸  English', true),
            const SizedBox(height: 10),
            _langOption('🇰🇭  ភាសាខ្មែរ', false),
          ],
        ),
      ),
    );
  }

  Widget _langOption(String label, bool isSelected) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.lightBlue : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : const Color(0xFFE0E0E0),
            width: 1.5,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
              color: isSelected ? AppColors.primary : AppColors.darkGray2,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _currentPage == _pages.length - 1;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [

            // ── Top Bar ──────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back button (disabled on first page)
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: _currentPage > 0 ? 1 : 0,
                    child: IconButton(
                      onPressed: _currentPage > 0
                          ? () => _controller.previousPage(
                                duration: const Duration(milliseconds: 350),
                                curve: Curves.easeInOut,
                              )
                          : null,
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: AppColors.primary,
                      ),
                    ),
                  ),

                  // Skip + Language
                  Row(
                    children: [
                      GestureDetector(
                        onTap: _showLanguageDialog,
                        child: const Icon(Icons.language,
                            color: AppColors.primary),
                      ),
                      const SizedBox(width: 4),
                      TextButton(
                        onPressed: _goToLogin,
                        child: const Text(
                          'SKIP',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ── Page Content ─────────────────────────────────────────────
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (_, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Illustration
                        Image.asset(
                          _pages[index].image,
                          height: 260,
                          errorBuilder: (_, __, ___) => Container(
                            height: 260,
                            decoration: BoxDecoration(
                              color: AppColors.lightBlue,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Icon(
                              index == 0
                                  ? Icons.location_on_outlined
                                  : index == 1
                                      ? Icons.local_laundry_service_outlined
                                      : Icons.local_shipping_outlined,
                              size: 100,
                              color: AppColors.primary,
                            ),
                          ),
                        ),

                        const SizedBox(height: 48),

                        // Dot Indicator
                        SmoothPageIndicator(
                          controller: _controller,
                          count: _pages.length,
                          effect: const WormEffect(
                            dotHeight: 10,
                            dotWidth: 10,
                            activeDotColor: AppColors.primary,
                            dotColor: Color(0xFFD0E8F5),
                          ),
                        ),

                        const SizedBox(height: 36),

                        // Title
                        Text(
                          _pages[index].title,
                          style: const TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            color: AppColors.darkGray1,
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Description
                        Text(
                          _pages[index].description,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppColors.gray,
                            fontSize: 15,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // ── Bottom Button ─────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 12, 28, 36),
              child: SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                  onPressed: _onNext,
                  child: Text(
                    isLast ? 'DONE' : 'NEXT',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPage {
  final String image;
  final String title;
  final String description;
  const _OnboardingPage({
    required this.image,
    required this.title,
    required this.description,
  });
}