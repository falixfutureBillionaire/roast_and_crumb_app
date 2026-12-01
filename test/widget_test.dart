import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uts_pemmob2_falix/main.dart';

void main() {
  testWidgets('Roast & Crumb single screen renders menu and filters', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: RoastAndCrumbApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Roast & Crumb Roastery'), findsOneWidget);
    expect(find.text('All Menu'), findsOneWidget);
    expect(find.text('Caramel Velvet Latte'), findsOneWidget);
  });
}
