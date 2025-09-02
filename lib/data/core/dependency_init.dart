import 'package:wizard/data/controller/auth_controller.dart';
import 'package:wizard/data/controller/common_api_controller.dart';
import 'package:wizard/data/controller/profile_controller.dart';
import 'package:get_it/get_it.dart';
import '../data_sources/data_sources_hive_database.dart';

final getIt = GetIt.instance;

void initSetup() {
  getIt.registerSingleton<HiveDatabase>(HiveDatabase());
  getIt.registerSingleton<CommonApiController>(CommonApiController());

  getIt.registerSingleton<ProfileController>(ProfileController());
}
