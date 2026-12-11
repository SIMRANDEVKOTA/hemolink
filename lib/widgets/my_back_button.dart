import 'package:hemo_link/widgets/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class MyBackButton extends StatelessWidget {
  const MyBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => Navigator.maybePop(context),
      child: SizedBox(
        width: 32,
        height: 40,
        child: Align(
          alignment: Alignment.centerLeft,
          child: Image.asset(
            "assets/icons/back.png",
            width: 24,
            color: AppColors.text,
          ),
        ),
      ),
    );
  }
}