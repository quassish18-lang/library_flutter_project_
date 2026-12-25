import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_2/main.dart';

void main() {
  testWidgets('يعرض التطبيق واجهته', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: BorrowerApp()),
    );

    expect(find.text('الرئيسية'), findsOneWidget);
  });
}