import 'package:hemo_link/widgets/app_colors.dart';
import 'package:material_ui/material_ui.dart';

//pink box with the blood type
class BloodBadgeWidget extends StatelessWidget {
  const BloodBadgeWidget({super.key, required this.bloodType, this.size = 44});

  final String bloodType;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Text(
        bloodType,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.primaryDark,
        ),
      ),
    );
  }
}
