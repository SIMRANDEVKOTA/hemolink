import 'package:hemo_link/pages/alerts_page.dart';
import 'package:hemo_link/pages/dashboard_page.dart';
import 'package:hemo_link/pages/nearby_page.dart';
import 'package:hemo_link/pages/profile_page.dart';
import 'package:hemo_link/pages/requests_page.dart';
import 'package:hemo_link/widgets/bottom_nav_widget.dart';
import 'package:material_ui/material_ui.dart';

//holds the 5 tabs and the bottom navigation bar
class MainPage extends StatefulWidget {
  const MainPage({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  late int currentIndex = widget.initialIndex;

  void changeTab(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack keeps each tab as it was
      body: IndexedStack(
        index: currentIndex,
        children: [
          DashboardPage(onChangeTab: changeTab),
          const RequestsPage(),
          const NearbyPage(),
          const AlertsPage(),
          const ProfilePage(),
        ],
      ),
      bottomNavigationBar: BottomNavWidget(
        currentIndex: currentIndex,
        onTap: changeTab,
      ),
    );
  }
}
