import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Lets equation text participate in the surrounding Flutter selection region.
class MathSelectionScope extends InheritedWidget {
  const MathSelectionScope({required super.child, super.key});

  static ({SelectionRegistrar registrar, Color color})? maybeOf(
    BuildContext context,
  ) {
    if (context.dependOnInheritedWidgetOfExactType<MathSelectionScope>() ==
        null)
      return null;
    final registrar = SelectionContainer.maybeOf(context);
    if (registrar == null) return null;
    return (
      registrar: registrar,
      color:
          DefaultSelectionStyle.of(context).selectionColor ??
          DefaultSelectionStyle.defaultColor,
    );
  }

  @override
  bool updateShouldNotify(MathSelectionScope oldWidget) => false;
}
