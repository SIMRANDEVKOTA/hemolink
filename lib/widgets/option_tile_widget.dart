import 'package:hemo_link/widgets/app_colors.dart';
import 'package:material_ui/material_ui.dart';

//option under "I want to"
class OptionTileWidget extends StatelessWidget {
  const OptionTileWidget({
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
      color: isSelected ? AppColors.primaryLight : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isSelected ? AppColors.primary : AppColors.border,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onPresses,
        child: Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 15,
                    color: isSelected ? AppColors.primary : AppColors.textGrey,
                  ),
                ),
              ),
              if (isSelected)
                Image.asset(
                  "assets/icons/check.png",
                  width: 18,
                  color: AppColors.primary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}