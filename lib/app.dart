import 'package:material_ui/material_ui.dart';

import 'pages/login_page.dart';
import 'pages/main_page.dart';
import 'pages/onboarding_page.dart';
import 'pages/profile_blood_type_page.dart';
import 'pages/profile_details_page.dart';
import 'pages/signup_page.dart';
import 'pages/splash_page.dart';
import 'pages/welcome_page.dart';
import 'theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BloodLink',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashPage(),
        '/onboarding': (context) => const OnboardingPage(),
        '/welcome': (context) => const WelcomePage(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/profile-blood-type': (context) => const ProfileBloodTypePage(),
        '/profile-details': (context) => const ProfileDetailsPage(),
        '/dashboard': (context) => const MainPage(),
      },
    );
  }
}
