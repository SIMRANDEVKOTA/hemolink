import 'package:hemo_link/widgets/app_colors.dart';
import 'package:material_ui/material_ui.dart';

//icon inside soft pink circles
class PulseIconWidget extends StatelessWidget {
  const PulseIconWidget({super.key, required this.icon, this.size = 160});

  final IconData icon;
  final double size;

  Widget circle(double diameter, Color color, Widget child) {
    return Container(
      width: diameter,
      height: diameter,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return circle(
      size,
      AppColors.primaryLight.withValues(alpha: 0.5),
      circle(
        size * 0.7,
        AppColors.primaryLight,
        circle(
          size * 0.42,
          AppColors.primary,
          Icon(icon, size: size * 0.2, color: Colors.white),
        ),
      ),
    );
  }
}
