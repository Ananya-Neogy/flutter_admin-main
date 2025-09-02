import 'package:wizard/common/constants/size_constants.dart';
import 'package:flutter/material.dart';
import 'package:wizard/presentation/libraries/FlutterSizer/flutter_sizer.dart';
import 'package:wizard/presentation/themes/Fontfmailyconstants.dart';
import 'package:wizard/presentation/themes/theme_text.dart';
import 'app_color.dart';

//change theme anywhere
/*
Consumer<ModelTheme>(builder: (context, ModelTheme themeNotifier, child) {
  return InkWell(
    child: Container(
      width: 150,
      height: 35,
      margin: const EdgeInsets.only(top: 36, bottom: 32),
      child: Text(
        "Continue",
        style: TextStyle(color: Theme.of(context).primaryColor,
            fontSize: dimen_3d5.w, fontWeight: FontWeight.bold),
      ),
    ),
    onTap: () {
      themeNotifier.isDark = !themeNotifier.isDark;
      debugPrint("---- themeNotifier isDark: ${themeNotifier.isDark}");
    },
  );
}),
 */

ThemeData lightTheme = ThemeData(
  unselectedWidgetColor: AppColor.primaryColor,
  primaryColor: AppColor.primaryColor,
  //accentColor: AppColor.app_txt_white,
  scaffoldBackgroundColor: AppColor.backgroundColor,
  primaryColorDark: AppColor.primaryColorDark,
  primaryColorLight: AppColor.primaryColorLight,
  cardColor: AppColor.primaryColorDark,
  shadowColor: Colors.grey.withOpacity(0.5),
  // Use [Brightness.light] for black status bar
  // or [Brightness.dark] for white status bar
  brightness: Brightness.light,

  fontFamily: FontFamilyConstants.latoRegular,
  inputDecorationTheme: inputDecorationThemeLight(),
  iconTheme: const IconThemeData(color: AppColor.black60),
  checkboxTheme: checkBoxThemeLight(),
  radioTheme: radioButtonThemeLight(),
  textTheme: ThemeText.getLightTextTheme(),
  buttonTheme: buttonThemeLight,
  appBarTheme: lightAppbarTheme,
  disabledColor: AppColor.black,
  hintColor: AppColor.black60,
  hoverColor: AppColor.white,
  listTileTheme: const ListTileThemeData(
    tileColor: AppColor.white,
    textColor: AppColor.black,
    iconColor: AppColor.primaryColor,
  ),
  dialogTheme: DialogThemeData(
    elevation: 24,
    backgroundColor: Colors.white,
    alignment: Alignment.center,
    titleTextStyle: TextStyle(
      color: AppColor.black,
      fontSize: Sizes.dimen_6.w,
      fontWeight: FontWeight.bold,
    ),
  ),
  colorScheme: colorSchemeLight.copyWith(surface: Colors.white),
);

/*ThemeData darkTheme = ThemeData(
  unselectedWidgetColor: AppColor.secondaryColor,
  primaryColor: AppColor.black,
  primaryColorDark: AppColor.primaryColorDark,
  primaryColorLight: AppColor.primaryColorLight,
  cardColor: AppColor.white,
  hintColor: AppColor.white50,
  scaffoldBackgroundColor: AppColor.black,
  shadowColor: Colors.grey.withOpacity(0.2),
  hoverColor: AppColor.blueGreyDark,
  dialogTheme: DialogTheme(
    elevation: 24,
    backgroundColor: Colors.blueGrey.shade900,
    alignment: Alignment.center,
    titleTextStyle: TextStyle(
        color: AppColor.white,
        fontSize: Sizes.dimen_6.w,
        fontWeight: FontWeight.bold),
  ),
  // Use [Brightness.light] for black status bar
  // or [Brightness.dark] for white status bar
  brightness: Brightness.light,
  inputDecorationTheme: inputDecorationThemeDark(),
  iconTheme: const IconThemeData(color: AppColor.white),
  buttonTheme: buttonThemeDark,
  radioTheme: radioButtonThemeDark(),
  checkboxTheme: checkBoxThemeDark(),
  textTheme: ThemeText.getDarkTextTheme(),
  appBarTheme: darkAppbarTheme,
  listTileTheme: const ListTileThemeData(
    tileColor: AppColor.black,
    textColor: AppColor.white,
    iconColor: AppColor.white,
  ),
  disabledColor: AppColor.white,
  colorScheme: colorSchemeDark.copyWith(background: AppColor.navBarBgColor),
);*/

