import 'package:hemo_link/data/dummy_data.dart';
import 'package:hemo_link/widgets/app_card_widget.dart';
import 'package:hemo_link/widgets/app_colors.dart';
import 'package:material_ui/material_ui.dart';

//alerts tab
class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        children: [
          const Text(
            'Alerts',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w600,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 16),
          for (final alert in DummyData.alerts) ...[
            AppCardWidget(
              child: Row(
                children: [
                  const Icon(
                    Icons.notifications_none,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text(alert)),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}
