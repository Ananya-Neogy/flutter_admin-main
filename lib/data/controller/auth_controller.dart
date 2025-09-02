// import 'package:flutter/material.dart';

// import '../../presentation/journeys/Auth/Signin/Model/LoginApiResModel.dart';
// import '../../presentation/libraries/AppContents/ProgressLibs/LoaderOverlay.dart';
// import '../core/api_constants.dart';
// import '../core/api_functions.dart';
// import '../models/AppModel/status_api_res_model.dart';

// class AuthController {
//   Map<String, dynamic> _body = {};

//   set body(Map<String, dynamic> value) {
//     _body = value;

//   }

//   Future<LoginApiResModel> get getLoginResponse => _doLogin();
//   Future<LoginApiResModel> get getLoginGoogleResponse => _doLoginWithGoogle();
//   Future<StatusApiResModel> get getRegisterResponse => _doRegister();

//   Future<StatusApiResModel> get logoutAccount => _logoutAccount();

//   Future<StatusApiResModel> get deleteAccount => _deleteAccount();

//   Future<StatusApiResModel> get forgotPassword => _forgotPasswordApi();

//   ///------ Login Api ------
//   Future<LoginApiResModel> _doLogin() async {
//     LoginApiResModel loginApiResModel= LoginApiResModel();
//     try {
//       final response = await ApiFun.apiRequestHttpRawBody(ApiConstants.signIn, _body);
//       loginApiResModel = LoginApiResModel.fromJson(response);
//       debugPrint('---- Api response  Login: ${loginApiResModel.message}');
//     } catch (e) {
//       debugPrint('---- Error of Login Api : $e');
//     }
//     return loginApiResModel;
//   }
//   ///------ Register Api ------
//   Future<StatusApiResModel> _doRegister() async {
//     StatusApiResModel model= StatusApiResModel();
//     try {
//       final response = await ApiFun.apiRequestHttpRawBody(ApiConstants.register, _body);
//       model = StatusApiResModel.fromJson(response);
//     } catch (e) {
//       debugPrint('---- Error of register Api : $e');
//     }
//     return model;
//   }

//   Future<LoginApiResModel> _doLoginWithGoogle() async {
//     LoginApiResModel loginApiResModel= LoginApiResModel();
//     try {
//       final response = await ApiFun.apiRequestHttpRawBody(ApiConstants.googleLogin, _body);
//       loginApiResModel = LoginApiResModel.fromJson(response);
//       debugPrint('---- Api response  Login: ${loginApiResModel.message}');
//     } catch (e) {
//       debugPrint('---- Error of Login Api : $e');
//     }
//     return loginApiResModel;
//   }

//   ///----- Signup Api calling ----------
// /*  Future<RegisterApiResModel> _doRegister() async {
//     RegisterApiResModel model = RegisterApiResModel();
//     try {
//       final response = await ApiFun.apiRequestHttpRawBody(ApiConstants.register, _body);
//       model = RegisterApiResModel.fromJson(response);
//       debugPrint('---- Api response  register: ${model.data}');
//     } catch (e) {
//       debugPrint('---- Error of register Api : $e');
//     }
//     return model;
//   }*/

// ////---------- Logout Api Calling -----------
//   Future<StatusApiResModel> _logoutAccount() async {
//     StatusApiResModel model=StatusApiResModel();
//     try {
//       final response = await ApiFun.apiRequestHttpRawBody(ApiConstants.signOut, {});
//        model = StatusApiResModel.fromJson(response);
//       debugPrint('---- Api response  Logout : ${model.message}');
//     } catch (e) {
//       debugPrint('---- Error of Logout  Api : $e');
//     }
//     return model;
//   }
// ////---------- Delete Api Calling -----------
//   Future<StatusApiResModel> _deleteAccount () async {
//     StatusApiResModel model=StatusApiResModel();
//     try {
//       final response = await ApiFun.apiRequestHttpRawBody('', {});
//       model = StatusApiResModel.fromJson(response);
//       debugPrint('---- Api response  Delete : ${model.message}');
//     } catch (e) {
//       debugPrint('---- Error of Delete  Api : $e');
//     }
//     return model;
//   }
//   /////----------Forgot password api calling ---------(Don't chnage this Please )
//   Future<void> forgotPasswordController(BuildContext context, String email) async {
//     try {

//     } catch (error) {
//       hideSimpleLoaderOverlay();
//       debugPrint("Forgot password error: $error");
//     }
//   }

//   ////---------- Logout Api Calling -----------
//   Future<StatusApiResModel> _forgotPasswordApi() async {
//     StatusApiResModel model=StatusApiResModel();
//     try {
//       final response = await ApiFun.apiRequestHttpRawBody(ApiConstants.forgotPassword, _body);
//       model = StatusApiResModel.fromJson(response);
//     } catch (e) {
//       debugPrint('---- Error of forgot password  Api : $e');
//     }
//     return model;
//   }
// }
