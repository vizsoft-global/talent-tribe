import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'onboard7_location_widget.dart' show Onboard7LocationWidget;
import 'package:flutter/material.dart';

class Onboard7LocationModel extends FlutterFlowModel<Onboard7LocationWidget> {
  ///  Local state fields for this page.

  String countryStatus = 'show';

  String? stateStatus = 'show';

  int? count;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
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
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
