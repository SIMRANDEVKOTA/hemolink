import 'package:hemo_link/data/dummy_data.dart';
import 'package:hemo_link/widgets/app_card_widget.dart';
import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/blood_badge_widget.dart';
import 'package:hemo_link/widgets/my_button_widget.dart';
import 'package:material_ui/material_ui.dart';

//profile tab
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        children: [
          const Text(
            'Profile',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w600,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 16),
          const AppCardWidget(
            child: Row(
              children: [
                BloodBadgeWidget(bloodType: DummyData.userBloodType, size: 56),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DummyData.userFullName,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        DummyData.userLocation,
                        style: TextStyle(color: AppColors.textGrey),
                      ),
                      SizedBox(height: 2),
                      Text(
                        '${DummyData.userDonations} donations',
                        style: TextStyle(color: AppColors.success),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          MyButtonWidget(
            text: 'Log out',
            isOutlined: true,
            onPresses: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/welcome',
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}
