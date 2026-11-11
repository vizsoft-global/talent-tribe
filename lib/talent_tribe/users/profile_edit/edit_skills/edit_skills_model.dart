import '/flutter_flow/flutter_flow_util.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'edit_skills_widget.dart' show EditSkillsWidget;
import 'package:flutter/material.dart';

class EditSkillsModel extends FlutterFlowModel<EditSkillsWidget> {
  ///  Local state fields for this page.

  int? count;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for User_Status component.
  late UserStatusModel userStatusModel;
  // Model for AppVersion_Checker component.
  late AppVersionCheckerModel appVersionCheckerModel;
  // State field(s) for skill widget.
  FocusNode? skillFocusNode;
  TextEditingController? skillTextController;
  String? Function(BuildContext, String?)? skillTextControllerValidator;
  String? _skillTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '1wb95i5e' /* Field is required */,
      );
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    userStatusModel = createModel(context, () => UserStatusModel());
    appVersionCheckerModel =
        createModel(context, () => AppVersionCheckerModel());
    skillTextControllerValidator = _skillTextControllerValidator;
  }

  @override
  void dispose() {
    userStatusModel.dispose();
    appVersionCheckerModel.dispose();
    skillFocusNode?.dispose();
    skillTextController?.dispose();
  }
}
