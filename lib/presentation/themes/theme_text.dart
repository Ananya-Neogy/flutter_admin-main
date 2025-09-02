// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:wizard/presentation/libraries/FlutterSizer/flutter_sizer.dart';
// import '../../common/constants/size_constants copy.dart';
// import 'app_color.dart';
//
// class ThemeText {
//   const ThemeText._();
//
//   static TextTheme get _poppinsTextTheme => GoogleFonts.poppinsTextTheme();
//
//   static TextStyle? get _whiteTitle => _poppinsTextTheme.displayLarge?.copyWith(
//         //fontSize: dimen_3p3.dp,
//         color: AppColor.black,
//       );
//
//   static TextStyle? get _whiteSubtitle =>
//       _poppinsTextTheme.titleMedium?.copyWith(
//         //fontSize: dimen_3.dp,
//         color: AppColor.black60,
//       );
//
//   static TextStyle? get _whiteButton => _poppinsTextTheme.labelLarge?.copyWith(
//         //fontSize: dimen_3p3.dp,
//         color: AppColor.black,
//       );
//
//   static TextStyle? get _white70 => _whiteTitle?.copyWith(
//         //fontSize: dimen_10.dp,
//         color: AppColor.white70,
//       );
//
//   static TextStyle? get _darkTitle =>
//       _whiteTitle?.copyWith(color: AppColor.white);
//
//   static TextStyle? get _darkSubtitle =>
//       _whiteSubtitle?.copyWith(color: Colors.white70);
//
//   static TextStyle? get _darkButton =>
//       _whiteButton?.copyWith(color: Colors.white);
//
//   static TextStyle? get _dark50 => _whiteTitle?.copyWith(
//         fontSize: Sizes.dimen_10.dp,
//         color: AppColor.black50,
//       );
//
//   static getLightTextTheme() => TextTheme(
//         displayLarge: _whiteTitle,
//         titleMedium: _whiteSubtitle,
//         labelLarge: _whiteButton,
//         displayMedium: _white70,
//       );
//
//   static getDarkTextTheme() => TextTheme(
//         displayLarge: _darkTitle,
//         titleMedium: _darkSubtitle,
//         labelLarge: _darkButton,
//         displayMedium: _dark50,
//       );
// }
//
// TextStyle PoppinsSemiBoldTextStyle = TextStyle(
//   fontSize: 16,
//   fontFamily: "Poppins-SemiBold",
//   // Add other common text styles like fontWeight, letterSpacing, etc.
// );
//
// extension ThemeTextExtension on TextTheme {
//   TextStyle? get whiteGrey10 => ThemeText._whiteTitle?.copyWith(
//         color: AppColor.primaryColor.withOpacity(0.05),
//       );
//
//  TextStyle? get lightSubtitle => ThemeText._whiteSubtitle;
//
//   TextStyle? get lightButton => ThemeText._whiteButton;
//
//   TextStyle? get darkTitle => ThemeText._darkTitle;
//
//   TextStyle? get darkSubtitle => ThemeText._darkSubtitle;
//
//   TextStyle? get darkButton => ThemeText._darkButton;
//
//
//
// }
//
//
import 'package:flutter/material.dart';
import 'app_color.dart';

class ThemeText {
  const ThemeText._();

  static TextTheme get _poppinsTextTheme => ThemeData(
        fontFamily: 'Lato-Regular',
      ).textTheme;

  static TextStyle? get _whiteTitle => _poppinsTextTheme.labelLarge?.copyWith(
        fontSize: 17,
        fontWeight: FontWeight.bold,
        color: AppColor.black,
      );
  static TextStyle? get _whiteSubtitle =>
      _poppinsTextTheme.labelLarge?.copyWith(
        fontSize: 17,
        fontWeight: FontWeight.bold,
        color: AppColor.greyColor5,
      );
  static TextStyle? get _whiteButton =>
      _poppinsTextTheme.displayLarge?.copyWith(
        fontSize: 17,
        color: AppColor.white,
      );
  static TextStyle? get _largeText => _poppinsTextTheme.labelLarge?.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColor.black,
      );
  static getLightTextTheme() => TextTheme(
        displayLarge: _whiteButton,
        displayMedium:
            _whiteButton?.copyWith(fontSize: 14, fontWeight: FontWeight.w400),
        displaySmall:
            _whiteButton?.copyWith(fontSize: 12, fontWeight: FontWeight.normal),
        titleLarge: _whiteTitle,
        titleMedium:
            _whiteTitle?.copyWith(fontSize: 14, fontWeight: FontWeight.w400),
        titleSmall:
            _whiteTitle?.copyWith(fontSize: 12, fontWeight: FontWeight.normal),
        labelLarge: _whiteSubtitle,
        labelMedium:
            _whiteSubtitle?.copyWith(fontSize: 14, fontWeight: FontWeight.w400),
        labelSmall: _whiteSubtitle?.copyWith(
            fontSize: 12, fontWeight: FontWeight.normal),
        headlineLarge: _largeText,
      );
}

extension ThemeTextExtension on TextTheme {
  TextStyle? get whiteGrey10 => ThemeText._whiteTitle?.copyWith(
        color: AppColor.primaryColor.withOpacity(0.05),
      );

/* TextStyle? get lightSubtitle => ThemeText._whiteSubtitle;

  TextStyle? get lightButton => ThemeText._whiteButton;

  TextStyle? get darkTitle => ThemeText._darkTitle;

  TextStyle? get darkSubtitle => ThemeText._darkSubtitle;

  TextStyle? get darkButton => ThemeText._darkButton;*/
}
