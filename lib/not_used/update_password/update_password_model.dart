import '/flutter_flow/flutter_flow_util.dart';
import 'update_password_widget.dart' show UpdatePasswordWidget;
import 'package:flutter/material.dart';

class UpdatePasswordModel extends FlutterFlowModel<UpdatePasswordWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for old-password widget.
  late FocusNode oldPasswordPasswordVisibilityFocusNode;
  FocusNode? oldPasswordFocusNode;
  TextEditingController? oldPasswordTextController;
  late bool oldPasswordVisibility;
  String? Function(BuildContext, String?)? oldPasswordTextControllerValidator;
  String? _oldPasswordTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '40vwnuhu' /* Field is required */,
      );
    }

    if (val.length < 8) {
      return FFLocalizations.of(context).getText(
        'o50xazqt' /* minimum 8 characters */,
      );
    }

    return null;
  }

  // State field(s) for new-password widget.
  late FocusNode newPasswordPasswordVisibilityFocusNode;
  FocusNode? newPasswordFocusNode;
  TextEditingController? newPasswordTextController;
  late bool newPasswordVisibility;
  String? Function(BuildContext, String?)? newPasswordTextControllerValidator;
  String? _newPasswordTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'k4y57ayy' /* Field is required */,
      );
    }

    if (val.length < 8) {
      return FFLocalizations.of(context).getText(
        'iux9wtou' /* minimum 8 characters */,
      );
    }

    return null;
  }

  // State field(s) for confirm-paswword widget.
  late FocusNode confirmPaswwordPasswordVisibilityFocusNode;
  FocusNode? confirmPaswwordFocusNode;
  TextEditingController? confirmPaswwordTextController;
  late bool confirmPaswwordVisibility;
  String? Function(BuildContext, String?)?
      confirmPaswwordTextControllerValidator;
  String? _confirmPaswwordTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '11hsxo73' /* Field is required */,
      );
    }

    if (val.length < 8) {
      return FFLocalizations.of(context).getText(
        '4jxhf2d5' /* minimum 8 characters */,
      );
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    oldPasswordPasswordVisibilityFocusNode = FocusNode();
    oldPasswordVisibility = false;
    oldPasswordTextControllerValidator = _oldPasswordTextControllerValidator;
    newPasswordPasswordVisibilityFocusNode = FocusNode();
    newPasswordVisibility = false;
    newPasswordTextControllerValidator = _newPasswordTextControllerValidator;
    confirmPaswwordPasswordVisibilityFocusNode = FocusNode();
    confirmPaswwordVisibility = false;
    confirmPaswwordTextControllerValidator =
        _confirmPaswwordTextControllerValidator;
  }

  @override
  void dispose() {
    oldPasswordFocusNode?.dispose();
    oldPasswordTextController?.dispose();
    oldPasswordPasswordVisibilityFocusNode.dispose();
    newPasswordFocusNode?.dispose();
    newPasswordTextController?.dispose();
    newPasswordPasswordVisibilityFocusNode.dispose();
    confirmPaswwordFocusNode?.dispose();
    confirmPaswwordTextController?.dispose();
    confirmPaswwordPasswordVisibilityFocusNode.dispose();
  }
}
