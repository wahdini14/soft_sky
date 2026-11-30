import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:soft_sky/app.dart';

void main() {
  testWidgets('App membuka halaman Home', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: SoftSkyApp()));
    await tester.pumpAndSettle();
    expect(find.text('Home'), findsWidgets);
  });
}
