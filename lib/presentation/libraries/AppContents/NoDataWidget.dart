import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../generated/assets.dart';
import '../../themes/app_color.dart';

class NoDataFound extends StatelessWidget {
  final String? title;
  final String? subTitle;
  final String? lottie;
  final String? retryTxt;
  final Function() onRefresh;

  const NoDataFound(
      {Key? key,
      required this.onRefresh,
      this.title,
      this.subTitle,
      this.lottie,
      this.retryTxt})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(
              bottom: (retryTxt ?? '').isEmpty ? 0 : 50,
            ),
            child: Lottie.asset(
                lottie ?? Assets.assetsAnimationsEmptySearchData,
                fit: BoxFit.cover,
                width: 200,
                height: 200),
          ),
          if ((title ?? '').isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 35),
              child: Text(
                title ?? 'OPPS!',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                    color: Theme.of(context).cardColor),
                maxLines: 4,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(top: 24, left: 20, right: 20),
            child: Text(
              subTitle ?? "No data found",
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: 14,
                  color: AppColor.black50),
              maxLines: 4,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if ((retryTxt ?? '').isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 120),
              child: OutlinedButton(
                  style: ButtonStyle(
                    //minimumSize: MaterialStateProperty.all(const Size(50, 30)),
                    padding: WidgetStateProperty.all(
                        const EdgeInsets.symmetric(horizontal: 55)),
                    backgroundColor: WidgetStateProperty.all(Colors.white),
                    overlayColor:
                        WidgetStateProperty.all(Colors.orange.shade50),
                    elevation: WidgetStateProperty.all(12),
                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25.0)),
                    ),
                  ),
                  child: Text(
                    retryTxt ?? 'Retry',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                        color: Colors.grey.shade600),
                  ),
                  onPressed: onRefresh),
            ),
        ],
      ),
    );
  }
}
