import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:soft_sky/app.dart';

void main() {
  testWidgets('Soft Sky app builds', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: SoftSkyApp()));
    expect(find.text('Soft Sky'), findsOneWidget);
  });
}