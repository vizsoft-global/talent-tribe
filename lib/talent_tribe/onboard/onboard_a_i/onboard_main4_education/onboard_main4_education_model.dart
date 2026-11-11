import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'onboard_main4_education_widget.dart' show OnboardMain4EducationWidget;
import 'package:flutter/material.dart';

class OnboardMain4EducationModel
    extends FlutterFlowModel<OnboardMain4EducationWidget> {
  ///  Local state fields for this page.

  List<dynamic> educationList1 = [];
  void addToEducationList1(dynamic item) => educationList1.add(item);
  void removeFromEducationList1(dynamic item) => educationList1.remove(item);
  void removeAtIndexFromEducationList1(int index) =>
      educationList1.removeAt(index);
  void insertAtIndexInEducationList1(int index, dynamic item) =>
      educationList1.insert(index, item);
  void updateEducationList1AtIndex(int index, Function(dynamic) updateFn) =>
      educationList1[index] = updateFn(educationList1[index]);

  int? count = 0;

  List<dynamic> workList1 = [];
  void addToWorkList1(dynamic item) => workList1.add(item);
  void removeFromWorkList1(dynamic item) => workList1.remove(item);
  void removeAtIndexFromWorkList1(int index) => workList1.removeAt(index);
  void insertAtIndexInWorkList1(int index, dynamic item) =>
      workList1.insert(index, item);
  void updateWorkList1AtIndex(int index, Function(dynamic) updateFn) =>
      workList1[index] = updateFn(workList1[index]);

  String addMore = 'hide';

  String clearValues = 'show';

  ///  State fields for stateful widgets in this page.

  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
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
        'tocf7ecn' /* University is required */,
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
        '6ee8v7sr' /* Course is required */,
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
        's5quvu9s' /* Percentage is required */,
      );
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    universityTextControllerValidator = _universityTextControllerValidator;
    courseTextControllerValidator = _courseTextControllerValidator;
    percentageTextControllerValidator = _percentageTextControllerValidator;
  }

  @override
  void dispose() {
    universityFocusNode?.dispose();
    universityTextController?.dispose();

    courseFocusNode?.dispose();
    courseTextController?.dispose();

    percentageFocusNode?.dispose();
    percentageTextController?.dispose();
  }
}
