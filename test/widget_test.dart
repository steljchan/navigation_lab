import 'package:flutter_test/flutter_test.dart';
import 'package:navigation_lab/main.dart';

void main() {
  testWidgets('Navigation test', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(MyApp());

    // Pastikan First Screen muncul
    expect(find.text('First Screen'), findsOneWidget);
    expect(find.text('Second Screen'), findsNothing);

    // Tekan tombol untuk pindah ke Second Screen
    await tester.tap(find.text('Go to Second Screen'));
    await tester.pumpAndSettle();

    // Pastikan pindah ke Second Screen
    expect(find.text('Second Screen'), findsOneWidget);
    expect(find.text('First Screen'), findsNothing);

    // Tekan tombol Go Back
    await tester.tap(find.text('Go Back'));
    await tester.pumpAndSettle();

    // Pastikan kembali ke First Screen
    expect(find.text('First Screen'), findsOneWidget);
  });
}
