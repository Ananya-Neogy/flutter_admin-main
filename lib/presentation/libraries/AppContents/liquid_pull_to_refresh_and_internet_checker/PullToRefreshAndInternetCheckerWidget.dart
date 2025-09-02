import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import '../../../../common/extensions/CommonFun.dart';
import '../../../themes/app_color.dart';
import '../ProgressLibs/LoaderOverlay.dart';
import 'InternetConnectivity/internert_contectivity_bloc.dart';
import 'InternetConnectivity/internet_contectivity_state.dart';

class PullToRefreshAndInternetCheckerWidget extends StatefulWidget {
  final Widget child;

  const PullToRefreshAndInternetCheckerWidget({Key? key, required this.child}) : super(key: key);

  @override
  State<PullToRefreshAndInternetCheckerWidget> createState() => _PullToRefreshAndInternetCheckerWidgetState();
}

class _PullToRefreshAndInternetCheckerWidgetState extends State<PullToRefreshAndInternetCheckerWidget> {
  // String internetConnectionStatus = 'Checking';

  @override
  void initState() {
    super.initState();
    //checkInternetConnection();
  }

//-------- check internet connection function ----------
  /*Future<bool> checkInternetConnection({InternetConnectivityState? state}) async {
    //internetConnectionStatus = 'Checking';
    bool isInternetAvailable = await isInternetConnectionAvailable(context: context);
*/ /*  WidgetsBinding.instance.addPostFrameCallback((_) {
   //   setState(() {
        state is InternetNotAvailableState ? internetConnectionStatus = "Available" : internetConnectionStatus = "Unavailable";
     // });  widget.onReload();
    });
*/ /*
    return isInternetAvailable;
  }*/
//---------- main widget -----------
  @override
  Widget build(BuildContext context) {
    //debugPrint('------internetConnectionStatus: $internetConnectionStatus');
    return Scaffold(
      body: BlocBuilder<InternetVConnectivityBloc, InternetConnectivityState>(
        builder: (context, state) {
          if (state is InternetAvailableState) {
            return widget.child;
          } else if (state is InternetNotAvailableState) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: getScreenWidth(context),
                  child: Lottie.asset(
                    'assets/animations/no_internet.json',
                    width: 300,
                    height: 300,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 55),
                  child: Text(
                    'Your network seems to be down!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColor.primaryColor),
                    maxLines: 4,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 16),
                  child: Text(
                    'Please check your internet connection.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.normal, fontSize: 12, color: Colors.black54),
                    maxLines: 4,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            );
          } else {
            return showSimpleLoaderOverlay();
          }
        },
      ),
    );
  }


}
