import 'package:flutter/material.dart';

final Color activeWhite = Colors.white70;
final Color inactiveWhite = Colors.white60;

final double _iconSize = 20;
final double _dropdownRadius = 15;
final Color _splashColor = Colors.grey.shade600;

final ThemeData defaultLightTheme = _buildTheme(brightness: Brightness.light);

final ThemeData defaultDarkTheme = _buildTheme(brightness: Brightness.dark);

ThemeData _buildTheme({required Brightness brightness}) => ThemeData(
  fontFamily: "Figtree",
  brightness: brightness,
  iconTheme: _iconThemeData(),
  iconButtonTheme: _iconButtonThemeData(),
  dropdownMenuTheme: _dropdownMenuThemeData(),
  cardTheme: _cardThemeData(),
  appBarTheme: _appBarTheme(),
  splashColor: _splashColor,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.white,
    brightness: brightness,
    secondary: Colors.grey,
    tertiary: brightness == Brightness.light ? Colors.black38 : Colors.white38,
  ),
);

IconThemeData _iconThemeData() => IconThemeData(size: _iconSize);

IconButtonThemeData _iconButtonThemeData() => IconButtonThemeData(
  style: ButtonStyle(iconSize: WidgetStatePropertyAll(_iconSize)),
);

DropdownMenuThemeData _dropdownMenuThemeData() => DropdownMenuThemeData(
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(_dropdownRadius),
    ),
  ),
);

CardThemeData _cardThemeData() => CardThemeData(
  clipBehavior: Clip.hardEdge,
  surfaceTintColor: Colors.transparent,
);

AppBarTheme _appBarTheme() => AppBarTheme(
  scrolledUnderElevation: 0,
  surfaceTintColor: Colors.transparent,
);
