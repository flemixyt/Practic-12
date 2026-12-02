import 'package:flutter_test/flutter_test.dart';
import 'package:ui_components/ui_components.dart';
import 'package:flutter/material.dart';

void main() {
  test('SectionHeader создаётся', () {
    const widget = SectionHeader(title: 'Тест');
    expect(widget.title, 'Тест');
  });

  testWidgets('PrimaryButton рендерится и нажимается', (tester) async {
    var pressed = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PrimaryButton(label: 'ОК', onPressed: () => pressed = true),
        ),
      ),
    );
    expect(find.text('ОК'), findsOneWidget);
    await tester.tap(find.text('ОК'));
    expect(pressed, isTrue);
  });
}
