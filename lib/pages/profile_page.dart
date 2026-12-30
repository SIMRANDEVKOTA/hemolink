import 'package:hemo_link/widgets/app_colors.dart';
import 'package:material_ui/material_ui.dart';

//profile tab
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // dummy data
  static const String name = 'Simran Devkota';
  static const String initials = 'SD';
  static const String bloodType = 'O−';
  static const int donations = 6;
  static const int livesHelped = 18;

  void showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Coming soon')));
  }

  void logOut(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, '/welcome', (route) => false);
  }

  // one of the three small boxes
  Widget statBox(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, color: AppColors.textGrey),
            ),
          ],
        ),
      ),
    );
  }

  // one row of the menu
  Widget menuRow(BuildContext context, String title) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 18),
      title: Text(
        title,
        style: const TextStyle(fontSize: 15, color: AppColors.text),
      ),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textGrey),
      onTap: () => showComingSoon(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    const divider = Divider(height: 1, color: AppColors.border);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Profile',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => showComingSoon(context),
                icon: const Icon(
                  Icons.settings_outlined,
                  color: AppColors.text,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              const CircleAvatar(
                radius: 34,
                backgroundColor: AppColors.primaryLight,
                child: Text(
                  initials,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.verified_user_outlined,
                          size: 15,
                          color: AppColors.success,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Verified donor',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.success,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => showComingSoon(context),
                icon: const Icon(
                  Icons.edit_outlined,
                  color: AppColors.textGrey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              statBox(bloodType, 'Blood type'),
              const SizedBox(width: 10),
              statBox('$donations', 'Donations'),
              const SizedBox(width: 10),
              statBox('$livesHelped', 'Lives helped'),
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
                  Icons.workspace_premium_outlined,
                  color: AppColors.primaryDark,
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Text(
                    'Silver donor · 4 more for Gold',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Material(
            color: Colors.white,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(color: AppColors.border),
            ),
            child: Column(
              children: [
                menuRow(context, 'Donation history'),
                divider,
                menuRow(context, 'My requests'),
                divider,
                menuRow(context, 'Availability'),
                divider,
                menuRow(context, 'Privacy & safety'),
                divider,
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 18),
                  horizontalTitleGap: 10,
                  leading: const Icon(Icons.logout, color: AppColors.critical),
                  title: const Text(
                    'Log out',
                    style: TextStyle(fontSize: 15, color: AppColors.critical),
                  ),
                  onTap: () => logOut(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
