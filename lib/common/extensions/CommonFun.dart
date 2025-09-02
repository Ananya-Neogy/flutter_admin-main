import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:wizard/common/constants/strings.dart';
import 'package:wizard/data/core/api_constants.dart';
import 'package:wizard/data/core/api_functions.dart';
import 'package:wizard/data/core/dependency_init.dart';
import 'package:wizard/data/data_sources/data_sources_hive_database.dart';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:html/parser.dart';
// import 'package:image_picker/image_picker.dart';

import '../../presentation/libraries/AppContents/FlutterPageTransition/src/page_transition.dart';
import '../../presentation/libraries/AppContents/edge_alerts/edge_alerts.dart';
import '../../presentation/libraries/FlutterToast.dart';
import '../../presentation/themes/app_color.dart';
import '../constants/AppMessages.dart';

double getScreenWidth(BuildContext context) {
  return MediaQuery.of(context).size.width;
}

double getScreenHeight(BuildContext context) {
  return MediaQuery.of(context).size.height;
}

double getScreenNotificationBarHeight(BuildContext context) {
  return MediaQuery.of(context).padding.top;
}

Size getScreenBodySize(BuildContext context) {
  var mediaQuery = MediaQuery.of(context);
  double screenWidth = mediaQuery.size.width;
  double bodySize = mediaQuery.size.height + mediaQuery.padding.top + 65;
  //debugPrint('----screenWidth - bodySize : $screenWidth - $bodySize');
  return Size(screenWidth, bodySize);
}

void openScreen(BuildContext context, Widget widget) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => widget),
  );
}

Future<bool> openScreenWithBackValue(
    BuildContext context, Widget widget) async {
  try {
    return await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => widget),
    );
  } catch (e) {
    return false;
  }
}

void openScreenWithoutBack(BuildContext context, Widget widget) {
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) => widget),
    (Route<dynamic> route) => false,
  );
}

void openScreenWithTransition(
    BuildContext context, pageTransitionType, Widget widget) {
  Navigator.push(
    context,
    PageTransition(
      type: pageTransitionType,
      alignment: Alignment.bottomCenter,
      child: widget,
    ),
  );
}

////------  Block use here -------
Future<bool> checkInternet() async {
  late bool isConnectedToInternet;
  if (kIsWeb) {
    isConnectedToInternet = true;
  } else {
    // NOT running on the web! You can check for additional platforms here.
    try {
      final result = await InternetAddress.lookup("google.com");
      if (result.isNotEmpty) {
        /*context.read<InternetVConnectivityBloc>().add(
              InternetAvailableEvent());*/
        if (kDebugMode) {
          debugPrint('---- Internet  connected');
        }
        isConnectedToInternet = true;
      }
    } on SocketException catch (_) {
      isConnectedToInternet = false;
      if (kDebugMode) {
        debugPrint('---- Internet  Not connected');
      }
    }
  }
  return isConnectedToInternet;
}

void showInternetMessage(BuildContext context, String message,
    {required bool isSlow}) {
  final snackBar = SnackBar(
    content: Text(message),
    backgroundColor: isSlow ? AppColor.primaryColor : Colors.red,
    duration: const Duration(seconds: 3),
  );
  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}

String getFirstWordFromText(String txt) {
  try {
    // return utf8.decode(txt.codeUnits);
    return ("$txt ").split(
        " ")[0]; //add " " to string to be sure there is something to split
  } catch (e) {
    return txt;
  }
}

// Future<void> customShare({required String title, required String description, required String linkUrl}) async {
//   try {
//     await FlutterShare.share(title: title, text: description, linkUrl: linkUrl,);
//   } catch (e) {
//     debugPrint('---- Flutter share error: $e');
//   }
// }

Future<void> fetchAndStoreNotificationCounts() async {
  try {
    // Fetch notification counts from the API
    final response = await ApiFun.apiGet(ApiConstants.notificationMessageCount);
    if (response['error'] == 0) {
      final data = response['data'];
      final int totalUnseen = data['totalUnseen'] ?? 0;
      final int totalUnreadMessages = data['totalUnreadMessages'] ?? 0;

      // Store the counts in Hive database

      getIt<HiveDatabase>().saveNotificationItemCount(totalUnseen);
 

      debugPrint(
          '---- Notification counts saved: totalUnseen=$totalUnseen, totalUnreadMessages=$totalUnreadMessages');
    } else {
      debugPrint(
          '---- Failed to fetch notification counts: ${response['message']}');
    }
  } catch (e) {
    debugPrint('---- Error fetching notification counts: $e');
  }
}

void showToast(BuildContext context, String message) {
  Toast.show(
    message,
    context,
    duration: Toast.lengthLong,
    gravity: Toast.bottom,
    backgroundColor: Colors.black87.withOpacity(0.6),
    textStyle: const TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.normal,
      fontSize: 14,
      shadows: [
        Shadow(color: Colors.white),
      ],
    ),
    border: Border.all(color: Colors.white),
  );
}

String convertToTitleCase(String input) {
  return input
      .split('_') // Split the string by underscores
      .map((word) =>
          word[0].toUpperCase() +
          word.substring(1)) // Capitalize the first letter of each word
      .join(' '); // Join the words with spaces
}

String convertStrToDoubleStr(String value) =>
    value.isNotEmpty ? double.parse(value).toStringAsFixed(2).toString() : '0';

