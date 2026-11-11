import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'user_status_widget.dart' show UserStatusWidget;
import 'package:flutter/material.dart';

class UserStatusModel extends FlutterFlowModel<UserStatusWidget> {
  ///  Local state fields for this component.

  int? refresh = 0;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (CountryList)] action in User_Status widget.
  ApiCallResponse? countryRslt1;
  // Stores action output result for [Custom Action - isoRetrun] action in User_Status widget.
  String? isoInitialRslt1;
  // Stores action output result for [Backend Call - API (StateList)] action in User_Status widget.
  ApiCallResponse? sateResult1;
  // Stores action output result for [Backend Call - Read Document] action in User_Status widget.
  UsersRecord? currentUserResult1;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
