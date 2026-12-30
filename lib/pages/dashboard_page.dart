import 'package:hemo_link/data/dummy_data.dart';
import 'package:hemo_link/pages/request_blood_page.dart';
import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/app_logo_widget.dart';
import 'package:hemo_link/widgets/request_card_widget.dart';
import 'package:material_ui/material_ui.dart';

//home tab
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key, required this.onChangeTab});

  final ValueChanged<int> onChangeTab;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
        children: [
          Row(
            children: [
              const AppLogoWidget(),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'BloodLink',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => onChangeTab(3),
                icon: const Icon(
                  Icons.notifications_none,
                  color: AppColors.text,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          const Text(
            'Hi ${DummyData.userName},\nready to help?',
            style: TextStyle(
              fontSize: 26,
              height: 1.25,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.5,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _ActionCard(
                  icon: Icons.add,
                  text: 'Request\nBlood',
                  isFilled: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RequestBloodPage(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ActionCard(
                  icon: Icons.volunteer_activism_outlined,
                  text: 'Donate\nBlood',
                  onTap: () => onChangeTab(1),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  color: AppColors.primaryDark,
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Next eligible donation',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primaryDark,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        '${DummyData.nextDonationDate} · '
                        '${DummyData.nextDonationDays} days',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const Text(
            'Near you',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 14),
          for (final request in DummyData.requests) ...[
            RequestCardWidget(request: request),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

//Request Blood and Donate Blood boxes
class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.icon,
    required this.text,
    required this.onTap,
    this.isFilled = false,
  });

  final IconData icon;
  final String text;
  final VoidCallback onTap;
  final bool isFilled;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isFilled ? AppColors.primary : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isFilled ? AppColors.primary : AppColors.border,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: isFilled ? Colors.white : AppColors.primary),
              const SizedBox(height: 36),
              Text(
                text,
                style: TextStyle(
                  fontSize: 17,
                  height: 1.45,
                  fontWeight: FontWeight.w600,
                  color: isFilled ? Colors.white : AppColors.text,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
