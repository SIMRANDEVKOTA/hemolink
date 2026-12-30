import 'package:hemo_link/data/dummy_data.dart';
import 'package:hemo_link/widgets/app_colors.dart';
import 'package:hemo_link/widgets/request_card_widget.dart';
import 'package:material_ui/material_ui.dart';

//nearby tab: a simple drawn map with one pin for each request
class NearbyPage extends StatefulWidget {
  const NearbyPage({super.key});

  @override
  State<NearbyPage> createState() => _NearbyPageState();
}

class _NearbyPageState extends State<NearbyPage> {
  int selected = 1; // which request is shown at the bottom

  // pin places: -1 is left/top and 1 is right/bottom
  static const List<Alignment> pinPlaces = [
    Alignment(-0.3, -0.45),
    Alignment(0.6, -0.55),
    Alignment(0.35, -0.15),
    Alignment(-0.1, 0.25),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ColoredBox(
        color: AppColors.mapBackground,
        child: Stack(
          children: [
            Positioned.fill(child: CustomPaint(painter: _GridPainter())),

            // you are here
            const Center(
              child: CircleAvatar(
                radius: 10,
                backgroundColor: Colors.white,
                child: CircleAvatar(radius: 5, backgroundColor: AppColors.text),
              ),
            ),

            for (int i = 0; i < DummyData.requests.length; i++)
              Align(
                alignment: pinPlaces[i % pinPlaces.length],
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selected = i;
                    });
                  },
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: selected == i
                        ? AppColors.primaryDark
                        : AppColors.primary,
                    child: const Icon(
                      Icons.water_drop_outlined,
                      size: 20,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

            Positioned(
              top: 12,
              left: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.near_me_outlined,
                      size: 18,
                      color: AppColors.textGrey,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Within 10 km',
                      style: TextStyle(color: AppColors.textGrey),
                    ),
                  ],
                ),
              ),
            ),

            Positioned(
              left: 20,
              right: 20,
              bottom: 20,
              child: RequestCardWidget(request: DummyData.requests[selected]),
            ),
          ],
        ),
      ),
    );
  }
}

//draws the grid lines of the map
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.border
      ..strokeWidth = 1;

    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
