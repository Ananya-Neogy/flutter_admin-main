import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../presentation/themes/app_color.dart';
import '../constants/AppConstants.dart';

// TODO use this function for GSN code to format date
String convertToCustomFormat(String isoDate) {
  if (isoDate.isNotEmpty) {
    // Parse the ISO 8601 date string to a DateTime object
    DateTime dateTime = DateTime.parse(isoDate);

    // Define the desired output format
    String formattedDate = DateFormat("d MMM yyyy, h:mm a").format(dateTime);
    return formattedDate;
  }
  return '';
}

// TODO use this function for GSN code to send date format to the server
String dateSendToServer(String dateString) {
  try {
    DateTime parsedDate = DateFormat("MMMM d yyyy").parse(dateString);
    String formattedDate = DateFormat("yyyy-MM-dd").format(parsedDate);
    return formattedDate;
  } catch (e) {
    debugPrint("---- Invalid date format: $dateString");
    return '';
  }
}

String convertTo24Hr(String time) {
  try {
    DateTime parsedTime = DateFormat("hh:mm a").parse(time);
    String formattedTime = DateFormat("HH:mm").format(parsedTime);
    return formattedTime;
  } catch (e) {
    debugPrint("---- Invalid time format: $time");
    return '';
  }
}
String convertTo12Hr(String time) {
  try {
    DateTime parsedTime = DateFormat("HH:mm").parse(time);
    String formattedTime = DateFormat("h:mm a").format(parsedTime);
    return formattedTime;
  } catch (e) {
    debugPrint("---- error to convert 12 hr format: $time");
    return '';
  }
}

String convertEpochToFormattedString(int epochTimestamp) {
  // Convert epoch timestamp (in seconds) to DateTime

  DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(epochTimestamp, isUtc: false);
  // Format the DateTime to a string (ISO 8601 format)
  String formattedDate = DateFormat("d MMMM yyyy, h:mm a").format(dateTime);

  return formattedDate;
}

int convertToEpoch(String dateString, {String? format}) {
  try {
    DateTime date;

    if (format != null) {
      final DateFormat dateFormat = DateFormat(format);
      date = dateFormat.parse(dateString);
    } else {
      final DateFormat inputFormat = DateFormat("EEE, dd MMM yyyy");
      date = inputFormat.parse(dateString);
    }

    return date.toUtc().millisecondsSinceEpoch ~/ 1000;
  } catch (e) {
    throw FormatException("Invalid date format: $dateString");
  }
}

String formatDate(String inputDate) {
  // Parse the input string into a DateTime object
  DateTime parsedDate = DateTime.parse(inputDate);

  // Format the date as "February 13 2025"
  return DateFormat("MMMM d yyyy").format(parsedDate);
}

//Convert default date format to Thu, 12 DEC 2022 format

String convertDateFormat(String date) {
  try {
    return DateFormat('EEE, dd MMM yyyy').format(DateTime.parse(date)).toString();
  } catch (e) {
    return date;
  }
}
String convertDateTimeFormat(String date) {
  try {
    return DateFormat('EEE, dd MMM yyyy, h:mm a').format(DateTime.parse(date)).toString();
  } catch (e) {
    return date;
  }
}


String addDayInDate(String date, int day) {
  return DateTime.parse(date).add(Duration(days: day)).toString();
}

String removeDayFromDate(String date, dynamic day) {
  return DateTime.parse(date).subtract(Duration(days: day)).toString();
}

Future<DateTime?> pickDateInRange({required BuildContext context, required DateTime firstDateYear, required DateTime lastDateYear, DateTime? initialDate}) async {
  DateTime? pickedDate = await showDatePicker(
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).primaryColor, // header background color
              onPrimary: Theme.of(context).canvasColor, // header text color
              onSurface: Theme.of(context).cardColor, // body text color
            ),
            textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: Theme.of(context).cardColor)),
          ),
          child: child!,
        );
      },
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDateYear,
      //DateTime.now() - not to allow to choose before today.
      lastDate: lastDateYear);
  return pickedDate;
}

Future<String> pickDate(BuildContext context, DateTime?lastDate) async {
  DateTime? picked = await showDatePicker(
    context: context,
    initialEntryMode: DatePickerEntryMode.calendar,
    firstDate: DateTime(1990, 1),
    lastDate: lastDate??DateTime.now(),
    initialDate: DateTime.now(),
    helpText: 'SELECT DATE',
    // Can be used as title
    cancelText: 'NOT NOW',
    confirmText: 'CONFIRM',
    //selectableDayPredicate: _disableDates,
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(
            primary: Theme.of(context).primaryColorDark, // header background color
            onPrimary: Theme.of(context).canvasColor, // header text color
            onSurface: Theme.of(context).cardColor, // body text color
          ),
          textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: Theme.of(context).cardColor)),
        ),
        child: child!,
      );
    },
  );

  if (kDebugMode) {
    debugPrint('----Picked Date : $picked');
  }

  return DateFormat("yyyy-MM-dd").format(picked!);
}

