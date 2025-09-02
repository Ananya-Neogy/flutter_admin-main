import 'package:flutter/material.dart';

import '../core/api_constants.dart';
import '../core/api_functions.dart';
import '../models/AppModel/status_api_res_model.dart';

class ProfileController {



  Map<String, dynamic> _body = {};

  set body(Map<String, dynamic> value) {
    _body = value;
  }

  ////---------- all the Setter will changed acoordingly -----------

  ////---------- all the getter` will changed acoordingly -----------
  Future<StatusApiResModel> get getChangePersonalProfile => _changePersonalProfile();

  // Future<ProfileApiResModel> get getProfileInfo => _getProfileInfo();

  Future<StatusApiResModel> get changeProfilePassword => _changeProfilePassword();
  // Future<NotificationApiResModel> get getNotification => _getNotification();
  // Future<StatusApiResModel> get clearNotification => _clearNotification();
  // Future<StatusApiResModel> get clearNotificationSingle => _clearNotificationSingle();


  // Future<StatusApiResModel> get logoutAccount => _logoutAccount();

  ///------ Change Profile Api ------
  Future<StatusApiResModel> _changePersonalProfile() async {
    StatusApiResModel statusApiResModel = StatusApiResModel();

    ///------ change the model name Please
    try {
      ///----- Api constants name must be changed must be changed
      final response = await ApiFun.apiRequestHttpRawBody('', _body);
      statusApiResModel = StatusApiResModel.fromJson(response);
    } catch (e) {
      debugPrint('---- Error of Change Profile Api : $e');
    }
    return statusApiResModel;
  }

/*  Future<ProfileApiResModel> _getProfileInfo() async {
    ProfileApiResModel model = ProfileApiResModel();

    ///------ change the model name Please
    try {
      ///----- Api constants name must be changed must be changed
      final response = await ApiFun.apiGet(ApiConstants.profileInfo);
      model = ProfileApiResModel.fromJson(response);
    } catch (e) {
      debugPrint('---- Error of user Profile Api : $e');
    }
    return model;
  }*/

  Future<StatusApiResModel> _changeProfilePassword() async {
    StatusApiResModel model = StatusApiResModel();
    try {
      final response = await ApiFun.apiRequestHttpRawBody(ApiConstants.updatePassword, _body, method: "PUT");
      model = StatusApiResModel.fromJson(response);
    } catch (e) {
      debugPrint('---- change password api error : $e');
    }
    return model;
  }


/*  Future<NotificationApiResModel> _getNotification()async{
    NotificationApiResModel model = NotificationApiResModel();
    try {
      final response = await ApiFun.apiRequestHttpRawBody(ApiConstants.notification, _body);
      model = NotificationApiResModel.fromJson(response);
    } catch (e) {
      debugPrint('---- Notification api error : $e');
    }
    return model;
}*/

}
