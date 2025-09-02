import 'dart:async';
import 'dart:convert';
import 'package:wizard/common/constants/AppMessages.dart';
import 'package:wizard/common/constants/route_constants.dart';
import 'package:wizard/common/extensions/CommonFun.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../../common/constants/Api_Utils.dart';
import '../core/api_constants.dart';

class ApiFun {
  ApiFun._();

  static Future<dynamic> apiGet(String endpoint) async {
    final isConnected = await checkInternetAndGoForward();
    if (isConnected) {
      try {
        http.Response response = await http
            .get(Uri.parse(ApiConstants.baseUrl + endpoint), headers: {
          'Accept': 'application/json',
          "x-access-token": ApiConstants.accessToken,
        });
        final res = jsonDecode(response.body.toString());
        if (response.statusCode == 502 && kDebugMode) {}
        if (res['error'] == 2 &&
            res['message'] == "Unauthorized access token") {}
        if (kDebugMode) {
          debugPrint('$endpoint Api Res ----: ${response.body}');
        }
        return jsonDecode(response.body.toString());
      } catch (e, stackTrace) {
        if (kDebugMode) {
          debugPrint('---- Api endpoint $endpoint error: $e');
          debugPrint('---- Api endpoint $endpoint stackTrace: $stackTrace');
          debugPrint('---- Api endpoint $endpoint error: $e');
        }
      }
    }
  }

  static Future<dynamic> apiRequestHttpRawBody(
      String endpoint, Map<String, dynamic> body,
      {String method = ApiMethods.post}) async {
    final isConnected = await checkInternetAndGoForward();
    if (isConnected) {
      try {
        var headers = {
          'Content-Type': 'application/json',
          'x-access-token': '${ApiConstants.accessToken}',
        };
        var request =
            http.Request(method, Uri.parse(ApiConstants.baseUrl + endpoint));
        request.body = json.encode(body);
        request.headers.addAll(headers);
        http.StreamedResponse response = await request.send();
        var responseData = await response.stream.toBytes();
        String responseString = String.fromCharCodes(responseData);
        final jsonData = jsonDecode(responseString);

        debugPrint('$endpoint Api Res : $jsonData');
        return jsonData;
      } catch (e) {
        debugPrint("Api error in $endpoint: $e");
      }
    }
  }

  static Future<bool> checkInternetAndGoForward() async {
    final isInternetAvailable = await checkInternet();
    if (isInternetAvailable) {
      return true;
    } else {
      // TODO show internet not available message
    }
    return false;
  }
}