String add0toSingleStr(String value) => value.length < 2 ? "0$value" : value;

String convertStrToDoubleStrWithZeroDecimal(String value) =>
    value.isNotEmpty ? double.parse(value).toStringAsFixed(0).toString() : '0';

String parseHtmlString(String htmlString) {
  final document = parse(htmlString);
  final String parsedString = parse(document.body!.text).documentElement!.text;
  return parsedString;
}

int getRandomNumberInRange() {
  Random rnd = Random();
  int min = 1;
  int max = 999999;
  return min + rnd.nextInt(max - min);
}

int getRandomNumberInRangeDynamic(int min, int max) {
  Random rnd = Random();
  return min + rnd.nextInt(max - min);
}

String generateRandomString() {
  var r = Random();
  const chars =
      'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
  return List.generate(3, (index) => chars[r.nextInt(chars.length)]).join();
}


// File convertToFile(XFile xFile) => File(xFile.path);

//get file extension
String getFileExtension(String fileName) {
  try {
    return ".${fileName.split('.').last}";
  } catch (e) {
    return 'example';
  }
}

String getFileType(String fileName) {
  String extension = getFileExtension(fileName).toLowerCase();
  if (extension == '.mp3' || extension == '.wav' || extension == '.m4a') {
    return 'audio';
  } else if (extension == '.mp4' || extension == '.mkv') {
    return 'video';
  } else if (extension == '.png' ||
      extension == '.jpg' ||
      extension == '.jpeg') {
    return 'image';
  } else if (extension == '.pdf') {
    return 'pdf';
  } else {
    return 'file';
  }
}

String splitByCountryCode(String data, String countryCode) {
  try {
    return data.replaceAll(countryCode.split('+')[1], '');
  } catch (e) {
    debugPrint('---- Country code split error: $e');
    return data;
  }
}

Future<String> makeBase64(String path) async {
  try {
    File file = File(path);
    List<int> fileBytes = await file.readAsBytes();
    String base64String = base64Encode(fileBytes);
    final fileString = 'data:audio/mp3;base64,$base64String';
    return fileString;
  } catch (e) {
    debugPrint(e.toString());
    return path;
  }
}

// void openScreen(BuildContext context, Widget widget) {
//   Navigator.push(
//     context,
//     MaterialPageRoute(builder: (context) => widget),
//   );
// }

void openScreenWithScaleFactor(
    BuildContext context, Widget widget, double textScaleFactor) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(textScaleFactor)),
        child: widget,
      ),
    ),
  );
}


/*
//Timer reverse countdown. Call at Screen
void startTimer() {
  Timer.periodic(const Duration(seconds: 1), (Timer timer) {
    if (_start == 0) {
      setState(() {
        timer.cancel();
      });
    } else {
      setState(() {
        _start--;
      });
    }
  },
  );
}*/

/*launchUrl(String url) async {
  if (!launchUrl(url)) throw 'Could not launch $url';
}*/

String allWordEachLetterCapitalize(String str) {
  return str.toLowerCase().split(' ').map((word) {
    String leftText = (word.length > 1) ? word.substring(1, word.length) : '';
    return word[0].toUpperCase() + leftText;
  }).join(' ');
}

String getFirstWord(String name) {
  try {
    return name.split(' ')[0];
  } catch (e) {
    debugPrint('---- Split first word error: $e');
    return name;
  }
}

String getLastWord(String name) {
  try {
    return name.split(' ')[1];
  } catch (e) {
    debugPrint('---- Split last word error: $e');
    return name;
  }
}

//Find pincode from address
String findPinCodeAddress(BuildContext context, String result) {
  String pinCode = '';
  /* pincode = result.adrAddress!.split(' ')[0];
    debugPrint('---- Full: ${result.adrAddress}');
    debugPrint('---- Split: ${result.adrAddress!.split(', ')}');
    debugPrint('---- span: ${result.adrAddress!.indexOf('<span class="postal-code">')}');*/
  try {
    String startStr = '<span class="postal-code">';
    int startIndex =
        result.indexOf('<span class="postal-code">') + startStr.length;
    int endIndex = startIndex + 6;
    pinCode = result.substring(startIndex, endIndex);
    debugPrint('---- pincode: $pinCode');
    return pinCode;
  } catch (e) {
    debugPrint('---- Pincode error: $e');
    edgeAlert(context,
        title: AppMessages.decline, description: 'PinCode not found');
  }

  return '';
}

String amountFormattingWithPlusMinus(String amount) {
  return (double.parse((removeCommaFromAmount(amount)).substring(1))) == 0
      ? "${Strings.indiaCurrencySymbol} $amount"
      : "${(amount).substring(0, 1)} ${Strings.indiaCurrencySymbol} ${(amount).substring(1)} ";
}

String removeCommaFromAmount(String str) {
  try {
    return str.replaceAll(',', '');
  } catch (e) {
    debugPrint('---- Cannot convert to double: $e');
  }
  return str;
}

enum PictureFormat { png, jpeg, jpg, svg, lottie }

PictureFormat imageFormat(String img) {
  if (img.split('.')[1] == "svg") {
    return PictureFormat.svg;
  }
  if (img.split('.')[1] == "png") {
    return PictureFormat.png;
  }
  if (img.split('.')[1] == "json") {
    return PictureFormat.lottie;
  }
  return PictureFormat.png;
}
