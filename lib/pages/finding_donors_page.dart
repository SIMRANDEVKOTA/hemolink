import 'dart:async';

import 'package:hemo_link/pages/donor_matched_page.dart';
import 'package:hemo_link/widgets/app_card_widget.dart';
import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/my_button_widget.dart';
import 'package:hemo_link/widgets/my_page_layout.dart';
import 'package:hemo_link/widgets/pulse_icon_widget.dart';
import 'package:material_ui/material_ui.dart';

//waiting screen after posting a request
class FindingDonorsPage extends StatefulWidget {
  const FindingDonorsPage({super.key, required this.bloodType});

  final String bloodType;

  @override
  State<FindingDonorsPage> createState() => _FindingDonorsPageState();
}

class _FindingDonorsPageState extends State<FindingDonorsPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // dummy: a donor accepts after 4 seconds
    _timer = Timer(const Duration(seconds: 4), () {
      if (!mounted) return;
      // remove the request forms, so back goes to the dashboard
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => DonorMatchedPage(bloodType: widget.bloodType),
        ),
        (route) => route.isFirst,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget countRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textGrey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MyPageLayout(
        children: [
          const SizedBox(height: 48),
          const Center(child: PulseIconWidget(icon: Icons.water_drop_outlined)),
          const SizedBox(height: 32),
          const Center(
            child: Text(
              'Finding donors...',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              'Alerting 14 matched ${widget.bloodType} donors within 10 km.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textGrey),
            ),
          ),
          const SizedBox(height: 24),
          AppCardWidget(
            child: Column(
              children: [countRow('Notified', '14'), countRow('Viewed', '6')],
            ),
          ),
          const Spacer(),
          const SizedBox(height: 24),
          MyButtonWidget(
            text: 'Cancel request',
            isOutlined: true,
            onPresses: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
