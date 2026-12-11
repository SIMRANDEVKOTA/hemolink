import 'package:hemo_link/widgets/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class MyButtonWidget extends StatelessWidget {
  const MyButtonWidget({
    super.key,
    required this.text,
    required this.onPresses,
    this.isOutlined = false,
  });

  final String text;
  final VoidCallback onPresses;
  final bool isOutlined; //white button with border

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isOutlined ? Colors.white : AppColors.primary,
          foregroundColor: isOutlined ? AppColors.text : Colors.white,
          elevation: 0,
          side: isOutlined ? const BorderSide(color: AppColors.border) : null,
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: onPresses,
        child: Text(text),
      ),
    );
  }
}