import 'package:hemo_link/pages/request_form_page.dart';
import 'package:hemo_link/models/blood_request.dart';
import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/blood_type_widget.dart';
import 'package:hemo_link/widgets/my_button_widget.dart';
import 'package:hemo_link/widgets/my_page_layout.dart';
import 'package:hemo_link/widgets/page_header_widget.dart';
import 'package:material_ui/material_ui.dart';

//request blood, step 1 of 2
class RequestBloodPage extends StatefulWidget {
  const RequestBloodPage({super.key});

  @override
  State<RequestBloodPage> createState() => _RequestBloodPageState();
}

class _RequestBloodPageState extends State<RequestBloodPage> {
  String bloodType = 'O−';
  Urgency urgency = Urgency.critical;
  int units = 2;

  Widget bloodRow(List<String> types) {
    return Row(
      children: [
        for (int i = 0; i < types.length; i++) ...[
          if (i > 0) const SizedBox(width: 10),
          Expanded(
            child: BloodTypeWidget(
              text: types[i],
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

  Widget urgencyButton(Urgency value) {
    final isSelected = urgency == value;

    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
        backgroundColor: isSelected ? AppColors.criticalLight : Colors.white,
        foregroundColor: isSelected ? AppColors.critical : AppColors.textGrey,
        side: BorderSide(
          color: isSelected ? AppColors.critical : AppColors.border,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      onPressed: () {
        setState(() {
          urgency = value;
        });
      },
      child: Text(value.label),
    );
  }

  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 28, bottom: 14),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: AppColors.text,
        ),
      ),
    );
  }

  void next() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RequestFormPage(
          bloodType: bloodType,
          urgency: urgency,
          units: units,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MyPageLayout(
        children: [
          const PageHeaderWidget(title: 'Request blood', step: '1/2'),
          sectionTitle('Blood type needed'),
          bloodRow(const ['A+', 'A−', 'B+', 'B−']),
          const SizedBox(height: 10),
          bloodRow(const ['O+', 'O−', 'AB+', 'AB−']),
          sectionTitle('Urgency'),
          Row(
            children: [
              for (final value in Urgency.values) ...[
                if (value != Urgency.critical) const SizedBox(width: 10),
                Expanded(child: urgencyButton(value)),
              ],
            ],
          ),
          sectionTitle('Units needed'),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                IconButton(
                  // null disables the button, so units cannot go below 1
                  onPressed: units > 1 ? () => setState(() => units--) : null,
                  icon: const Icon(Icons.remove),
                ),
                Expanded(
                  child: Text(
                    '$units',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: units < 10 ? () => setState(() => units++) : null,
                  color: AppColors.primary,
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ),
          const Spacer(),
          const SizedBox(height: 24),
          MyButtonWidget(text: 'Next', onPresses: next),
        ],
      ),
    );
  }
}
