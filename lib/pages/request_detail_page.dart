import 'package:hemo_link/models/blood_request.dart';
import 'package:hemo_link/widgets/app_card_widget.dart';
import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/blood_badge_widget.dart';
import 'package:hemo_link/widgets/my_button_widget.dart';
import 'package:hemo_link/widgets/my_page_layout.dart';
import 'package:hemo_link/widgets/page_header_widget.dart';
import 'package:hemo_link/widgets/urgency_chip_widget.dart';
import 'package:material_ui/material_ui.dart';

//details of one request, donor can accept or decline
class RequestDetailPage extends StatelessWidget {
  const RequestDetailPage({super.key, required this.request});

  final BloodRequest request;

  Widget infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(label, style: const TextStyle(color: AppColors.textGrey)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  void accept(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Thank you! ${request.patientName} is notified.')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MyPageLayout(
        children: [
          const PageHeaderWidget(title: 'Request'),
          const SizedBox(height: 24),
          Row(
            children: [
              BloodBadgeWidget(bloodType: request.bloodType, size: 56),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.patientName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    UrgencyChipWidget(urgency: request.urgency),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          AppCardWidget(
            child: Column(
              children: [
                infoRow('Hospital', request.hospital),
                infoRow('Distance', '${request.distance} km'),
                infoRow('Units', '${request.units}'),
                infoRow('Needed by', request.neededBy),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '"${request.note}"',
              style: const TextStyle(height: 1.4, color: AppColors.primaryDark),
            ),
          ),
          const Spacer(),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: MyButtonWidget(
                  text: 'Decline',
                  isOutlined: true,
                  onPresses: () => Navigator.pop(context),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: MyButtonWidget(
                  text: 'I can donate',
                  onPresses: () => accept(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
