import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/index.dart';
import 'signin_widget.dart' show SigninWidget;
import 'package:flutter/material.dart';

class SigninModel extends FlutterFlowModel<SigninWidget> {
  ///  Local state fields for this page.

  String? googleStatus = 'idle';

  String? phonenumber;

  String appleStatus = 'idle';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - API (CountryList)] action in Signin widget.
  ApiCallResponse? countryRslt1;
  // Stores action output result for [Custom Action - isoRetrun] action in Signin widget.
  String? isoInitialRslt1;
  // Stores action output result for [Backend Call - API (StateList)] action in Signin widget.
  ApiCallResponse? sateResult1;
  // Model for AppVersion_Checker component.
  late AppVersionCheckerModel appVersionCheckerModel;
  // Stores action output result for [Firestore Query - Query a collection] action in SignIN widget.
  IDMapRecord? idMapResultGoogle1;
  // Stores action output result for [Firestore Query - Query a collection] action in Apple widget.
  IDMapRecord? idMapResultApple1;
  // State field(s) for Email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  String? _emailTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '0ktbpv19' /* Field is required */,
      );
    }

    return null;
  }

  // State field(s) for password widget.
  late FocusNode passwordPasswordVisibilityFocusNode;
  FocusNode? passwordFocusNode;
  TextEditingController? passwordTextController;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? passwordTextControllerValidator;
  String? _passwordTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'kzo1hqkj' /* Field is required */,
      );
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    appVersionCheckerModel =
        createModel(context, () => AppVersionCheckerModel());
    emailTextControllerValidator = _emailTextControllerValidator;
    passwordPasswordVisibilityFocusNode = FocusNode();
    passwordVisibility = false;
    passwordTextControllerValidator = _passwordTextControllerValidator;
  }

  @override
  void dispose() {
    appVersionCheckerModel.dispose();
    emailFocusNode?.dispose();
    emailTextController?.dispose();

    passwordFocusNode?.dispose();
    passwordTextController?.dispose();
    passwordPasswordVisibilityFocusNode.dispose();
  }
}
