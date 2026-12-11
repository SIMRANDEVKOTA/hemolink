import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/my_button_widget.dart';
import 'package:hemo_link/widgets/onboarding_content_widget.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  // controls the swiping between slides
  final PageController pageController = PageController();

  // the slide showing now (0, 1, 2)
  int currentPage = 0;

  final List<OnboardingContentWidget> pages = const [
    OnboardingContentWidget(
      image: "assets/images/onboarding_find.png",
      title: "Find donors in minutes",
      description:
          "We match your request with verified donors nearby who share the right blood type.",
    ),
    OnboardingContentWidget(
      image: "assets/images/onboarding_respond.png",
      title: "Respond when it matters",
      description:
          "Get alerts for urgent requests near you and answer with a single tap.",
    ),
    OnboardingContentWidget(
      image: "assets/images/onboarding_safe.png",
      title: "Safe and private",
      description:
          "Your contact details are shared only when you choose to help.",
    ),
  ];

  void goToWelcome() {
    Navigator.pushReplacementNamed(context, '/welcome');
  }

  void next() {
    if (currentPage == pages.length - 1) {
      goToWelcome();
      return;
    }
    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                child: TextButton(
                  onPressed: goToWelcome,
                  child: const Text(
                    "Skip",
                    style: TextStyle(color: AppColors.textGrey),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView(
                controller: pageController,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                children: pages,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              child: Column(
                children: [
                  // page dots
                  Row(
                    children: List.generate(pages.length, (index) {
                      final isActive = index == currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.only(right: 6),
                        width: isActive ? 24 : 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: isActive ? AppColors.primary : AppColors.border,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 40),
                  MyButtonWidget(
                    text: currentPage == pages.length - 1
                        ? "Get started"
                        : "Next",
                    onPresses: next,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}