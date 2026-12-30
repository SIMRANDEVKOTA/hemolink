import 'package:hemo_link/pages/main_page.dart';
import 'package:hemo_link/widgets/app_card_widget.dart';
import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/blood_badge_widget.dart';
import 'package:hemo_link/widgets/bottom_nav_widget.dart';
import 'package:hemo_link/widgets/my_button_widget.dart';
import 'package:hemo_link/widgets/my_page_layout.dart';
import 'package:hemo_link/widgets/pulse_icon_widget.dart';
import 'package:material_ui/material_ui.dart';

//shown when a donor accepts the request
class DonorMatchedPage extends StatelessWidget {
  const DonorMatchedPage({super.key, required this.bloodType});

  final String bloodType;

  // go back to the tabs and open the chosen one
  void openTab(BuildContext context, int index) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => MainPage(initialIndex: index)),
      (route) => false,
    );
  }

  Widget info(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppColors.textGrey),
        ),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MyPageLayout(
        children: [
          const SizedBox(height: 24),
          const Center(
            child: PulseIconWidget(
              icon: Icons.volunteer_activism_outlined,
              size: 130,
            ),
          ),
          const SizedBox(height: 24),
          const Center(
            child: Text(
              'Donor on the way',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              'Prakash accepted your $bloodType request.',
              style: const TextStyle(color: AppColors.textGrey),
            ),
          ),
          const SizedBox(height: 24),
          AppCardWidget(
            child: Column(
              children: [
                Row(
                  children: [
                    BloodBadgeWidget(bloodType: bloodType),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Prakash Rai',
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                          SizedBox(height: 2),
                          Row(
                            children: [
                              Icon(
                                Icons.verified_user_outlined,
                                size: 14,
                                color: AppColors.success,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Verified · 9 donations',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.success,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(height: 32, color: AppColors.border),
                Row(
                  children: [
                    Expanded(child: info('Arrival', '~18 min')),
                    Expanded(child: info('Distance', '3.4 km')),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: MyButtonWidget(
                  text: 'Call',
                  isOutlined: true,
                  icon: Icons.call_outlined,
                  onPresses: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Calling is coming soon')),
                    );
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: MyButtonWidget(
                  text: 'Track',
                  icon: Icons.chevron_right,
                  iconAtEnd: true,
                  onPresses: () => openTab(context, 2),
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: BottomNavWidget(
        currentIndex: 1,
        onTap: (index) => openTab(context, index),
      ),
    );
  }
}
