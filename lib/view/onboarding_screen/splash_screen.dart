import 'dart:ui';

import 'package:crypto_app/utils/system_ui_helper.dart';
import 'package:crypto_app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Widget> _pages = const [
    SplashComponent(
      title: 'Welcome to Crypto App',
      description: 'Explore the world of cryptocurrencies with ease.',
      imagePath: 'assets/images/splash1.png',
    ),
    SplashComponent(
      title: 'Track Your Portfolio',
      description: 'Monitor your crypto holdings and gain insights.',
      imagePath: 'assets/images/splash2.png',
    ),
    SplashComponent(
      title: 'Stay Informed',
      description: 'Let’s dive into the app.',
      imagePath: 'assets/images/splash3.png',
    ),
  ];

  void _skip() {
    _pageController.animateToPage(
      _pages.length - 1,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void _next() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.signup);
    }
  }

  @override
  Widget build(BuildContext context) {
     SystemUIHelper.setTransparentStatusBar();
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // 🔵 Background Gradient
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(image:AssetImage('assets/images/background1.png'), fit: BoxFit.cover),
            ),
          ),

          // 📄 Page Content
          PageView.builder(
            controller: _pageController,
            itemCount: _pages.length,
            onPageChanged: (value) {
              setState(() => _currentPage = value);
            },
            itemBuilder: (_, index) => _pages[index],
          ),

          // ⚪ Smooth Indicator
          Positioned(
            left: 0,
            right: 0,
            bottom: 150,
            child: Center(
              child: SmoothPageIndicator(
                controller: _pageController,
                count: _pages.length,
                effect: const ExpandingDotsEffect(
                  dotHeight: 10,
                  dotWidth: 10,
                  activeDotColor: Colors.white,
                  dotColor: Colors.white38,
                ),
              ),
            ),
          ),

          // 🧊 Bottom Glass Panel
          Positioned(
            left: 20,
            right: 20,
            bottom: 40,
            child: Container(
                  child: _currentPage == _pages.length - 1
                      ? Center(
                          child: GestureDetector(
                            onTap: _next,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 25, vertical: 12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                "Get Started",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFF0500FF),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: _skip,
                              child: const Text(
                                "Skip",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: _next,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 25, vertical: 12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  "Next",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF0500FF),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                ),
              ),
        ],
      ),
    );
  }
}

class SplashComponent extends StatelessWidget {
  final String title;
  final String description;
  final String imagePath;

  const SplashComponent({
    required this.title,
    required this.description,
    required this.imagePath,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 🖼 Hero Image Fade Animation
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            child: Image.asset(imagePath, height: 320),
          ),
          const SizedBox(height: 35),

          // 🌟 Title
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 26,
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 15),

          // 📄 Description
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}
