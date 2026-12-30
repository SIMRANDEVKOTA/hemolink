import 'package:hemo_link/pages/request_detail_page.dart';
import 'package:hemo_link/models/blood_request.dart';
import 'package:hemo_link/widgets/app_card_widget.dart';
import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/blood_badge_widget.dart';
import 'package:hemo_link/widgets/urgency_chip_widget.dart';
import 'package:material_ui/material_ui.dart';

//one request in a list, opens the detail page when tapped
class RequestCardWidget extends StatelessWidget {
  const RequestCardWidget({super.key, required this.request});

  final BloodRequest request;

  @override
  Widget build(BuildContext context) {
    return AppCardWidget(
      padding: const EdgeInsets.all(12),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RequestDetailPage(request: request),
          ),
        );
      },
      child: Row(
        children: [
          BloodBadgeWidget(bloodType: request.bloodType),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  request.patientName,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${request.hospital} · ${request.distance} km',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textGrey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          UrgencyChipWidget(urgency: request.urgency),
        ],
      ),
    );
  }
}
