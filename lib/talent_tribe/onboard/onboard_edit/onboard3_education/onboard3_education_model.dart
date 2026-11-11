import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'onboard3_education_widget.dart' show Onboard3EducationWidget;
import 'package:flutter/material.dart';

class Onboard3EducationModel extends FlutterFlowModel<Onboard3EducationWidget> {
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

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for university widget.
  FocusNode? universityFocusNode;
  TextEditingController? universityTextController;
  String? Function(BuildContext, String?)? universityTextControllerValidator;
  String? _universityTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '3wvo4fim' /* Field is required */,
      );
    }

    return null;
  }

  // State field(s) for course widget.
  FocusNode? courseFocusNode;
  TextEditingController? courseTextController;
  String? Function(BuildContext, String?)? courseTextControllerValidator;
  DateTime? datePicked1;
  DateTime? datePicked2;
  // State field(s) for Percentage widget.
  FocusNode? percentageFocusNode;
  TextEditingController? percentageTextController;
  String? Function(BuildContext, String?)? percentageTextControllerValidator;

  @override
  void initState(BuildContext context) {
    universityTextControllerValidator = _universityTextControllerValidator;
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
