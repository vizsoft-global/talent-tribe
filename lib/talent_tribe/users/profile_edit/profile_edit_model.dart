import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'profile_edit_widget.dart' show ProfileEditWidget;
import 'package:flutter/material.dart';

class ProfileEditModel extends FlutterFlowModel<ProfileEditWidget> {
  ///  Local state fields for this page.

  String? countryStatus = 'show';

  String? stateStatus = 'show';

  String? cityStatus = 'show';

  int cityChangedStatus = 0;

  DateTime? dobDate;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for User_Status component.
  late UserStatusModel userStatusModel;
  // Model for AppVersion_Checker component.
  late AppVersionCheckerModel appVersionCheckerModel;
  bool isDataUploading_uploadDataAvf = false;
  FFUploadedFile uploadedLocalFile_uploadDataAvf =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataAvf = '';

  // State field(s) for login-email widget.
  FocusNode? loginEmailFocusNode;
  TextEditingController? loginEmailTextController;
  String? Function(BuildContext, String?)? loginEmailTextControllerValidator;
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
        'xybxhxhg' /* Full name is required */,
      );
    }

    if (val.length > 20) {
      return 'Maximum 20 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  DateTime? datePicked;
  // State field(s) for gender widget.
  FormFieldController<String>? genderValueController;
  // State field(s) for phonenumber widget.
  FocusNode? phonenumberFocusNode;
  TextEditingController? phonenumberTextController;
  String? Function(BuildContext, String?)? phonenumberTextControllerValidator;
  String? _phonenumberTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'm5y8jrbv' /* Field is required */,
      );
    }

    if (val.length < 8) {
      return 'Requires at least 8 characters.';
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  // State field(s) for LinkedIn widget.
  FocusNode? linkedInFocusNode;
  TextEditingController? linkedInTextController;
  String? Function(BuildContext, String?)? linkedInTextControllerValidator;
  // State field(s) for nationality widget.
  String? nationalityValue;
  FormFieldController<String>? nationalityValueController;
  // State field(s) for Country widget.
  String? countryValue;
  FormFieldController<String>? countryValueController;
  // Stores action output result for [Custom Action - isoRetrun] action in Country widget.
  String? isoReturn21;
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
    userStatusModel = createModel(context, () => UserStatusModel());
    appVersionCheckerModel =
        createModel(context, () => AppVersionCheckerModel());
    fullnameTextControllerValidator = _fullnameTextControllerValidator;
    phonenumberTextControllerValidator = _phonenumberTextControllerValidator;
  }

  @override
  void dispose() {
    userStatusModel.dispose();
    appVersionCheckerModel.dispose();
    loginEmailFocusNode?.dispose();
    loginEmailTextController?.dispose();

    fullnameFocusNode?.dispose();
    fullnameTextController?.dispose();

    phonenumberFocusNode?.dispose();
    phonenumberTextController?.dispose();

    textFieldFocusNode?.dispose();
    textController4?.dispose();

    linkedInFocusNode?.dispose();
    linkedInTextController?.dispose();
  }

  /// Additional helper methods.
  String? get genderValue => genderValueController?.value;
}
