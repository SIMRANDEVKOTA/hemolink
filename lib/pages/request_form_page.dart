import 'package:hemo_link/pages/finding_donors_page.dart';
import 'package:hemo_link/models/blood_request.dart';
import 'package:hemo_link/widgets/my_button_widget.dart';
import 'package:hemo_link/widgets/my_page_layout.dart';
import 'package:hemo_link/widgets/my_textformfield.dart';
import 'package:hemo_link/widgets/page_header_widget.dart';
import 'package:material_ui/material_ui.dart';

//request blood, step 2 of 2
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

  // filled with dummy data
  final nameController = TextEditingController(text: 'Anita Sharma');
  final hospitalController = TextEditingController(
    text: 'Bir Hospital, Kathmandu',
  );
  final neededByController = TextEditingController(text: 'Today, 6:00 PM');
  final contactController = TextEditingController(text: '+977 98XXXXXXXX');
  final noteController = TextEditingController();

  final _gap = const SizedBox(height: 16);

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
              errorText: 'Please enter patient name',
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
              errorText: 'Please enter contact number',
              keyboardType: TextInputType.phone,
            ),
            _gap,
            // this field is optional
            MyTextFormFieldWidget(
              controller: noteController,
              labelText: 'Note for donors',
              hintText: 'Surgery scheduled this evening...',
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
