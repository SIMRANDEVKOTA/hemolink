import 'package:hemo_link/widgets/app_colors.dart';
import 'package:material_ui/material_ui.dart';

//one blood type box
class BloodTypeWidget extends StatelessWidget {
  const BloodTypeWidget({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onPresses,
  });

  final String text;
  final bool isSelected;
  final VoidCallback onPresses;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.primary : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isSelected ? AppColors.primary : AppColors.border,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onPresses,
        child: SizedBox(
          height: 66,
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : AppColors.text,
              ),
            ),
          ),
        ),
      ),
    );
  }
}