import 'package:flutter_test/flutter_test.dart';
import 'package:hemo_link/pages/main_page.dart';
import 'package:hemo_link/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('dashboard shows dummy data and tabs work', (tester) async {
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const MainPage()),
    );

    expect(find.text('Near you'), findsOneWidget);
    expect(find.text('Anita Sharma'), findsOneWidget);

    await tester.tap(find.text('Alerts'));
    await tester.pumpAndSettle();

    expect(find.text('You can donate again soon'), findsOneWidget);
  });
}
