import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'onboard_main6_work_widget.dart' show OnboardMain6WorkWidget;
import 'package:flutter/material.dart';

class OnboardMain6WorkModel extends FlutterFlowModel<OnboardMain6WorkWidget> {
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

  String addMore = 'hide';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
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
        'jqpt4eyt' /* Experience in years is require... */,
      );
    }

    return null;
  }

  // State field(s) for TestTextField widget.
  FocusNode? testTextFieldFocusNode;
  TextEditingController? testTextFieldTextController;
  String? Function(BuildContext, String?)? testTextFieldTextControllerValidator;
  // State field(s) for CTC widget.
  FocusNode? ctcFocusNode;
  TextEditingController? ctcTextController;
  String? Function(BuildContext, String?)? ctcTextControllerValidator;
  String? _ctcTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'up90j9rd' /* CTC in thousands/year is requi... */,
      );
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
    totalExperinceTextControllerValidator =
        _totalExperinceTextControllerValidator;
    ctcTextControllerValidator = _ctcTextControllerValidator;
  }

  @override
  void dispose() {
    totalExperinceFocusNode?.dispose();
    totalExperinceTextController?.dispose();

    testTextFieldFocusNode?.dispose();
    testTextFieldTextController?.dispose();

    ctcFocusNode?.dispose();
    ctcTextController?.dispose();
  }

  /// Additional helper methods.
  String? get employementTypeValue => employementTypeValueController?.value;
}
