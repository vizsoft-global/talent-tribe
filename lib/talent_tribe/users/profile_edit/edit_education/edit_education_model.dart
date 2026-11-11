import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'edit_education_widget.dart' show EditEducationWidget;
import 'package:flutter/material.dart';

class EditEducationModel extends FlutterFlowModel<EditEducationWidget> {
  ///  Local state fields for this page.

  int? count = 0;

  String addMore = 'hide';

  ///  State fields for stateful widgets in this page.

  final formKey2 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // Model for User_Status component.
  late UserStatusModel userStatusModel;
  // Model for AppVersion_Checker component.
  late AppVersionCheckerModel appVersionCheckerModel;
  // State field(s) for higheredulist widget.
  String? higheredulistValue;
  FormFieldController<String>? higheredulistValueController;
  // State field(s) for university widget.
  FocusNode? universityFocusNode;
  TextEditingController? universityTextController;
  String? Function(BuildContext, String?)? universityTextControllerValidator;
  String? _universityTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'q28y0y3w' /* University is required */,
      );
    }

    return null;
  }

  // State field(s) for course widget.
  FocusNode? courseFocusNode;
  TextEditingController? courseTextController;
  String? Function(BuildContext, String?)? courseTextControllerValidator;
  String? _courseTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'lrln5cam' /* course is required */,
      );
    }

    return null;
  }

  // State field(s) for courseType widget.
  String? courseTypeValue;
  FormFieldController<String>? courseTypeValueController;
  DateTime? datePicked1;
  DateTime? datePicked2;
  // State field(s) for Percentage widget.
  FocusNode? percentageFocusNode;
  TextEditingController? percentageTextController;
  String? Function(BuildContext, String?)? percentageTextControllerValidator;
  String? _percentageTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'lhhd73wv' /* Percentage is required */,
      );
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    userStatusModel = createModel(context, () => UserStatusModel());
    appVersionCheckerModel =
        createModel(context, () => AppVersionCheckerModel());
    universityTextControllerValidator = _universityTextControllerValidator;
    courseTextControllerValidator = _courseTextControllerValidator;
    percentageTextControllerValidator = _percentageTextControllerValidator;
  }

  @override
  void dispose() {
    userStatusModel.dispose();
    appVersionCheckerModel.dispose();
    universityFocusNode?.dispose();
    universityTextController?.dispose();

    courseFocusNode?.dispose();
    courseTextController?.dispose();

    percentageFocusNode?.dispose();
    percentageTextController?.dispose();
  }
}
