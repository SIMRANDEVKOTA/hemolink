import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/my_back_button.dart';
import 'package:material_ui/material_ui.dart';

//back button, title and step (1/2)
class ProfileHeaderWidget extends StatelessWidget {
  const ProfileHeaderWidget({super.key, required this.step});

  final String step;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const MyBackButton(),
        const Expanded(
          child: Text(
            "Your profile",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.text,
            ),
          ),
        ),
        SizedBox(
          width: 32,
          child: Text(
            step,
            textAlign: TextAlign.right,
            style: const TextStyle(fontSize: 12, color: AppColors.textGrey),
          ),
        ),
      ],
    );
  }
}