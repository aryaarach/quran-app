import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

const Color purpleDark = Color(0xff431AA1);

const Color textColorDark = Color(0xfffafafa);
const Color backgroundLight = Color(0xfffaf8fc);
const Color backgroundDark = Color(0xff262626);

ThemeData themeDark = ThemeData(
    scaffoldBackgroundColor: backgroundDark,
    primaryColor: purpleDark,
    appBarTheme: const AppBarTheme(
      color: purpleDark,
      elevation: 0,
    ),
    textTheme: textThemeDark);

ThemeData themeLight = ThemeData(
  scaffoldBackgroundColor: backgroundLight,
  primaryColor: purpleDark,
  appBarTheme: const AppBarTheme(
    color: purpleDark,
    elevation: 0,
  ),
  textTheme: textThemeLight,
);

SvgTheme svgTheme = const SvgTheme();

const typeTheme = Typography.whiteMountainView;

TextTheme textThemeDark = TextTheme(
  bodyText1: typeTheme.bodyText1?.copyWith(fontSize: 16, color: Colors.white),
  bodyText2: typeTheme.bodyText2?.copyWith(fontSize: 14, color: Colors.white),
  headline1: typeTheme.headline1?.copyWith(fontSize: 32, color: Colors.white),
  headline2: typeTheme.headline2?.copyWith(fontSize: 28, color: Colors.white),
  headline3: typeTheme.headline3?.copyWith(fontSize: 24, color: Colors.white),
  headline4: typeTheme.headline4?.copyWith(fontSize: 21, color: Colors.white),
  headline5: typeTheme.headline5?.copyWith(fontSize: 18, color: Colors.white),
  headline6: typeTheme.headline6?.copyWith(fontSize: 16, color: Colors.white),
  subtitle1: typeTheme.subtitle1?.copyWith(fontSize: 24, color: Colors.white),
  subtitle2: typeTheme.subtitle2?.copyWith(fontSize: 21, color: Colors.white),
  bodyMedium: typeTheme.bodyMedium?.copyWith(fontSize: 14, color: Colors.grey),
);

TextTheme textThemeLight = TextTheme(
  bodyText1: typeTheme.bodyText1?.copyWith(fontSize: 16, color: Colors.black),
  bodyText2: typeTheme.bodyText2?.copyWith(fontSize: 14, color: Colors.black),
  headline1: typeTheme.headline1?.copyWith(fontSize: 32, color: Colors.black),
  headline2: typeTheme.headline2?.copyWith(fontSize: 28, color: Colors.black),
  headline3: typeTheme.headline3?.copyWith(fontSize: 24, color: Colors.black),
  headline4: typeTheme.headline4?.copyWith(fontSize: 21, color: Colors.black),
  headline5: typeTheme.headline5?.copyWith(fontSize: 18, color: Colors.black),
  headline6: typeTheme.headline6?.copyWith(fontSize: 16, color: Colors.black),
  subtitle1: typeTheme.subtitle1?.copyWith(fontSize: 24, color: Colors.black),
  subtitle2: typeTheme.subtitle2?.copyWith(fontSize: 21, color: Colors.black),
  // bodyLarge: typeTheme.bodyLarge?.copyWith(fontSize: 14, color: Colors.black),
  // bodyMedium: typeTheme.bodyMedium?.copyWith(fontSize: 14, color: Colors.grey),
  // bodySmall: typeTheme.bodySmall?.copyWith(fontSize: 14, color: Colors.grey),
  // caption: typeTheme.caption?.copyWith(color: Colors.black),
  // titleLarge: typeTheme.titleLarge?.copyWith(color: Colors.black),
  // titleMedium: typeTheme.titleMedium?.copyWith(color: Colors.black),
  // titleSmall: typeTheme.titleSmall?.copyWith(color: Colors.black),
  // displayLarge: typeTheme.displayLarge?.copyWith(color: Colors.black),
  // displayMedium: typeTheme.displayMedium?.copyWith(color: Colors.black),
  // displaySmall: typeTheme.displaySmall?.copyWith(color: Colors.black),
  // headlineLarge: typeTheme.headlineLarge?.copyWith(color: Colors.black),
  // headlineMedium: typeTheme.headlineMedium?.copyWith(color: Colors.black),
  // headlineSmall: typeTheme.headlineSmall?.copyWith(color: Colors.black),
  // labelLarge: typeTheme.labelLarge?.copyWith(color: Colors.black),
  // labelMedium: typeTheme.labelMedium?.copyWith(color: Colors.black),
  // labelSmall: typeTheme.labelSmall?.copyWith(color: Colors.black),
  // button: typeTheme.button?.copyWith(color: Colors.black),
  // overline: typeTheme.overline?.copyWith(color: Colors.black),
);
