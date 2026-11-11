import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/talent_tribe/app_update/app_version_pop_up_android/app_version_pop_up_android_widget.dart';
import '/talent_tribe/app_update/app_version_pop_up_i_o_s/app_version_pop_up_i_o_s_widget.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'app_version_checker_model.dart';
export 'app_version_checker_model.dart';

class AppVersionCheckerWidget extends StatefulWidget {
  const AppVersionCheckerWidget({super.key});

  @override
  State<AppVersionCheckerWidget> createState() =>
      _AppVersionCheckerWidgetState();
}

class _AppVersionCheckerWidgetState extends State<AppVersionCheckerWidget> {
  late AppVersionCheckerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AppVersionCheckerModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (isAndroid) {
        _model.appVersionResultAndroid = await querySettingRecordOnce(
          queryBuilder: (settingRecord) => settingRecord.where(
            'Type',
            isEqualTo: 'Company',
          ),
          singleRecord: true,
        ).then((s) => s.firstOrNull);
        if (FFAppConstants.appVersionAndroid <
            _model.appVersionResultAndroid!.mainAppVersionAndroid) {
          await showDialog(
            barrierDismissible: false,
            context: context,
            builder: (dialogContext) {
              return Dialog(
                elevation: 0,
                insetPadding: EdgeInsets.zero,
                backgroundColor: Colors.transparent,
                alignment: AlignmentDirectional(0.0, 0.0)
                    .resolve(Directionality.of(context)),
                child: WebViewAware(
                  child: Container(
                    width: MediaQuery.sizeOf(context).width * 0.95,
                    child: AppVersionPopUpAndroidWidget(),
                  ),
                ),
              );
            },
          );

          return;
        } else {
          return;
        }
      } else {
        if (isiOS) {
          _model.appVersionResultIOS = await querySettingRecordOnce(
            queryBuilder: (settingRecord) => settingRecord.where(
              'Type',
              isEqualTo: 'Company',
            ),
            singleRecord: true,
          ).then((s) => s.firstOrNull);
          if (FFAppConstants.appVersionIOS <
              _model.appVersionResultIOS!.mainAppVersionIOS) {
            await showDialog(
              barrierDismissible: false,
              context: context,
              builder: (dialogContext) {
                return Dialog(
                  elevation: 0,
                  insetPadding: EdgeInsets.zero,
                  backgroundColor: Colors.transparent,
                  alignment: AlignmentDirectional(0.0, 0.0)
                      .resolve(Directionality.of(context)),
                  child: WebViewAware(
                    child: Container(
                      width: MediaQuery.sizeOf(context).width * 0.95,
                      child: AppVersionPopUpIOSWidget(),
                    ),
                  ),
                );
              },
            );

            return;
          } else {
            return;
          }
        } else {
          return;
        }
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) => Container(),
    );
  }
}
