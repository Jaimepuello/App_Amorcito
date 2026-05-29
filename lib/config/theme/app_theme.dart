import 'package:flutter/material.dart';

// despues del primer return

const Color _customColor = Color(0xFFE62CE9);
List<Color> _colorThemes = [
  _customColor,
  Colors.green,
  Colors.blue,
  Colors.yellow,
  Colors.red,
  Colors.deepPurple,
  Colors.tealAccent,
];

class AppTheme {
  final int themePosition;

  AppTheme({required this.themePosition})
    : assert(themePosition >= 0, 'El valor no puede ser menor a 0'),
      assert(
        themePosition < _colorThemes.length,
        'El valor no puede ser mayor a ${_colorThemes.length - 1}',
      );

  ThemeData theme() {
    // return ThemeData(); // correr vacio
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: _colorThemes[themePosition],
    );
  }
}
