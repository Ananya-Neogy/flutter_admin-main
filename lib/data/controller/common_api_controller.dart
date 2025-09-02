import 'dart:io';
import 'package:wizard/common/constants/AppKeys.dart';
import 'package:wizard/data/models/common_model/country_code_model.dart';
import 'package:flutter/material.dart';

import '../core/api_constants.dart';
import '../core/api_functions.dart';
import '../core/dependency_init.dart';
import '../data_sources/data_sources_hive_database.dart';

class CommonApiController {
  ///------ CountryList -------------
  Future<void> allCountryList() async {
    try {
      final response = await ApiFun.apiGet(ApiConstants.countryList);
      CountryCodeModel model = CountryCodeModel.fromJson(response);
      if (model.error == 0) {
        getIt<HiveDatabase>().saveCountryCodeModel(response);
      }
    } catch (e) {
      debugPrint('---- Country list api error: $e');
    }
  }

  Future<void> allReactionApiCall() async {
    try {
      final response = await ApiFun.apiGet(ApiConstants.allReactions);
      getIt<HiveDatabase>().saveAllReactionsModel(response);
    } catch (e) {
      debugPrint('---- All reaction api error: $e');
    }
  }


  // Actvity type list
  Future<void> allActivityTypeList() async {
    try {
      final response = await ApiFun.apiGet(ApiConstants.activityTypeList);

      getIt<HiveDatabase>().saveActivityTypeModel(response);
    } catch (e) {
      debugPrint('---- Activity type list api error: $e');
    }
  }

  
}
