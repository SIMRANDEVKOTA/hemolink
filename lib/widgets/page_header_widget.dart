import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/my_back_button.dart';
import 'package:material_ui/material_ui.dart';

//back button, title in the middle and optional step
class PageHeaderWidget extends StatelessWidget {
  const PageHeaderWidget({super.key, required this.title, this.step = ''});

  final String title;
  final String step;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const MyBackButton(),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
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
