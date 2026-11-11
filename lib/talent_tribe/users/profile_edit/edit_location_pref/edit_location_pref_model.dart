import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'edit_location_pref_widget.dart' show EditLocationPrefWidget;
import 'package:flutter/material.dart';

class EditLocationPrefModel extends FlutterFlowModel<EditLocationPrefWidget> {
  ///  Local state fields for this page.

  String countryStatus = 'show';

  String? stateStatus = 'show';

  int? count;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for User_Status component.
  late UserStatusModel userStatusModel;
  // Model for AppVersion_Checker component.
  late AppVersionCheckerModel appVersionCheckerModel;
  // State field(s) for Country-dropdown widget.
  String? countryDropdownValue;
  FormFieldController<String>? countryDropdownValueController;
  // Stores action output result for [Custom Action - isoRetrun] action in Country-dropdown widget.
  String? isoReturnCountry1;
  // Stores action output result for [Backend Call - API (StateList)] action in Country-dropdown widget.
  ApiCallResponse? stateListResult1;
  // State field(s) for Region-dropdown widget.
  String? regionDropdownValue;
  FormFieldController<String>? regionDropdownValueController;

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
