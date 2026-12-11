import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/my_back_button.dart';
import 'package:hemo_link/widgets/my_button_widget.dart';
import 'package:hemo_link/widgets/my_page_layout.dart';
import 'package:hemo_link/widgets/my_textformfield.dart';
import 'package:material_ui/material_ui.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _globalKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isAgreed = false;

  final _gap = const SizedBox(height: 16);

  // check the fields, then go to profile setup
  void signup() {
    if (!_globalKey.currentState!.validate()) return;

    if (!isAgreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please agree to Terms & Privacy")),
      );
      return;
    }

    Navigator.pushNamed(context, '/profile-blood-type');
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _globalKey,
        child: MyPageLayout(
          children: [
            const MyBackButton(),
            const SizedBox(height: 24),
            const Text(
              "Create account",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.5,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 24),
            MyTextFormFieldWidget(
              controller: nameController,
              labelText: "Full name",
              hintText: "Simran Devkota",
              errorText: "Please enter your name",
              keyboardType: TextInputType.name,
            ),
            _gap,
            MyTextFormFieldWidget(
              controller: emailController,
              labelText: "Email",
              hintText: "simran@email.com",
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                final email = value?.trim() ?? "";
                if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
                  return "Please enter a valid email";
                }
                return null;
              },
            ),
            _gap,
            MyTextFormFieldWidget(
              controller: phoneController,
              labelText: "Phone",
              hintText: "+977 98XXXXXXXX",
              errorText: "Please enter phone number",
              keyboardType: TextInputType.phone,
            ),
            _gap,
            MyTextFormFieldWidget(
              controller: passwordController,
              labelText: "Password",
              hintText: "••••••••",
              obscureText: true,
              validator: (value) {
                if (value == null || value.length < 8) {
                  return "Password must be at least 8 characters";
                }
                return null;
              },
            ),
            _gap,
            Row(
              children: [
                SizedBox(
                  width: 18,
                  height: 18,
                  child: Checkbox(
                    value: isAgreed,
                    activeColor: AppColors.primary,
                    onChanged: (value) {
                      setState(() {
                        isAgreed = value ?? false;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 10),
                const Text(
                  "I agree to Terms & Privacy",
                  style: TextStyle(fontSize: 13, color: AppColors.textGrey),
                ),
              ],
            ),
            const Spacer(),
            const SizedBox(height: 24),
            MyButtonWidget(text: "Continue", onPresses: signup),
          ],
        ),
      ),
    );
  }
}