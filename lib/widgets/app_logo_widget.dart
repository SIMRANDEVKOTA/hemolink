import 'package:hemo_link/widgets/app_colors.dart';
import 'package:material_ui/material_ui.dart';

//droplet icon inside a rounded box
class AppLogoWidget extends StatelessWidget {
  const AppLogoWidget({
    super.key,
    this.size = 40,
    this.backgroundColor = AppColors.primary,
    this.iconColor = Colors.white,
  });

  final double size;
  final Color backgroundColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Image.asset(
        "assets/icons/droplet.png",
        width: size * 0.5,
        height: size * 0.5,
        color: iconColor,
      ),
    );
  }
}