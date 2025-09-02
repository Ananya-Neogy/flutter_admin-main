import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:wizard/data/core/dependency_init.dart';
import 'package:flutter/material.dart';
import 'hive_database_keys.dart';
import 'dart:html' as html;

class HiveDatabase {
  //initialize local storage for web
  static initializeHive() async {
    if (kIsWeb) {
      // No initialization needed for localStorage
    }
    getIt<HiveDatabase>().initCountNotifiers();
  }

  // Save data with key
  saveKeyValueData(dynamic value, String key) async {
    if (kIsWeb) {
      html.window.localStorage[key] = value.toString();
    }
  }

  //get data with key
  String getKeyValueData(String key) {
    if (kIsWeb) {
      return html.window.localStorage[key] ?? '';
    }
    return '';
  }

  // Save model data
  saveModelData(dynamic model, String key) async {
    if (kIsWeb) {
      html.window.localStorage[key] = jsonEncode(model);
    }
  }

  ///------- Login Type ---------
  void saveUserLoginType(String data) async {
    await saveKeyValueData(data, HiveDatabaseKeys.loginType);
  }

  String getUserLoginType() {
    final data = getKeyValueData(HiveDatabaseKeys.loginType);
    return data.isEmpty ? "email" : data;
  }

  ///------- Profile Image ---------
  void saveProfileImage(String image) async {
    await saveKeyValueData(image, HiveDatabaseKeys.profileImage);
  }

  String getProfileImage() {
    final data = getKeyValueData(HiveDatabaseKeys.profileImage);
    return data.isEmpty ? "" : data;
  }

  void saveCountryCodeModel(dynamic model) async {
    await saveModelData(model, HiveDatabaseKeys.filterKey);
  }

  void saveAllReactionsModel(dynamic model) async {
    await saveModelData(model, HiveDatabaseKeys.allReactions);
  }

  void saveBankCodeModel(dynamic model) async {
    await saveModelData(model, HiveDatabaseKeys.bankCode);
  }

  void saveCommonDataModel(dynamic model) async {
    await saveModelData(model, HiveDatabaseKeys.commonData);
  }

  void saveCMSModel(dynamic model) async {
    await saveModelData(model, HiveDatabaseKeys.cms);
  }

  void saveActivityTypeModel(dynamic model) async {
    await saveModelData(model, HiveDatabaseKeys.activityType);
  }

  void saveUserDetailsModel(dynamic model) async {
    await saveModelData(model, HiveDatabaseKeys.userDetails);
  }

  void saveUserId(String userId) async {
    await saveKeyValueData(userId, HiveDatabaseKeys.userID);
  }

  String getUserId() {
    return getKeyValueData(HiveDatabaseKeys.userID);
  }

  void saveIsMe(bool isMe) async {
    await saveKeyValueData(isMe.toString(), HiveDatabaseKeys.isMe);
  }

  bool getIsMe() {
    final value = getKeyValueData(HiveDatabaseKeys.isMe);
    return value.toLowerCase() == 'true';
  }

  void saveAccessToken(String token) async {
    await saveKeyValueData(token, HiveDatabaseKeys.accessToken);
  }

  String getAccessToken() {
    return getKeyValueData(HiveDatabaseKeys.accessToken);
  }

  void removeUserSfData() {
    if (kIsWeb) {
      html.window.localStorage.remove(HiveDatabaseKeys.accessToken);
      html.window.localStorage.remove(HiveDatabaseKeys.userID);
      html.window.localStorage.remove(HiveDatabaseKeys.userDetails);
      html.window.localStorage.remove(HiveDatabaseKeys.isMe);
      html.window.localStorage.remove(HiveDatabaseKeys.loginType);
      html.window.localStorage.remove(HiveDatabaseKeys.profileImage);
    }
  }

  ValueNotifier<int> tabSelNotif = ValueNotifier<int>(0);
  ValueNotifier<int> notificationCount = ValueNotifier<int>(0);

  // unread notification counts
  int getNotificationItemCount() {
    final value = getKeyValueData(HiveDatabaseKeys.notificationCount);
    return int.tryParse(value) ?? 0;
  }

  void saveNotificationItemCount(int count) async {
    await saveKeyValueData(
        count.toString(), HiveDatabaseKeys.notificationCount);
    notificationCount.value = count;
  }

  ///------------ SET ValueNotifier initial values -------------------
  void initCountNotifiers() {
    notificationCount.value = getNotificationItemCount();
  }
}
