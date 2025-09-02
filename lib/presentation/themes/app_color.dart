import 'package:flutter/material.dart';

import '../../common/extensions/HexColorExtention.dart';

class AppColor {
  const AppColor._();

  static const double appCornerRadius = 8;
  static const double appCornerRadius12 = 12;
  static const double appCornerRadius6 = 6;
  static const double appCornerRadius4 = 4;
  static const double appCornerRadius2 = 2;
  static const double appTextSize = 14;
  static const double appCornerRadius10 = 10;
  static const double appContentRadius = 25;
  static const double appContentRadius8 = 8;
  static const double appContentRadius9 = 9;
  static const double appContentRadius10 = 10;
  static const double appContentRadius11 = 11;
  static const double appContentRadius12 = 12;
  static const double appContentRadius13 = 13;
  static const double appContentRadius14 = 14;
  static const double appContentRadius15 = 15;
  static const double appContentRadius16 = 16;
  static const double appContentRadius17 = 17;
  static const double appContentRadius18 = 18;
  static const double appContentRadius19 = 19;
  static const double appContentRadius20 = 20;
  static const double appContentRadius30 = 30;

  static Color appThemeColor = const Color(0xffFF0000);

  ///------ Used Color -------
  static const Color primaryColor = Color(0xFF0074F3);
  static const Color primaryColorDark = Color(0xFF0049AF);
  static const Color primaryColorLight = Color(0xFF1996FF);
  static const Color lightPrimaryColor = Color(0xFFE8EFFF);
  static const Color superLightPrimaryColor = Color(0xFFF8F8F8);
  static const Color blackColor = Color(0xFF000000);
  static const Color grey1 = Color(0xFF919191);
  static const Color grey2 = Color(0xFF818181);
  static const Color grey3 = Color(0xFF717171);
  static const Color grey4 = Color(0xFF616161);
  static const Color grey5 = Color(0xFF515151);
  static const Color grey6 = Color(0xFF414141);
  static const Color grey7 = Color(0xFF313131);
  static const Color grey8 = Color(0xFF212121);
  static const Color redColor = Color(0xFFF75555);
  static const Color white = Color(0xFFFFFFFF);
  static const Color dividerColor = Color(0xFFD9DFE6);
  static const Color postDividerColor = Color(0xFFECEFF2);
  static const Color shadowColor = Color(0xFF0C1A4B);
  static const Color txtFieldFillColor = Color(0xFFFAFAFA);
  static const Color addMediaContainer = Color(0xFFF4F6F9);
  static const Color addMediagradint1 = Color(0xFFe4e4e4);
  static const Color addMediagradint2 = Color(0xFFA6A6A6);
  static const Color createPostColor = Color(0xFFBADEFF);

  ///---- Others ---------
  static const Color perfectdarkcolor = Color.fromARGB(255, 23, 38, 75);
  static const Color textgreycolor = Color.fromARGB(255, 95, 92, 92);
  static const Color tilecolor = Color(0xffE5E5E5);
  static const Color fadecolor = Color.fromARGB(128, 207, 201, 201);
  static const Color backgroundColor =
      Color.fromARGB(255, 255, 255, 255); //Color(0xff42005C);
  static const Color tiletitlecolor =
      Color.fromARGB(255, 80, 78, 78); //Color(0xff42005C);
  static const Color blueAppBar = Color(0xFF0000FF);
  static Color primaryColor2 =
      AppColor.primaryColorDark; // Color.fromARGB(255, 62, 184, 238);
  static const Color primaryColorDeepDark =
      Color.fromARGB(255, 0, 125, 175); // Color(0xFF0F2B64);
  static const Color secondaryColor = Color.fromARGB(255, 41, 222, 161);
  //Color(0xFFF6750E);
  static const Color accentColor = Color(0xFFD1F0FF);
  static const Color accentColorDark = Color(0xFF1A4694);
  static const Color bgColor = Color(0xFFF5F5F5);
  static const Color appLogoColor = Color(0xFF172E7A);
  static const Color navBarBgColor = Color(0xFF343333);
  static const Color statusBarColor = Color.fromARGB(255, 69, 136, 231);

  static Color dialogBgDarkTheme = Colors.blueGrey.shade900;
  static const Color notificationBar = Color(0xFF8989);
  static const Color alertColor = Color(0xFF172E7A);
  static const Color text = Color(0xFF000000);
  static const Color textColor = Color(0xFF1A4F70);
  static const Color blueGreyDark = Color(0xFF1A4F70);
  static const Color iconColor = Color(0xFF565656);
  static const Color border = Color(0xFF172E7A);
  static const Color borderIf = Color(0xFF414141);
  static const Color borderIfFocus = Color(0xFF41B27A);

