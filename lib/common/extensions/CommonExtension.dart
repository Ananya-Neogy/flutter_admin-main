import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';

extension DateTimeExt on DateTime {
  String format(String formatPattern) => DateFormat(formatPattern).format(this);
}

extension NumExtension on num? {
  String convertToPercentageString() {
    return '${((this ?? 0) * 10).toStringAsFixed(0)} %';
  }
}



extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }
 String truncateWithEllipsis(int maxLength) {
    return (this.length <= maxLength) 
        ? this 
        : '${this.substring(0, maxLength)}...';
  }
  String subStr() {
    try {
      String str = '';
      for (int i = 0; i < this.length - 2; i++) {
        str += 'X';
      }
      for (int i = this.length - 2; i < this.length; i++) {
        str += this[i];
      }
      return str;
    } catch (e) {
      return this;
    }
  }

  String toCapitalized() => length > 0 ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}' : '';

  String toTitleCase() => replaceAll(RegExp(' +'), ' ').split(' ').map((str) => str.toCapitalized()).join(' ');

  String firstLetter() {
    try {
      return substring(0, 1);
    } catch (e) {
      return this;
    }
  }

  String firstCharacter() {
    try {
      return characters.first.toUpperCase();
    } catch (e) {
      return this;
    }
  }
}

extension A on int {
  String get number {
    return NumberFormat.compactCurrency(decimalDigits: 0, locale: 'en_US', name: '').format(this).toString();
  }
}

extension B on String {
  String get removeUnUsed {
    return replaceAll('+', '').replaceAll(' ', '');
  }

  String dateMilliFormat(String formatKey) {
    return DateFormat(formatKey, 'en').format(DateTime.fromMillisecondsSinceEpoch(int.parse(this)).toLocal());
  }

  String dateParse(String formatKey) {
    return DateFormat(formatKey, 'en').format(DateTime.parse(this).toLocal());
  }
}

extension C on DateTime {
  String formatDateTime(String formatKey) {
    return DateFormat(formatKey, 'en').format(this);
  }
}
