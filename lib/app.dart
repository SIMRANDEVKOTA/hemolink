import 'package:material_ui/material_ui.dart';
import 'pages/splash_page.dart';
import 'pages/onboarding_page.dart';
import 'pages/welcome_page.dart';
import 'pages/login_page.dart';
import 'pages/signup_page.dart';
import 'pages/profile_blood_type_page.dart';
import 'pages/profile_details_page.dart';
import 'pages/dashboard_page.dart';
import 'widgets/app_colors.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BloodLink',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          surface: AppColors.background,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashPage(),
        '/onboarding': (context) => const OnboardingPage(),
        '/welcome': (context) => const WelcomePage(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/profile-blood-type': (context) => const ProfileBloodTypePage(),
        '/profile-details': (context) => const ProfileDetailsPage(),
        '/dashboard': (context) => const DashboardPage(),
      },
    );
  }
}