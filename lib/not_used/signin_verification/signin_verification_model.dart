import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/index.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'signin_verification_widget.dart' show SigninVerificationWidget;
import 'package:flutter/material.dart';

class SigninVerificationModel
    extends FlutterFlowModel<SigninVerificationWidget> {
  ///  Local state fields for this page.

  String resendStatus = 'hide';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for AppVersion_Checker component.
  late AppVersionCheckerModel appVersionCheckerModel;
  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;
  // State field(s) for Timer widget.
  final timerInitialTimeMs = 60000;
  int timerMilliseconds = 60000;
  String timerValue = StopWatchTimer.getDisplayTime(
    60000,
    hours: false,
    milliSecond: false,
  );
  FlutterFlowTimerController timerController =
      FlutterFlowTimerController(StopWatchTimer(mode: StopWatchMode.countDown));

  @override
  void initState(BuildContext context) {
    appVersionCheckerModel =
        createModel(context, () => AppVersionCheckerModel());
    pinCodeController = TextEditingController();
  }

  @override
  void dispose() {
    appVersionCheckerModel.dispose();
    pinCodeFocusNode?.dispose();
    pinCodeController?.dispose();

    timerController.dispose();
  }
}
