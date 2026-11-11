import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'onboard1_personal_widget.dart' show Onboard1PersonalWidget;
import 'package:flutter/material.dart';

class Onboard1PersonalModel extends FlutterFlowModel<Onboard1PersonalWidget> {
  ///  Local state fields for this page.

  String? countryStatus = 'show';

  String stateStatus = 'show';

  String cityStatus = 'hide';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_userProfileImage12121 = false;
  FFUploadedFile uploadedLocalFile_userProfileImage12121 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_userProfileImage12121 = '';

  // State field(s) for Prefix widget.
  String? prefixValue;
  FormFieldController<String>? prefixValueController;
  // State field(s) for fullname widget.
  FocusNode? fullnameFocusNode;
  TextEditingController? fullnameTextController;
  String? Function(BuildContext, String?)? fullnameTextControllerValidator;
  String? _fullnameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'xdn6ndh6' /* Field is required */,
      );
    }

    return null;
  }

  DateTime? datePicked;
  // State field(s) for Gender widget.
  String? genderValue;
  FormFieldController<String>? genderValueController;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for Country widget.
  String? countryValue;
  FormFieldController<String>? countryValueController;
  // Stores action output result for [Custom Action - isoRetrun] action in Country widget.
  String? isoReturn2;
  // Stores action output result for [Backend Call - API (StateList)] action in Country widget.
  ApiCallResponse? countryListResult1;
  // State field(s) for Region widget.
  String? regionValue;
  FormFieldController<String>? regionValueController;
  // Stores action output result for [Custom Action - isoRetrun] action in Region widget.
  String? isoReturnState1;
  // Stores action output result for [Backend Call - API (CityList)] action in Region widget.
  ApiCallResponse? cityListResult1;
  // State field(s) for City widget.
  String? cityValue;
  FormFieldController<String>? cityValueController;

  @override
  void initState(BuildContext context) {
    fullnameTextControllerValidator = _fullnameTextControllerValidator;
  }

  @override
  void dispose() {
    fullnameFocusNode?.dispose();
    fullnameTextController?.dispose();
  }
}
