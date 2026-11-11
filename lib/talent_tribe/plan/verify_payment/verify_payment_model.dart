import '/flutter_flow/flutter_flow_util.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/plan/payment_checker/payment_checker_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'verify_payment_widget.dart' show VerifyPaymentWidget;
import 'package:flutter/material.dart';

class VerifyPaymentModel extends FlutterFlowModel<VerifyPaymentWidget> {
  ///  Local state fields for this page.

  String paymentprocess = 'initial';

  String paymentstatus = 'initiated';

  ///  State fields for stateful widgets in this page.

  // Model for User_Status component.
  late UserStatusModel userStatusModel;
  // Model for AppVersion_Checker component.
  late AppVersionCheckerModel appVersionCheckerModel;
  // Model for PaymentChecker component.
  late PaymentCheckerModel paymentCheckerModel;

  @override
  void initState(BuildContext context) {
    userStatusModel = createModel(context, () => UserStatusModel());
    appVersionCheckerModel =
        createModel(context, () => AppVersionCheckerModel());
    paymentCheckerModel = createModel(context, () => PaymentCheckerModel());
  }

  @override
  void dispose() {
    userStatusModel.dispose();
    appVersionCheckerModel.dispose();
    paymentCheckerModel.dispose();
  }
}
