import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'edit_education_comp_widget.dart' show EditEducationCompWidget;
import 'package:flutter/material.dart';

class EditEducationCompModel extends FlutterFlowModel<EditEducationCompWidget> {
  ///  Local state fields for this component.

  int? index;

  List<EducationStruct> education = [];
  void addToEducation(EducationStruct item) => education.add(item);
  void removeFromEducation(EducationStruct item) => education.remove(item);
  void removeAtIndexFromEducation(int index) => education.removeAt(index);
  void insertAtIndexInEducation(int index, EducationStruct item) =>
      education.insert(index, item);
  void updateEducationAtIndex(int index, Function(EducationStruct) updateFn) =>
      education[index] = updateFn(education[index]);

  EducationStruct? partEdu;
  void updatePartEduStruct(Function(EducationStruct) updateFn) {
    updateFn(partEdu ??= EducationStruct());
  }

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for university widget.
  FocusNode? universityFocusNode;
  TextEditingController? universityTextController;
  String? Function(BuildContext, String?)? universityTextControllerValidator;
  String? _universityTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'spnv5sew' /* Institute Name is required */,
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
        'eu7kwujt' /* Course is required */,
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
        'bczskex9' /* CGPA/Percentage is required */,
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
