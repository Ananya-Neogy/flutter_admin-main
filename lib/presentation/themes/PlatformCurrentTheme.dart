import 'package:flutter/material.dart';

import 'app_color.dart';

extension DarkMode on BuildContext {
  /// is dark mode currently enabled?
  bool get isDarkMode {
    final brightness = MediaQuery.of(this).platformBrightness;
    return brightness == Brightness.dark;
  }
}

bool getIsCurrentAppThemeIsLight(BuildContext context){
  return Theme.of(context).primaryColor == AppColor.white;
}

//

/*

Then in my build functions I can use it easily.

  @override
  Widget build(BuildContext context) {
    final Widget logo = SvgPicture.asset(
        context.isDarkMode ? "assets/logo_dark.svg" : "assets/logo.svg",
        semanticsLabel: 'my logo');
  }

 */