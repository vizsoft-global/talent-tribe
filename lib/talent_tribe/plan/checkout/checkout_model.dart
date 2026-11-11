import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'checkout_widget.dart' show CheckoutWidget;
import 'package:flutter/material.dart';

class CheckoutModel extends FlutterFlowModel<CheckoutWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for User_Status component.
  late UserStatusModel userStatusModel;
  // Model for AppVersion_Checker component.
  late AppVersionCheckerModel appVersionCheckerModel;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  SettingRecord? settingsResult1;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  IDMapRecord? mainOrderIdIosResult1;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  OrdersRecord? orderNewIos1;
  // Stores action output result for [RevenueCat - Purchase] action in Button widget.
  bool? didPurchasedTab2;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  MembersRecord? memberCurrentDoc1;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  IDMapRecord? idMapResul1;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  SettingRecord? forPaymentResult1;
  // Stores action output result for [Backend Call - API (POST MainTAP ChargeAPI)] action in Button widget.
  ApiCallResponse? paymentApiReponse1;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  IDMapRecord? mainOrderIdResult1;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  OrdersRecord? orderNew1;

  @override
  void initState(BuildContext context) {
    userStatusModel = createModel(context, () => UserStatusModel());
    appVersionCheckerModel =
        createModel(context, () => AppVersionCheckerModel());
  }

  @override
  void dispose() {
    userStatusModel.dispose();
    appVersionCheckerModel.dispose();
  }
}
