import 'dart:async';

import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/app_logo_widget.dart';
import 'package:material_ui/material_ui.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _timer;


  @override
  void initState() {
    super.initState();
    // go to onboarding after 2 seconds
    _timer = Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, '/onboarding');
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Container(
          width: double.infinity,
          color: AppColors.primary,
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppLogoWidget(
                size: 88,
                backgroundColor: Colors.white,
                iconColor: AppColors.primary,
              ),
              SizedBox(height: 24),
              Text(
                "BloodLink",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "Connect. Respond. Save.",
                style: TextStyle(fontSize: 15, color: AppColors.primaryLight),
              ),
            ],
          ),
        ),
      ),
    );
  }
}