Future<String> pickTime(BuildContext context) async {
  String formattedTime = "";

  TimeOfDay? pickedTime = await showTimePicker(
    context: context,
    initialTime: TimeOfDay.now(),
    builder: (BuildContext context, Widget? child) {
      return Theme(
        data: ThemeData.light().copyWith(
          primaryColor: AppColor.primaryColor,
          buttonTheme: const ButtonThemeData(textTheme: ButtonTextTheme.primary),
          colorScheme: const ColorScheme.light(primary: AppColor.primaryColor).copyWith(secondary: AppColor.primaryColor),
        ),
        child: child!,
      );
    },
  );

  if (pickedTime != null) {
    //debugPrint(pickedTime.format(context));   //output 10:51 PM
    DateTime parsedTime = DateFormat.jm().parse(pickedTime.format(context).toString());
    //converting to DateTime so that we can further format on different pattern.
    //print(parsedTime); //output 1970-01-01 22:53:00.000
    formattedTime = DateFormat('hh:mm a').format(parsedTime);
    //print(formattedTime); //output 14:59:00
    //DateFormat() is from intl package, you can format the time on any pattern you need.
  } else {
    // print("Time is not selected");
  }

  return formattedTime;
}

String getMonthRange(int previousMonth, int currentMonth) {
  List months = ['Jan', 'Feb', 'Mar', 'April', 'May', 'Jun', 'July', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  return "${months[previousMonth - 1]} - ${months[currentMonth - 1]}";
}

Future<DateTimeRange> rangeDatePicker(BuildContext context) async {
  DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now().subtract(const Duration(days: 100)),
      lastDate: DateTime.now().add(const Duration(days: 100)),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            //Header background color
            primaryColor: AppColor.primaryColorDark,
            //Background color
            scaffoldBackgroundColor: Colors.grey[50],
            //Divider color
            dividerColor: Colors.grey,
            //Non selected days of the month color
            textTheme: const TextTheme(
              bodyMedium: TextStyle(color: AppColor.black),
            ),
            colorScheme: ColorScheme.fromSwatch().copyWith(
              //Selected dates background color
              primary: AppColor.primaryColor,
              //Month title and week days color
              onSurface: Colors.black,
              //Header elements and selected dates text color
              //onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      });

  //debugPrint('-----Date : $picked');
  return picked!;
}

String formatTimeFromSecond(int secTime) {
  String getParsedTime(String time) {
    if (time.length <= 1) return "0$time";
    return time;
  }

  int min = secTime ~/ 60;
  int sec = secTime % 60;

  String parsedTime = "${getParsedTime(min.toString())} : ${getParsedTime(sec.toString())}";

  return parsedTime;
}

String currentTime() {
  return DateTime.now().toString();
}

String formatCurrentDateTime() {
  return DateFormat('HH:mm').format(DateTime.now());
}

String currentDateTime(DateTime date) => DateFormat("dd-MM-yy H:m").format(date);

String formatDateForServer(DateTime date) => DateFormat("yyyy/MM/dd").format(date);

String getTimeFromServerDate(String serverDateTime) {
  DateFormat dateFormat = DateFormat("yy-MM-dd HH:mm");
  DateTime dateTime = dateFormat.parse(serverDateTime);
  //String time = dateFormat.format(dateTime);
  // debugPrint("---- ServerDate: $time");
  return "${dateTime.hour}:${dateTime.minute}";
}

String formatMessageDate(String msgDate) {
  DateFormat dateFormat = DateFormat("yyyy-MM-dd");
  DateTime dateTime = dateFormat.parse(msgDate);
  return DateFormat.yMMMMd().format(dateTime);
}
String convertSecondsToMinAndHr(int seconds) {
  final hours = seconds ~/ 3600;
  seconds %= 3600;

  final minutes = seconds ~/ 60;
  seconds %= 60;

  List<String> parts = [];

  if (hours > 0) parts.add('${hours}hr');
  if (minutes > 0) parts.add('${minutes}min');
  if (seconds > 0) parts.add('${seconds}sec');

  return parts.join(' ');
}
