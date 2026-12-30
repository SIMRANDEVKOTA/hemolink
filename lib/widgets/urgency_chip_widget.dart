import 'package:hemo_link/models/blood_request.dart';
import 'package:hemo_link/widgets/app_colors.dart';
import 'package:material_ui/material_ui.dart';

//small colored label: Critical, Urgent or Scheduled
class UrgencyChipWidget extends StatelessWidget {
  const UrgencyChipWidget({super.key, required this.urgency});

  final Urgency urgency;

  @override
  Widget build(BuildContext context) {
    final (textColor, boxColor) = switch (urgency) {
      Urgency.critical => (AppColors.critical, AppColors.criticalLight),
      Urgency.urgent => (AppColors.urgent, AppColors.urgentLight),
      Urgency.scheduled => (AppColors.textGrey, AppColors.border),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: boxColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        urgency.label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
    );
  }
}
