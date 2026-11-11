import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/index.dart';
import 'welcome_widget.dart' show WelcomeWidget;
import 'package:flutter/material.dart';

class WelcomeModel extends FlutterFlowModel<WelcomeWidget> {
  ///  Local state fields for this page.

  String nextStatus = 'hide';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (CountryList)] action in Welcome widget.
  ApiCallResponse? countryRslt1;
  // Stores action output result for [Custom Action - isoRetrun] action in Welcome widget.
  String? isoInitialRslt1;
  // Stores action output result for [Backend Call - API (StateList)] action in Welcome widget.
  ApiCallResponse? sateResult1;
  // Model for AppVersion_Checker component.
  late AppVersionCheckerModel appVersionCheckerModel;

  @override
  void initState(BuildContext context) {
    appVersionCheckerModel =
        createModel(context, () => AppVersionCheckerModel());
  }

  @override
  void dispose() {
    appVersionCheckerModel.dispose();
  }
}
