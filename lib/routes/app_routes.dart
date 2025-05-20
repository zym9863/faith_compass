import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/content_library_screen.dart';
import '../screens/journal_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/content_detail_screen.dart';
import '../screens/journal_detail_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/onboarding_screen.dart';
import '../models/content.dart';
import '../models/journal.dart';

class AppRoutes {
  static const String home = '/';
  static const String contentLibrary = '/content-library';
  static const String journal = '/journal';
  static const String profile = '/profile';
  static const String contentDetail = '/content-detail';
  static const String journalDetail = '/journal-detail';
  static const String settings = '/settings';
  static const String onboarding = '/onboarding';

  static final Map<String, WidgetBuilder> routes = {
    home: (context) => const HomeScreen(),
    contentLibrary: (context) => const ContentLibraryScreen(),
    journal: (context) => const JournalScreen(),
    profile: (context) => const ProfileScreen(),
    settings: (context) => const SettingsScreen(),
    onboarding: (context) => const OnboardingScreen(),
  };

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case contentDetail:
        final content = settings.arguments as Content?;
        return MaterialPageRoute(
          builder: (context) => ContentDetailScreen(content: content),
        );
      case journalDetail:
        if (settings.arguments is Journal) {
          return MaterialPageRoute(
            builder: (context) => JournalDetailScreen(
              journal: settings.arguments as Journal,
            ),
          );
        } else if (settings.arguments is Map<String, dynamic>) {
          return MaterialPageRoute(
            builder: (context) => JournalDetailScreen(
              args: settings.arguments as Map<String, dynamic>,
            ),
          );
        }
        return MaterialPageRoute(
          builder: (context) => const JournalDetailScreen(),
        );
      default:
        return MaterialPageRoute(
          builder: (context) => const Scaffold(
            body: Center(
              child: Text('页面不存在'),
            ),
          ),
        );
    }
  }
}
