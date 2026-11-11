import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'edit_work_comp_widget.dart' show EditWorkCompWidget;
import 'package:flutter/material.dart';

class EditWorkCompModel extends FlutterFlowModel<EditWorkCompWidget> {
  ///  Local state fields for this component.

  DateTime? startDate;

  DateTime? endDate;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for designation widget.
  FocusNode? designationFocusNode;
  TextEditingController? designationTextController;
  String? Function(BuildContext, String?)? designationTextControllerValidator;
  String? _designationTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'akpq7219' /* Designation is required */,
      );
    }

    return null;
  }

  // State field(s) for company widget.
  FocusNode? companyFocusNode;
  TextEditingController? companyTextController;
  String? Function(BuildContext, String?)? companyTextControllerValidator;
  String? _companyTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'srtcdw8t' /* Company is required */,
      );
    }

    return null;
  }

  // State field(s) for WorkingStatusBoolean widget.
  FormFieldController<String>? workingStatusBooleanValueController;
  DateTime? datePicked1;
  DateTime? datePicked2;
  // State field(s) for NoticePeriod widget.
  FocusNode? noticePeriodFocusNode;
  TextEditingController? noticePeriodTextController;
  String? Function(BuildContext, String?)? noticePeriodTextControllerValidator;

  @override
  void initState(BuildContext context) {
    designationTextControllerValidator = _designationTextControllerValidator;
    companyTextControllerValidator = _companyTextControllerValidator;
  }

  @override
  void dispose() {
    designationFocusNode?.dispose();
    designationTextController?.dispose();

    companyFocusNode?.dispose();
    companyTextController?.dispose();

    noticePeriodFocusNode?.dispose();
    noticePeriodTextController?.dispose();
  }

  /// Additional helper methods.
  String? get workingStatusBooleanValue =>
      workingStatusBooleanValueController?.value;
}
