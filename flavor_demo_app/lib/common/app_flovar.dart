import 'package:flavor_demo_app/enums.dart' show AppFlavor;

class AppConfig {
  final AppFlavor flavor;
  final String apiBaseUrl;
  final String appTitle;

  // Internal private constructor ensuring absolute immutability
  const AppConfig._({
    required this.flavor,
    required this.apiBaseUrl,
    required this.appTitle,
  });

  // Global static instance
  static late final AppConfig instance;

  // Called exactly once in main.dart before runApp()
  static void configure(String flavorString) {
    // Prevent accidental re-initialization in production
    if (_isInitialized) return;

    switch (flavorString) {
      case 'uat':
        instance = const AppConfig._(
          flavor: AppFlavor.uat,
          apiBaseUrl: 'https://uat-api.example.com',
          appTitle: '[UAT] My App',
        );
        break;
      case 'prod':
        instance = const AppConfig._(
          flavor: AppFlavor.prod,
          apiBaseUrl: 'https://api.example.com',
          appTitle: 'My App',
        );
        break;
      case 'dev':
      default:
        instance = const AppConfig._(
          flavor: AppFlavor.dev,
          apiBaseUrl: 'https://dev-api.example.com',
          appTitle: '[DEV] My App',
        );
        break;
    }
    _isInitialized = true;
  }

  static bool _isInitialized = false;
}
