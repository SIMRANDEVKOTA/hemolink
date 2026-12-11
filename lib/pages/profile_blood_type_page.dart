import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/blood_type_widget.dart';
import 'package:hemo_link/widgets/my_button_widget.dart';
import 'package:hemo_link/widgets/my_page_layout.dart';
import 'package:hemo_link/widgets/option_tile_widget.dart';
import 'package:hemo_link/widgets/profile_header_widget.dart';
import 'package:material_ui/material_ui.dart';

class ProfileBloodTypePage extends StatefulWidget {
  const ProfileBloodTypePage({super.key});

  @override
  State<ProfileBloodTypePage> createState() => _ProfileBloodTypePageState();
}

class _ProfileBloodTypePageState extends State<ProfileBloodTypePage> {
  String? bloodType;
  String purpose = "Donate and request";

  // one row with 4 blood types
  Widget bloodRow(List<String> types) {
    return Row(
      children: [
        for (int i = 0; i < types.length; i++) ...[
          if (i > 0) const SizedBox(width: 10),
          Expanded(
            child: BloodTypeWidget(
              text: types[i].replaceAll("-", "−"),
              isSelected: bloodType == types[i],
              onPresses: () {
                setState(() {
                  bloodType = types[i];
                });
              },
            ),
          ),
        ],
      ],
    );
  }

  Widget purposeTile(String text) {
    return OptionTileWidget(
      text: text,
      isSelected: purpose == text,
      onPresses: () {
        setState(() {
          purpose = text;
        });
      },
    );
  }

  void next() {
    if (bloodType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select your blood type")),
      );
      return;
    }

    Navigator.pushNamed(context, '/profile-details');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MyPageLayout(
        children: [
          const ProfileHeaderWidget(step: "1/2"),
          const SizedBox(height: 24),
          const Text(
            "What's your blood type?",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.5,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 28),
          bloodRow(["A+", "A-", "B+", "B-"]),
          const SizedBox(height: 10),
          bloodRow(["O+", "O-", "AB+", "AB-"]),
          const SizedBox(height: 28),
          const Text(
            "I want to",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 10),
          purposeTile("Donate and request"),
          const SizedBox(height: 10),
          purposeTile("Only request"),
          const Spacer(),
          const SizedBox(height: 24),
          MyButtonWidget(text: "Next", onPresses: next),
        ],
      ),
    );
  }
}