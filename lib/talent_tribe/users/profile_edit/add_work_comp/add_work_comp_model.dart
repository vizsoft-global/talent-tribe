import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'add_work_comp_widget.dart' show AddWorkCompWidget;
import 'package:flutter/material.dart';

class AddWorkCompModel extends FlutterFlowModel<AddWorkCompWidget> {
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
        'w0ytwt8z' /* Field is required */,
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
        '5oms4570' /* Field is required */,
      );
    }

    return null;
  }

  // State field(s) for WorkingStatus widget.
  FormFieldController<String>? workingStatusValueController;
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
  String? get workingStatusValue => workingStatusValueController?.value;
}
