import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ungal_thittam/firebase_options.dart';
import 'core/theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/scheme_provider.dart';
import 'providers/profile_provider.dart';
import 'providers/ai_provider.dart';
import 'screens/ai/ai_chat_screen.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/profile_setup/profile_setup_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/schemes/all_schemes_screen.dart';
import 'screens/schemes/scheme_detail_screen.dart';
import 'screens/schemes/category_schemes_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/admin/admin_scheme_screen.dart';
import 'screens/recommendations/find_schemes_screen.dart';
import 'core/constants/app_routes.dart';
import 'models/scheme_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Firebase initialization error: $e');
  }

  runApp(const UngalThittamApp());
}

class UngalThittamApp extends StatelessWidget {
  const UngalThittamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
        ChangeNotifierProvider(create: (_) => SchemeProvider()),
        ChangeNotifierProvider(create: (_) => AIProvider()),
      ],
      child: MaterialApp(
        title: 'Ungal Thittam',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: AppRoutes.splash,
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case AppRoutes.splash:
              return MaterialPageRoute(
                  builder: (_) => const SplashScreen());
            case AppRoutes.login:
              return MaterialPageRoute(
                  builder: (_) => const LoginScreen());
            case AppRoutes.profileSetup:
              return MaterialPageRoute(
                  builder: (_) => const ProfileSetupScreen());
            case AppRoutes.home:
              return MaterialPageRoute(
                  builder: (_) => const HomeScreen());
            case AppRoutes.allSchemes:
              return MaterialPageRoute(
                  builder: (_) => const AllSchemesScreen());
            case AppRoutes.schemeDetail:
              final scheme = settings.arguments as SchemeModel;
              return MaterialPageRoute(
                  builder: (_) => SchemeDetailScreen(scheme: scheme));
            case AppRoutes.categorySchemes:
              final category = settings.arguments as SchemeCategory;
              return MaterialPageRoute(
                  builder: (_) =>
                      CategorySchemesScreen(category: category));
            case AppRoutes.profile:
              return MaterialPageRoute(
                  builder: (_) => const ProfileScreen());
            case AppRoutes.aiChat:
              return MaterialPageRoute(
                  builder: (_) => const AIChatScreen());
            case AppRoutes.adminSchemes:
              return MaterialPageRoute(
                  builder: (_) => const AdminSchemeScreen());
            case AppRoutes.findSchemes:
              return MaterialPageRoute(
                  builder: (_) => const FindSchemesScreen());
            default:
              return MaterialPageRoute(
                  builder: (_) => const SplashScreen());
          }
        },
      ),
    );
  }
}
