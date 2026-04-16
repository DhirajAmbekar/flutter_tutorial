import 'package:flutter_test/flutter_test.dart';

import 'package:hello_flutter/main.dart';

void main() {
  testWidgets('Portfolio gallery renders expected content', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Portfolio'), findsOneWidget);
    expect(find.text('Selected work and visual explorations.'), findsOneWidget);
    expect(find.text('Northstar visual refresh'), findsOneWidget);
    expect(find.text('Health tracking app concept'), findsOneWidget);
    expect(find.text('Brand Identity'), findsOneWidget);
    expect(find.text('Mobile UI'), findsOneWidget);
    expect(find.byType(PortfolioCard), findsNWidgets(6));
  });
}
