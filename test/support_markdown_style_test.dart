import 'package:elrs_mobile/src/features/support/presentation/support_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test(
    'support markdown uses the dark theme text colour, not a light default',
    () {
      final theme = ThemeData(brightness: Brightness.dark);
      final sheet = supportMarkdownStyleSheet(theme);
      final onSurface = theme.colorScheme.onSurface;

      expect(sheet.p?.color, onSurface);
      expect(sheet.listBullet?.color, onSurface);
      expect(sheet.code?.color, onSurface);
      expect(
        sheet.code?.backgroundColor,
        theme.colorScheme.surfaceContainerHighest,
      );
      expect(sheet.a?.color, theme.colorScheme.primary);
    },
  );
}