ButtonThemeData buttonThemeLight = ButtonThemeData(
  buttonColor: AppColor.primaryColorDark,
  focusColor: AppColor.primaryColorDark,
  disabledColor: AppColor.primaryColor.withOpacity(0.05),
  minWidth: 150,
  height: 35,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(30)),
  ),
  colorScheme: colorSchemeLight,
);

/*ButtonThemeData buttonThemeDark = ButtonThemeData(
  buttonColor: Colors.white,
  focusColor: Colors.white,
  disabledColor: Colors.grey,
  minWidth: 150,
  height: 35,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(30)),
  ),
  colorScheme: colorSchemeDark,
);*/

ColorScheme colorSchemeLight = ColorScheme(
  primary: AppColor.primaryColorDark,
  secondary: AppColor.secondaryColor,
  surface: AppColor.primaryColor.withOpacity(0.05),
  brightness: Brightness.light,
  error: Colors.red,
  onError: Colors.red,
  onPrimary: AppColor.primaryColorDark,
  onSecondary: AppColor.secondaryColor,
  onSurface: AppColor.primaryColorDark,
  primaryContainer: AppColor.primaryColorDark,
  secondaryContainer: AppColor.white,
  shadow: Colors.grey.shade200,
  scrim: Colors.grey.shade100,
  inverseSurface: AppColor.black50,
);

/*ColorScheme colorSchemeDark = const ColorScheme(
  primary: AppColor.white,
  secondary: AppColor.white,
  surface: AppColor.white10,
  background: AppColor.white,
  brightness: Brightness.light,
  error: Colors.red,
  onBackground: AppColor.white,
  onError: Colors.red,
  onPrimary: AppColor.white,
  onSecondary: AppColor.secondaryColor,
  onSurface: AppColor.white10,
  primaryContainer: AppColor.white20,
  secondaryContainer: AppColor.white10,
  shadow: AppColor.transparent,
  scrim: AppColor.black,
  inverseSurface: Colors.white60,
);*/

InputDecorationTheme inputDecorationThemeLight() {
  return InputDecorationTheme(
    counterStyle: const TextStyle(
      color: Colors.black,
      fontSize: 14,
      fontWeight: FontWeight.normal,
      fontFamily: "Lato-Regular",
    ),
    labelStyle: const TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.normal,
      fontFamily: "Lato-Regular",
    ),
    // errorText: "Error",   //'Error message',
    floatingLabelStyle:
        const TextStyle(color: AppColor.labelColor, fontSize: 16),
    hintStyle: const TextStyle(
      color: AppColor.hintColor,
      fontSize: 13,
      fontFamily: "Lato-Regular",
    ),
    //errorStyle: TextStyle(color: AppColor.hintColor),
    filled: true,
    fillColor: Colors.white,
    iconColor: Colors.black,
    prefixIconColor: Colors.black,
    suffixIconColor: Colors.black,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(
          AppColor.appContentRadius8), // Customize border radius
      borderSide: const BorderSide(
        color: AppColor.black,
        width: 0.5,
      ),
    ),
    focusedBorder: const OutlineInputBorder(
      borderRadius:
          BorderRadius.all(Radius.circular(AppColor.appContentRadius8)),
      borderSide: BorderSide(color: AppColor.primaryColor, width: 1),
    ),
    focusedErrorBorder: const OutlineInputBorder(
      borderRadius:
          BorderRadius.all(Radius.circular(AppColor.appContentRadius8)),
      borderSide: BorderSide(color: Colors.red, width: 1),
    ),
    errorBorder: const OutlineInputBorder(
      borderRadius:
          BorderRadius.all(Radius.circular(AppColor.appContentRadius8)),
      borderSide: BorderSide(color: Colors.red, width: 1),
    ),
  );
}

