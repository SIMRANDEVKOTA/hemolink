import 'package:hemo_link/theme/app_theme.dart';
import 'package:hemo_link/widgets/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class MyButtonWidget extends StatelessWidget {
  const MyButtonWidget({
    super.key,
    required this.text,
    required this.onPresses,
    this.isOutlined = false,
    this.icon,
    this.iconAtEnd = false,
  });

  final String text;
  final VoidCallback onPresses;
  final bool isOutlined; //white button with border
  final IconData? icon;
  final bool iconAtEnd; //icon after the text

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
          padding: const EdgeInsets.symmetric(horizontal: 8),
          side: isOutlined ? const BorderSide(color: AppColors.border) : null,
          textStyle: const TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: onPresses,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null && !iconAtEnd) ...[
              Icon(icon, size: 18),
              const SizedBox(width: 6),
            ],
            Flexible(child: Text(text, overflow: TextOverflow.ellipsis)),
            if (icon != null && iconAtEnd) ...[
              const SizedBox(width: 4),
              Icon(icon, size: 18),
            ],
          ],
        ),
      ),
    );
  }
}
