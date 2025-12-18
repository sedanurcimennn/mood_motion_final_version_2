import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/login_screen.dart';
import '../screens/emotion_selection_screen.dart';
import '../screens/profile_setup_screen.dart';
import '../screens/home_feed_screen.dart';
import '../screens/create_post_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/settings_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/': (context) => const SplashScreen(),
    '/onboarding': (context) => const OnboardingScreen(),
    '/signup': (context) => const SignUpScreen(),
    '/login': (context) => const LoginScreen(),
    '/emotion': (context) => const EmotionSelectionScreen(),
    '/profileSetup': (context) => const ProfileSetupScreen(),
    '/home': (context) => const HomeFeedScreen(),
    '/createPost': (context) => const CreatePostScreen(),
    '/profile': (context) => const ProfileScreen(),
    '/settings': (context) => const SettingsScreen(),
  };
}