  static const Color appTxtBold = Color(0xFF172E7A);
  static const Color appTxtGrey = Color(0xFF838383);
  static const Color hintColor = Color(0xFF9B9B9B);
  static const Color labelColor = Color(0xFF000000);

  static const Color white10 = Color(0x1AFFFFFF);
  static const Color white20 = Color(0x32FFFFFF);
  static const Color white30 = Color(0x4CFFFFFF);
  static const Color white50 = Color(0x80FFFFFF);
  static const Color white70 = Color(0xB3FFFFFF);
  static const Color white80 = Color(0xCBFFFFFF);
  static const Color transparent = Color(0x00ffffff);
  // static const Color black = Color(0xFF171616);
  static const Color black = Color.fromRGBO(18, 27, 34, 1);
  static const Color black10 = Color(0x27DCDCDC);
  static const Color black20 = Color(0x62C9C9C9);
  static const Color black30 = Color(0xFFBDBDBD);
  static const Color black40 = Color(0xFFA2A2A2);
  static const Color black50 = Color(0xFF7E7E7E);
  static const Color black60 = Color(0xFF626262);
  static const Color black70 = Color(0xFF525252);
  static const Color black80 = Color(0xFF313131);
  static const Color black90 = Color(0xFF1E1E1E);
  static const Color blue = Color(0xFF36BBFF);
  static const Color blue90 = Color(0xFF00A3F3);
  static const Color blue100 = Color(0xFF0083C2);
  static const Color blue70 = Color(0xFF70CCFF);
  static const Color blue20 = Color(0xFFD1F0FF);
  static const Color blue10 = Color(0xFFE7F6FF);
  static const Color blue5 = Color(0xFFF2F9FF);
  static const Color grey = Color(0xFF919191);
  static const Color grey10 = Color(0xFFF6F6F6);
  static const Color grey20 = Color(0xFFF1F1F1);
  static const Color grey25 = Color(0xFFEEEEEE);
  static const Color grey30 = Color(0xFFDEDEDE);
  static const Color grey50 = Color(0xFFC7C7C7);
  static const Color grey88 = Color.fromRGBO(36, 53, 88, 1);
  static const Color green = Color(0xFF46C787);
  static const Color green80 = Color(0xFF1CB76D);
  static const Color cyan80 = Color(0xFF2ABBA5);
  static const Color cyan = Color(0xFF55D3BF);
  static const Color cyan10 = Color(0xFFE5FFF8);
  static const Color orange = Color(0xFFFF6A1E);
  static const Color orange40 = Color(0xFFFF925E);
  static const Color red = Color(0xFFFF9292);

  static const Color red50 = Color(0xFFFF4F4F);
  static const Color red60 = Color(0xFFFF6A6A);
  static const Color buttonColor =Color(0xFFFFEADB);
  static const Color red5 = Color(0xFFFFF9F9);
  static const Color amber80 = Color(0xffF7980B);
  static const Color yellow100 = Color(0xffeab81e);

  //Hex color

  //Grey Colors
  static Color greyColor1 = HexColor.fromHex('#012C68');
  static Color greyColor2 = HexColor.fromHex('#4F4F4F');
  static Color greyColor3 = HexColor.fromHex('#818181');
  static Color greyColor4 = HexColor.fromHex('#BDBDBD');
  static Color greyColor5 = HexColor.fromHex('#999999');

  //Black Colors
  static Color blackColor1 = HexColor.fromHex('#000000');
  static Color blackColor2 = HexColor.fromHex('#1D1D1D');
  static Color blackColor3 = HexColor.fromHex('#282828');
  static Color blackColor4 = HexColor.fromHex('#FFFFFF');

  //Event Calender
  static List<Color> eventColors = [
    /*const Color(0xFF00A9FF).withOpacity(0.4),
    const Color(0xFF00A9FF).withOpacity(0.5),
    const Color(0xFF00A9FF).withOpacity(0.6),
    const Color(0xFF00A9FF).withOpacity(0.7),
    const Color(0xFF00A9FF).withOpacity(0.8),
    const Color(0xFF00A9FF).withOpacity(0.9),*/

    const Color(0xff05c908),
    const Color(0xFF36BBFF),
    const Color(0xffF7980B),
    const Color(0xff44c9b4),
    const Color(0xffFC6054),
    const Color(0xffBEBEBE),
  ];

  static List<BoxShadow> customShadow = [
    BoxShadow(
        color: Colors.white.withOpacity(0.5),
        spreadRadius: -5,
        offset: const Offset(-5, -5),
        blurRadius: 30),
    BoxShadow(
        color: Colors.blue[900]!.withOpacity(.2),
        spreadRadius: 2,
        offset: const Offset(7, 7),
        blurRadius: 20)
  ];
}
