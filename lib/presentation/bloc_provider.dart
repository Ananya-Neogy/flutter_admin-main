import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'libraries/AppContents/liquid_pull_to_refresh_and_internet_checker/InternetConnectivity/internert_contectivity_bloc.dart';

class BlocProviderList {
  static List<BlocProvider> providers = [
    BlocProvider<InternetVConnectivityBloc>(
        create: (BuildContext context) => InternetVConnectivityBloc()),
    // BlocProvider<LoginBloc>(create: (BuildContext context) => LoginBloc()),
    // BlocProvider<OtpBloc>(create: (BuildContext context) => OtpBloc()),
  ];
}
