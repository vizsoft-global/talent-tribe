import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'onboard5_work_experience_widget.dart' show Onboard5WorkExperienceWidget;
import 'package:flutter/material.dart';

class Onboard5WorkExperienceModel
    extends FlutterFlowModel<Onboard5WorkExperienceWidget> {
  ///  Local state fields for this page.

  int? count;

  List<dynamic> workList1 = [];
  void addToWorkList1(dynamic item) => workList1.add(item);
  void removeFromWorkList1(dynamic item) => workList1.remove(item);
  void removeAtIndexFromWorkList1(int index) => workList1.removeAt(index);
  void insertAtIndexInWorkList1(int index, dynamic item) =>
      workList1.insert(index, item);
  void updateWorkList1AtIndex(int index, Function(dynamic) updateFn) =>
      workList1[index] = updateFn(workList1[index]);

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for designation widget.
  FocusNode? designationFocusNode;
  TextEditingController? designationTextController;
  String? Function(BuildContext, String?)? designationTextControllerValidator;
  String? _designationTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'hsrifi8b' /* Field is required */,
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
        'ef0aky3k' /* Field is required */,
      );
    }

    return null;
  }

  DateTime? datePicked1;
  DateTime? datePicked2;
  // State field(s) for WorkingStatus widget.
  FormFieldController<String>? workingStatusValueController;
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
