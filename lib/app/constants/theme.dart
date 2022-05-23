import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

const Color purpleDark = Color(0xff431AA1);

const Color textColorDark = Color(0xfffafafa);
const Color backgroundLight = Color(0xfffaf8fc);
const Color backgroundDark = Color(0xff262626);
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
);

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
