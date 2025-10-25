import 'package:flutter/material.dart';
import 'package:balacona/core/blocs/theme_notifier/theme_notifier.dart';
import 'package:balacona/core/core.dart';

Color getThemeColor({Color? lightColor, Color? darkColor}) {
  switch (ThemeNotifier.instance.themeMode) {
    case ThemeMode.system:
    case ThemeMode.light:
      return lightColor ?? Colors.transparent;
    case ThemeMode.dark:
      return darkColor ?? Colors.transparent;
  }
}

abstract class AppTheme {
  const AppTheme();
  abstract final String name;
  abstract final ThemeMode themeMode;
  abstract final ThemeData theme;

  /// Used Commonly for student
  abstract final Color backgroundColor;
  abstract final Color textInverted;

  /// Used Commonly for teacher
  abstract final Color backgroundColor2;
  abstract final Color canvasBackgroundColor;
  abstract final Color cardColor;
  abstract final Color card2Color;
  abstract final Color tileColor;

  abstract final Color text;
  abstract final Color text1;
  abstract final Color text2;
  abstract final Color text3;
  abstract final Color hintColor;
  abstract final Color tileColorTeacher;

  final Color text4 = const Color(0xff999999);
  final Color greyColor = const Color(0xffA3A3A3);
  final Color grey2Color = const Color(0xffF7F7F8);
  final Color borderColor = const Color(0xffF0F0F0);
  final Color disableBorderColor = const Color(0xffF0F0F0);

  final BoxShadow boxShadow = const BoxShadow(
    color: Colors.black12,
    blurRadius: 12,
    offset: Offset(-2, 2),
  );

  final BoxShadow boxShadow2 = const BoxShadow(
    color: Colors.black12,
    blurRadius: 4,
    offset: Offset(0, 1),
  );

  final String fontFamily = AppFonts.cairo;
  final Color dividerColor = const Color(0xffE6E6EA);

  /// App Const Colors
  ///
  Color get primary => primary500;
  final Color primary50 = const Color(0xffF0F4F3);
  final Color primary100 = const Color(0xffE1EAE7);
  final Color primary200 = const Color(0xffC4D4CE);
  final Color primary300 = const Color(0xffA6BFB6);
  final Color primary400 = const Color(0xff88AA9D);
  final Color primary500 = const Color(0xff405950);
  final Color primary600 = const Color(0xff55776A);
  final Color primary700 = const Color(0xff405950);
  final Color primary800 = const Color(0xff2B3B35);
  final Color primary900 = const Color(0xff151E1B);
  final Color primary950 = const Color(0xff0B0F0D);

  Color get secondary => secondary500;
  final Color secondary50 = const Color(0xffFAF1EA);
  final Color secondary100 = const Color(0xffF5E3D6);
  final Color secondary200 = const Color(0xffEBC7AD);
  final Color secondary300 = const Color(0xffE1AB84);
  final Color secondary400 = const Color(0xffD88F5A);
  final Color secondary500 = const Color(0xffEDCCB4);
  final Color secondary600 = const Color(0xffA55C27);
  final Color secondary700 = const Color(0xff7B451E);
  final Color secondary800 = const Color(0xff522E14);
  final Color secondary900 = const Color(0xff29170A);
  final Color secondary950 = const Color(0xff150B05);

  Color get blue => blue600;
  final Color blue50 = const Color(0xffE6E6EA);
  final Color blue100 = const Color(0xffB1B1BF);
  final Color blue200 = const Color(0xff8C8BA0);
  final Color blue300 = const Color(0xff575575);
  final Color blue400 = const Color(0xff36355A);
  final Color blue500 = const Color(0xff040231);
  final Color blue600 = const Color(0xff04022D);
  final Color blue700 = const Color(0xff030123);
  final Color blue800 = const Color(0xff02011B);
  final Color blue900 = const Color(0xff020115);

  Color get error => red650;
  final Color red50 = const Color(0xFFFFFBFB);
  final Color red100 = const Color(0xFFFEF2F2);
  final Color red200 = const Color(0xFFFFEBEE);
  final Color red250 = const Color(0xFFFBEAEA);
  final Color red300 = const Color(0xFFFFCCD2);
  final Color red350 = const Color(0xFFEAC3C3);
  final Color red400 = const Color(0xFFF49898);
  final Color red500 = const Color(0xFFEB6F70);
  final Color red550 = const Color(0xFFFF3B30);
  final Color red600 = const Color(0xFFF64C4C);
  final Color red650 = const Color(0xFFEA0020);
  final Color red700 = const Color(0xFFDD2828);
  final Color red800 = const Color(0xFFD32F2F);
  final Color red900 = const Color(0xFFB10909);

  final Color warning50 = const Color(0xFFFFFDFA);
  final Color warning100 = const Color(0xFFFFF9EE);
  final Color warning200 = const Color(0xFFFFF7E1);
  final Color warning300 = const Color(0xFFFFEAB3);
  final Color warning400 = const Color(0xFFFFDD82);
  final Color warning500 = const Color(0xFFFFC62B);
  final Color warning600 = const Color(0xFFFFAD0D);
  final Color warning700 = const Color(0xFFFE9B0E);

  final Color success50 = const Color(0xFFFBFEFC);
  final Color success100 = const Color(0xFFF2FAF6);
  final Color success200 = const Color(0xFFE5F5EC);
  final Color success300 = const Color(0xFFC0E5D1);
  final Color success400 = const Color(0xFF97D4B4);
  final Color success500 = const Color(0xFF6BC497);
  final Color success600 = const Color(0xFF47B881);
  final Color success700 = const Color(0xFF0C9D61);
  final Color success800 = const Color(0xFF34C759);

  LinearGradient get primaryGradient => LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          secondary,
          primary,
        ],
      );

  /// Represnet grid4 in design
  LinearGradient get linearGradient1 => LinearGradient(
        begin: Alignment.centerRight,
        end: Alignment.centerLeft,
        colors: [
          primary500,
          primary500
          // Color.fromARGB(255, 79, 4, 208),
        ],
      );
  LinearGradient get grid1 => LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            primary500,
            primary500
          ],
          stops: [
            0.47,
            0.92,
          ]);

  /// Represnet grid3 in design
  LinearGradient get linearGradient2 => LinearGradient(
        begin: const Alignment(0.9968, -0.0793), // start from top-right-ish
        end: const Alignment(-0.9968, 0.0793), // end at bottom-left-ish
        colors: [primary500, primary500],
        stops: [0.0, 0.47, 0.92],
      );

  LinearGradient get linearGradient3 => LinearGradient(
        colors: [
          canvasBackgroundColor,
          canvasBackgroundColor,
        ],
      );
  LinearGradient get linearGradient4 => LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [primary50, primary50],
      );

  LinearGradient get disableGradient => const LinearGradient(
        colors: [
          Color(0xFFDADADA),
          Color(0xFFDADADA),
        ],
      );
}
