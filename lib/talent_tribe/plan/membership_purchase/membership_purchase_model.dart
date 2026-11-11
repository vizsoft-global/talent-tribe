import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'membership_purchase_widget.dart' show MembershipPurchaseWidget;
import 'package:flutter/material.dart';

class MembershipPurchaseModel
    extends FlutterFlowModel<MembershipPurchaseWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for User_Status component.
  late UserStatusModel userStatusModel;
  // Model for AppVersion_Checker component.
  late AppVersionCheckerModel appVersionCheckerModel;
  // Stores action output result for [Firestore Query - Query a collection] action in PlanSingle widget.
  MembersRecord? membershipResult1;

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
