import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Map<String, dynamic>> onboardingData = [
    {
      'color': const Color(0xFFF8B8D3), // Light pink (matching splash screen)
      'title': 'Welcome to MoodMotion',
      'subtitle': 'Your personal emotion tracking companion',
      'icon': Icons.favorite,
    },
    {
      'color': const Color(0xFFC82758), // Strong pink
      'title': 'Track Your Emotions',
      'subtitle': 'Record and understand your daily mood patterns',
      'icon': Icons.psychology,
    },
    {
      'color': const Color(0xFF000000), // Black
      'title': 'Start Your Journey',
      'subtitle': 'Begin your path to emotional well-being',
      'icon': Icons.rocket_launch,
    },
  ];

  void _nextPage() {
    if (_currentIndex < onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, '/signup');
    }
  }

  Widget _buildPage(Map<String, dynamic> pageData) {
    return Container(
      color: pageData['color'],
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            pageData['icon'],
            size: 100,
            color: Colors.white,
          ),
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Text(
              pageData['title'],
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: Text(
              pageData['subtitle'],
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        onboardingData.length,
        (index) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: _currentIndex == index ? 24 : 8,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 30),
      child: ElevatedButton(
        onPressed: _nextPage,
        style: ElevatedButton.styleFrom(
          backgroundColor: _currentIndex == onboardingData.length - 1 
              ? const Color(0xFFC82758)
              : Colors.white,
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          _currentIndex == onboardingData.length - 1 ? 'Get Started' : 'Next',
          style: TextStyle(
            fontSize: 18,
            color: _currentIndex == onboardingData.length - 1 
                ? Colors.white
                : const Color(0xFFC82758),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: onboardingData.length,
            onPageChanged: (index) => setState(() => _currentIndex = index),
            itemBuilder: (context, index) => _buildPage(onboardingData[index]),
          ),
          Positioned(
            bottom: 120,
            left: 0,
            right: 0,
            child: _buildPageIndicator(),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildNavigationButton(),
          ),
        ],
      ),
    );
  }
}
