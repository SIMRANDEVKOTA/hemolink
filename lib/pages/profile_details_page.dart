import 'package:flutter/services.dart';
import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/my_button_widget.dart';
import 'package:hemo_link/widgets/my_page_layout.dart';
import 'package:hemo_link/widgets/my_textformfield.dart';
import 'package:hemo_link/widgets/profile_header_widget.dart';
import 'package:material_ui/material_ui.dart';

class ProfileDetailsPage extends StatefulWidget {
  const ProfileDetailsPage({super.key});

  @override
  State<ProfileDetailsPage> createState() => _ProfileDetailsPageState();
}

class _ProfileDetailsPageState extends State<ProfileDetailsPage> {
  final _globalKey = GlobalKey<FormState>();

  final TextEditingController dobController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController lastDonationController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  final _gap = const SizedBox(height: 16);

  // open the date picker and put the date in the field
  Future<void> pickDate(
    TextEditingController controller,
    DateTime initialDate,
  ) async {
    final date = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1940),
      lastDate: DateTime.now(),
    );
    if (date == null || !mounted) return;

    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    controller.text = "$day / $month / ${date.year}";
  }

  Future<void> pickGender() async {
    final gender = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final item in ["Female", "Male", "Other"])
              ListTile(
                title: Text(item),
                onTap: () => Navigator.pop(context, item),
              ),
          ],
        ),
      ),
    );
    if (gender == null || !mounted) return;
    genderController.text = gender;
  }

  void finishSetup() {
    if (!_globalKey.currentState!.validate()) return;

    Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (route) => false);
  }

  @override
  void dispose() {
    dobController.dispose();
    genderController.dispose();
    weightController.dispose();
    lastDonationController.dispose();
    locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _globalKey,
        child: MyPageLayout(
          children: [
            const ProfileHeaderWidget(step: "2/2"),
            const SizedBox(height: 24),
            const Text(
              "A few details",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.5,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 24),
            MyTextFormFieldWidget(
              controller: dobController,
              labelText: "Date of birth",
              hintText: "DD / MM / YYYY",
              errorText: "Please select date of birth",
              readOnly: true,
              onTap: () => pickDate(dobController, DateTime(2000)),
            ),
            _gap,
            MyTextFormFieldWidget(
              controller: genderController,
              labelText: "Gender",
              hintText: "Select gender",
              errorText: "Please select gender",
              readOnly: true,
              onTap: pickGender,
            ),
            _gap,
            MyTextFormFieldWidget(
              controller: weightController,
              labelText: "Weight (kg)",
              hintText: "54",
              errorText: "Please enter weight",
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),
            _gap,
            // this field is optional
            MyTextFormFieldWidget(
              controller: lastDonationController,
              labelText: "Last donation",
              hintText: "Never donated",
              readOnly: true,
              onTap: () => pickDate(lastDonationController, DateTime.now()),
            ),
            _gap,
            MyTextFormFieldWidget(
              controller: locationController,
              labelText: "Location",
              hintText: "Baneshwor, Kathmandu",
              errorText: "Please enter your location",
            ),
            const Spacer(),
            const SizedBox(height: 24),
            MyButtonWidget(text: "Finish setup", onPresses: finishSetup),
          ],
        ),
      ),
    );
  }
}