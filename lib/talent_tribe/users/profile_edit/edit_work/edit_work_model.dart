import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'edit_work_widget.dart' show EditWorkWidget;
import 'package:flutter/material.dart';

class EditWorkModel extends FlutterFlowModel<EditWorkWidget> {
  ///  Local state fields for this page.

  int? count;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for User_Status component.
  late UserStatusModel userStatusModel;
  // Model for AppVersion_Checker component.
  late AppVersionCheckerModel appVersionCheckerModel;
  // State field(s) for CareerDomainsList widget.
  String? careerDomainsListValue;
  FormFieldController<String>? careerDomainsListValueController;
  // State field(s) for totalExperince widget.
  FocusNode? totalExperinceFocusNode;
  TextEditingController? totalExperinceTextController;
  String? Function(BuildContext, String?)?
      totalExperinceTextControllerValidator;
  String? _totalExperinceTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'jsa4vu6e' /* Total_experience is required */,
      );
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }
    if (val.length > 2) {
      return 'Maximum 2 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for CTC widget.
  FocusNode? ctcFocusNode;
  TextEditingController? ctcTextController;
  String? Function(BuildContext, String?)? ctcTextControllerValidator;
  String? _ctcTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'm4usurtr' /* CTC is required */,
      );
    }

    if (val.length < 3) {
      return 'Requires at least 3 characters.';
    }
    if (val.length > 4) {
      return 'Maximum 4 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for Currency widget.
  String? currencyValue;
  FormFieldController<String>? currencyValueController;
  // State field(s) for employementType widget.
  FormFieldController<String>? employementTypeValueController;
  // State field(s) for Notice widget.
  String? noticeValue;
  FormFieldController<String>? noticeValueController;

  @override
  void initState(BuildContext context) {
    userStatusModel = createModel(context, () => UserStatusModel());
    appVersionCheckerModel =
        createModel(context, () => AppVersionCheckerModel());
    totalExperinceTextControllerValidator =
        _totalExperinceTextControllerValidator;
    ctcTextControllerValidator = _ctcTextControllerValidator;
  }

  @override
  void dispose() {
    userStatusModel.dispose();
    appVersionCheckerModel.dispose();
    totalExperinceFocusNode?.dispose();
    totalExperinceTextController?.dispose();

    ctcFocusNode?.dispose();
    ctcTextController?.dispose();
  }

  /// Additional helper methods.
  String? get employementTypeValue => employementTypeValueController?.value;
}
