import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/my_back_button.dart';
import 'package:hemo_link/widgets/my_button_widget.dart';
import 'package:hemo_link/widgets/my_page_layout.dart';
import 'package:hemo_link/widgets/my_textformfield.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _globalKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // check the fields, then go to the dashboard
  void login() {
    if (!_globalKey.currentState!.validate()) return;

    Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (route) => false);
  }

  void showComingSoon() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Coming soon")));
  }

  @override
  void dispose() {
    emailController.dispose();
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
              "Welcome back",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.5,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Log in to continue helping.",
              style: TextStyle(fontSize: 15, color: AppColors.textGrey),
            ),
            const SizedBox(height: 32),
            MyTextFormFieldWidget(
              controller: emailController,
              labelText: "Email or phone",
              hintText: "simran@email.com",
              errorText: "Please enter email or phone",
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 20),
            MyTextFormFieldWidget(
              controller: passwordController,
              labelText: "Password",
              hintText: "••••••••",
              errorText: "Please enter password",
              obscureText: true,
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                onPressed: showComingSoon,
                child: const Text("Forgot password?"),
              ),
            ),
            const Spacer(),
            const SizedBox(height: 24),
            MyButtonWidget(text: "Log in", onPresses: login),
            const SizedBox(height: 12),
            MyButtonWidget(
              text: "Continue with Google",
              isOutlined: true,
              onPresses: showComingSoon,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "New here?",
                  style: TextStyle(color: AppColors.textGrey),
                ),
                TextButton(
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.only(left: 4),
                    minimumSize: const Size(0, 36),
                  ),
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/signup');
                  },
                  child: const Text("Sign up"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}