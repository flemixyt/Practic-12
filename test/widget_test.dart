import 'package:flutter_test/flutter_test.dart';
import 'package:practic_12/main.dart';

void main() {
  testWidgets('Экран ассетов открывается', (tester) async {
    await tester.pumpWidget(const Practic12App());
    expect(find.text('Галерея (10 фото):'), findsOneWidget);
  });
}
