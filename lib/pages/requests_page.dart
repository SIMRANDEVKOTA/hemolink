import 'package:hemo_link/data/dummy_data.dart';
import 'package:hemo_link/models/blood_request.dart';
import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/request_card_widget.dart';
import 'package:material_ui/material_ui.dart';

//requests tab with a filter
class RequestsPage extends StatefulWidget {
  const RequestsPage({super.key});

  @override
  State<RequestsPage> createState() => _RequestsPageState();
}

class _RequestsPageState extends State<RequestsPage> {
  Urgency? filter; // null means show all

  Widget filterChip(String text, Urgency? value) {
    return ChoiceChip(
      label: Text(text),
      selected: filter == value,
      selectedColor: AppColors.primaryLight,
      backgroundColor: Colors.white,
      showCheckmark: false,
      onSelected: (_) {
        setState(() {
          filter = value;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final requests = DummyData.requests
        .where((request) => filter == null || request.urgency == filter)
        .toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        children: [
          const Text(
            'Requests',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w600,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: [
              filterChip('All', null),
              for (final urgency in Urgency.values)
                filterChip(urgency.label, urgency),
            ],
          ),
          const SizedBox(height: 16),
          for (final request in requests) ...[
            RequestCardWidget(request: request),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}
