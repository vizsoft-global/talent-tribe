import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'onboard_main3_personal_widget.dart' show OnboardMain3PersonalWidget;
import 'package:flutter/material.dart';

class OnboardMain3PersonalModel
    extends FlutterFlowModel<OnboardMain3PersonalWidget> {
  ///  Local state fields for this page.

  String? countryStatus = 'show';

  String stateStatus = 'show';

  String cityStatus = 'hide';

  String preCountryStatus = 'show';

  String preStateStatus = 'show';

  int? count;

  String? dateFromCV;

  String? genderFromCV;

  String? nationalityFromCV;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_userProfileImage121 = false;
  FFUploadedFile uploadedLocalFile_userProfileImage121 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_userProfileImage121 = '';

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
        '5vbb5cjd' /* Field is required */,
      );
    }

    return null;
  }

  // State field(s) for email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  String? _emailTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'v53gny10' /* Field is required */,
      );
    }

    return null;
  }

  // State field(s) for phone widget.
  FocusNode? phoneFocusNode;
  TextEditingController? phoneTextController;
  String? Function(BuildContext, String?)? phoneTextControllerValidator;
  String? _phoneTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '4trv5z16' /* Phone number is required */,
      );
    }

    return null;
  }

  // State field(s) for LinkedIn widget.
  FocusNode? linkedInFocusNode;
  TextEditingController? linkedInTextController;
  String? Function(BuildContext, String?)? linkedInTextControllerValidator;
  DateTime? datePicked;
  // State field(s) for Gender widget.
  String? genderValue;
  FormFieldController<String>? genderValueController;
  // State field(s) for martialstatus widget.
  String? martialstatusValue;
  FormFieldController<String>? martialstatusValueController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController5;
  String? Function(BuildContext, String?)? textController5Validator;
  String? _textController5Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'w0s20hw3' /* Describe yourself is required */,
      );
    }

    return null;
  }

  // State field(s) for nationality widget.
  String? nationalityValue;
  FormFieldController<String>? nationalityValueController;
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
    fullnameTextControllerValidator = _fullnameTextControllerValidator;
    emailTextControllerValidator = _emailTextControllerValidator;
    phoneTextControllerValidator = _phoneTextControllerValidator;
    textController5Validator = _textController5Validator;
  }

  @override
  void dispose() {
    fullnameFocusNode?.dispose();
    fullnameTextController?.dispose();

    emailFocusNode?.dispose();
    emailTextController?.dispose();

    phoneFocusNode?.dispose();
    phoneTextController?.dispose();

    linkedInFocusNode?.dispose();
    linkedInTextController?.dispose();

    textFieldFocusNode?.dispose();
    textController5?.dispose();
  }
}
