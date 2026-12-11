import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/app_logo_widget.dart';
import 'package:hemo_link/widgets/my_button_widget.dart';
import 'package:hemo_link/widgets/my_page_layout.dart';
import 'package:material_ui/material_ui.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MyPageLayout(
        children: [
          const Row(
            children: [
              AppLogoWidget(),
              SizedBox(width: 10),
              Text(
                "BloodLink",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.text,
                ),
              ),
            ],
          ),
          const SizedBox(height: 80),
          const Text(
            "Every drop\nconnects a life.",
            style: TextStyle(
              fontSize: 32,
              height: 1.25,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.8,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "Join thousands of donors and\nrequesters across Nepal.",
            style: TextStyle(
              fontSize: 15,
              height: 1.4,
              color: AppColors.textGrey,
            ),
          ),

          // Welcome page image
          Expanded(
            child: Center(
              child: Image.asset(
                'assets/images/Unknown.png',
                width: double.infinity,
                height: 450,
                fit: BoxFit.contain,
              ),
            ),
          ),

          MyButtonWidget(
            text: "Create account",
            onPresses: () {
              Navigator.pushNamed(context, '/signup');
            },
          ),
          const SizedBox(height: 12),
          MyButtonWidget(
            text: "Log in",
            isOutlined: true,
            onPresses: () {
              Navigator.pushNamed(context, '/login');
            },
          ),
        ],
      ),
    );
  }
}