/*InputDecorationTheme inputDecorationThemeDark() {
  return const InputDecorationTheme(
    counterStyle: TextStyle(
        color: AppColor.white, fontSize: 14, fontWeight: FontWeight.normal),
    labelStyle: TextStyle(
        color: AppColor.white, fontSize: 14, fontWeight: FontWeight.normal),
    // errorText: "Error",   //'Error message',
    floatingLabelStyle: TextStyle(color: AppColor.white70, fontSize: 14),
    hintStyle: TextStyle(color: AppColor.white70, fontSize: 13),
    //errorStyle: TextStyle(color: AppColor.hintColor),
    //filled: true,
    //fillColor: Colors.white,
    iconColor: AppColor.white,
    prefixIconColor: AppColor.white,
    suffixIconColor: AppColor.white,
    border: UnderlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppColor.appContentRadius8)),
      borderSide: BorderSide(color: Colors.white, width: 0.5),
    ),
    focusedBorder: UnderlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppColor.appContentRadius8)),
      borderSide: BorderSide(color: Colors.blue, width: 1),
    ),
    focusedErrorBorder: UnderlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppColor.appContentRadius8)),
      borderSide: BorderSide(color: Colors.red, width: 1),
    ),
    errorBorder: UnderlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppColor.appContentRadius8)),
      borderSide: BorderSide(color: Colors.red, width: 1),
    ),
  );
}*/

CheckboxThemeData checkBoxThemeLight() {
  return CheckboxThemeData(
    checkColor: WidgetStateProperty.all<Color>(Colors.white),
    fillColor: WidgetStateProperty.all<Color>(AppColor.primaryColor),
    overlayColor: WidgetStateProperty.all<Color>(AppColor.primaryColor),
    shape: const RoundedRectangleBorder(
      borderRadius:
          BorderRadius.all(Radius.circular(AppColor.appCornerRadius2)),
    ),
  );
}

/*CheckboxThemeData checkBoxThemeDark() {
  return CheckboxThemeData(
    checkColor: MaterialStateProperty.all<Color>(Colors.black),
    fillColor: MaterialStateProperty.all<Color>(AppColor.white),
    overlayColor: MaterialStateProperty.all<Color>(AppColor.white),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppColor.appCornerRadius2)),
    ),
  );
}*/

RadioThemeData radioButtonThemeLight() {
  return RadioThemeData(
    fillColor: WidgetStateProperty.all<Color>(AppColor.primaryColor),
    overlayColor: WidgetStateProperty.all<Color>(AppColor.primaryColor),
  );
}

/*RadioThemeData radioButtonThemeDark() {
  return RadioThemeData(
    fillColor: MaterialStateProperty.all<Color>(AppColor.white),
    overlayColor: MaterialStateProperty.all<Color>(AppColor.white),
  );
}*/

//Appbar light theme
AppBarTheme lightAppbarTheme = const AppBarTheme(
  iconTheme: IconThemeData(color: AppColor.primaryColorDark),
  elevation: 0,
  backgroundColor: AppColor.primaryColor,
  titleTextStyle: TextStyle(
    color: AppColor.white,
    fontFamily: "Lato-Regular",
  ),
);
AppBarTheme darkAppbarTheme = const AppBarTheme(
  elevation: 0,
  backgroundColor: AppColor.black10,
  titleTextStyle: TextStyle(
    color: AppColor.primaryColor,
    fontFamily: "Lato-Regular",
  ),
);

//Navigation bar theme

NavigationBarThemeData lightNavigationBar = const NavigationBarThemeData(
  backgroundColor: AppColor.white,
);

/*NavigationBarThemeData darkNavigationBar = const NavigationBarThemeData(
  backgroundColor: AppColor.black,
);*/
