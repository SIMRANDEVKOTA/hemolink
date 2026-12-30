import 'package:hemo_link/widgets/app_colors.dart';
import 'package:material_ui/material_ui.dart';

//font and theme for the whole app
class AppTheme {
  static const String fontFamily = 'Inter';

  static ThemeData get light {
    return ThemeData(
      fontFamily: fontFamily,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        surface: AppColors.background,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textGrey,
        selectedLabelStyle: TextStyle(fontFamily: fontFamily, fontSize: 11),
        unselectedLabelStyle: TextStyle(fontFamily: fontFamily, fontSize: 11),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
    );
  }
}
