// test/widget_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hyperlocal_mitra/app.dart';

void main() {
  testWidgets('Mitra App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: HyperlocalMitraApp()));
    expect(find.byType(HyperlocalMitraApp), findsOneWidget);
  });
}
