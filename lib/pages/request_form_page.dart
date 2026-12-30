import 'package:hemo_link/models/blood_request.dart';
import 'package:hemo_link/pages/finding_donors_page.dart';
import 'package:hemo_link/widgets/my_button_widget.dart';
import 'package:hemo_link/widgets/my_page_layout.dart';
import 'package:hemo_link/widgets/my_textformfield.dart';
import 'package:hemo_link/widgets/page_header_widget.dart';
import 'package:material_ui/material_ui.dart';

// Request blood, step 2 of 2
class RequestFormPage extends StatefulWidget {
  const RequestFormPage({
    super.key,
    required this.bloodType,
    required this.urgency,
    required this.units,
  });

  final String bloodType;
  final Urgency urgency;
  final int units;

  @override
  State<RequestFormPage> createState() => _RequestFormPageState();
}

class _RequestFormPageState extends State<RequestFormPage> {
  final _globalKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final hospitalController = TextEditingController();
  final neededByController = TextEditingController();
  final contactController = TextEditingController();
  final noteController = TextEditingController();

  final _gap = const SizedBox(height: 16);

  String? validateName(String? value) {
    final name = value?.trim() ?? '';

    if (name.isEmpty) return 'Please enter patient name';

    if (name.length < 3 || RegExp(r'\d').hasMatch(name)) {
      return 'Please enter a valid name';
    }

    return null;
  }

  // Nepali mobile number validation
  String? validatePhone(String? value) {
    final phone = (value ?? '').replaceAll(RegExp(r'[\s-]'), '');

    if (phone.isEmpty) return 'Please enter contact number';

    if (!RegExp(r'^(\+977)?9[78]\d{8}$').hasMatch(phone)) {
      return 'Please enter a valid mobile number';
    }

    return null;
  }

  void postRequest() {
    if (!_globalKey.currentState!.validate()) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FindingDonorsPage(bloodType: widget.bloodType),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    hospitalController.dispose();
    neededByController.dispose();
    contactController.dispose();
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _globalKey,
        child: MyPageLayout(
          children: [
            const PageHeaderWidget(title: 'Request blood', step: '2/2'),

            const SizedBox(height: 24),

            MyTextFormFieldWidget(
              controller: nameController,
              labelText: 'Patient name',
              validator: validateName,
            ),

            _gap,

            MyTextFormFieldWidget(
              controller: hospitalController,
              labelText: 'Hospital',
              errorText: 'Please enter hospital',
            ),

            _gap,

            MyTextFormFieldWidget(
              controller: neededByController,
              labelText: 'Needed by',
              errorText: 'Please enter date and time',
            ),

            _gap,

            MyTextFormFieldWidget(
              controller: contactController,
              labelText: 'Contact number',
              keyboardType: TextInputType.phone,
              validator: validatePhone,
            ),

            _gap,

            // Optional field
            MyTextFormFieldWidget(
              controller: noteController,
              labelText: 'Note for donors',
              maxLines: 4,
            ),

            const Spacer(),

            const SizedBox(height: 24),

            MyButtonWidget(text: 'Post request', onPresses: postRequest),
          ],
        ),
      ),
    );
  }
}
