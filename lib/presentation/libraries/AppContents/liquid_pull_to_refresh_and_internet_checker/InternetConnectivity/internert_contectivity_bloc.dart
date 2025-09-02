import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';


import 'internet_contectivity_events.dart';
import 'internet_contectivity_state.dart';

class InternetVConnectivityBloc extends Bloc<InternetConnectivityEvents, InternetConnectivityState> {
 // Connectivity connectivity = Connectivity();
  StreamSubscription? connectivitySubscription;

  InternetVConnectivityBloc() : super(InternetIntialState()) {
    //---- event fire When network is available
    on<InternetAvailableEvent>((event, emit) => emit(InternetAvailableState()));
    //---- event fire When network is not available
    on<InternetNotAvailableEvent>((event, emit) => emit(InternetNotAvailableState()));

    // connectivitySubscription = connectivity.onConnectivityChanged.listen((event) {
    //   if (event == ConnectivityResult.mobile || event == ConnectivityResult.wifi) {
    //     add(InternetAvailableEvent()); //---- Available Internet
    //   } else {
    //     add(InternetNotAvailableEvent()); //----  Not Available internet
    //   }
    // });
  }

  @override
  Future<void> close() {
    connectivitySubscription?.cancel(); //--- to dispose the connection whe the bloc ends
    return super.close();
  }
}
