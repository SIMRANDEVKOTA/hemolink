import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/app_logo_widget.dart';
import 'package:hemo_link/widgets/my_page_layout.dart';
import 'package:material_ui/material_ui.dart';

//empty dashboard
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MyPageLayout(
        children: [
          Row(
            children: [
              const AppLogoWidget(),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  "BloodLink",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
              ),
              Image.asset(
                "assets/icons/bell.png",
                width: 24,
                color: AppColors.text,
              ),
            ],
          ),
          const Spacer(),
          const Center(
            child: Column(
              children: [
                AppLogoWidget(
                  size: 96,
                  backgroundColor: AppColors.primaryLight,
                  iconColor: AppColors.primary,
                ),
                SizedBox(height: 24),
                Text(
                  "No requests yet",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Blood requests near you will show up here.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: AppColors.textGrey),
                ),
              ],
            ),
          ),
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}