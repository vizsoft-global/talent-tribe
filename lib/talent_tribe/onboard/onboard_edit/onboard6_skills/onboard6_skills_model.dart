import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'onboard6_skills_widget.dart' show Onboard6SkillsWidget;
import 'package:flutter/material.dart';

class Onboard6SkillsModel extends FlutterFlowModel<Onboard6SkillsWidget> {
  ///  Local state fields for this page.

  int? count;

  List<String> skillList1 = [];
  void addToSkillList1(String item) => skillList1.add(item);
  void removeFromSkillList1(String item) => skillList1.remove(item);
  void removeAtIndexFromSkillList1(int index) => skillList1.removeAt(index);
  void insertAtIndexInSkillList1(int index, String item) =>
      skillList1.insert(index, item);
  void updateSkillList1AtIndex(int index, Function(String) updateFn) =>
      skillList1[index] = updateFn(skillList1[index]);

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for skill widget.
  FocusNode? skillFocusNode;
  TextEditingController? skillTextController;
  String? Function(BuildContext, String?)? skillTextControllerValidator;
  String? _skillTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'fnezpudy' /* Field is required */,
      );
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (CountryList)] action in Button widget.
  ApiCallResponse? countryRslt1;
  // Stores action output result for [Custom Action - isoRetrun] action in Button widget.
  String? isoInitialRslt1;
  // Stores action output result for [Backend Call - API (StateList)] action in Button widget.
  ApiCallResponse? sateResult1;

  @override
  void initState(BuildContext context) {
    skillTextControllerValidator = _skillTextControllerValidator;
  }

  @override
  void dispose() {
    skillFocusNode?.dispose();
    skillTextController?.dispose();
  }
}
