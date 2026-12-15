import 'package:flutter_test/flutter_test.dart';

import 'package:exam_schedule/main.dart';

void main() {
  testWidgets('Почетниот екран го прикажува насловот и бројот на испити', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Распоред за испити - 233049'), findsOneWidget);
    expect(find.text('Вкупно испити'), findsOneWidget);
    expect(find.text('12'), findsOneWidget);
  });
}
