import 'package:flutter/widgets.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final enabled in [false, true]) {
    testWidgets(
      'registers symbols and shaped text when selection is $enabled',
      (tester) async {
        final math = Math.tex(
          r'x+\text{مرحبا}',
          textStyle: const TextStyle(fontSize: 16, color: Color(0xFF000000)),
        );
        await tester.pumpWidget(
          WidgetsApp(
            color: const Color(0xFFFFFFFF),
            builder: (_, _) => Overlay.wrap(
              child: SelectableRegion(
                selectionControls: emptyTextSelectionControls,
                child: enabled ? MathSelectionScope(child: math) : math,
              ),
            ),
          ),
        );
        final glyphs = tester.widgetList<RichText>(
          find.descendant(
            of: find.byType(Math),
            matching: find.byType(RichText),
          ),
        );
        expect(
          glyphs.map((text) => text.text.toPlainText()),
          containsAll(['x', 'مرحبا']),
        );
        for (final text in glyphs) {
          expect(text.selectionRegistrar, enabled ? isNotNull : isNull);
        }
      },
    );
  }
}
