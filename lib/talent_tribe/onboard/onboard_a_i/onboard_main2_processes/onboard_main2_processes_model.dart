import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'onboard_main2_processes_widget.dart' show OnboardMain2ProcessesWidget;
import 'package:flutter/material.dart';

class OnboardMain2ProcessesModel
    extends FlutterFlowModel<OnboardMain2ProcessesWidget> {
  ///  Local state fields for this page.

  int? count;

  String animation =
      'https://firebasestorage.googleapis.com/v0/b/talent-tribe-bmgk15.appspot.com/o/chat_17905038.json?alt=media&token=bc96933d-dda3-4558-9dda-6edbca13c905';

  List<String> skillList = [];
  void addToSkillList(String item) => skillList.add(item);
  void removeFromSkillList(String item) => skillList.remove(item);
  void removeAtIndexFromSkillList(int index) => skillList.removeAt(index);
  void insertAtIndexInSkillList(int index, String item) =>
      skillList.insert(index, item);
  void updateSkillListAtIndex(int index, Function(String) updateFn) =>
      skillList[index] = updateFn(skillList[index]);

  List<dynamic> languageList = [];
  void addToLanguageList(dynamic item) => languageList.add(item);
  void removeFromLanguageList(dynamic item) => languageList.remove(item);
  void removeAtIndexFromLanguageList(int index) => languageList.removeAt(index);
  void insertAtIndexInLanguageList(int index, dynamic item) =>
      languageList.insert(index, item);
  void updateLanguageListAtIndex(int index, Function(dynamic) updateFn) =>
      languageList[index] = updateFn(languageList[index]);

  String message = ' ';

  String? error;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Onboard-Main2_Processes widget.
  SettingRecord? aiPromptResult1;
  // Stores action output result for [Backend Call - API (GetDataFromImageGPT)] action in Onboard-Main2_Processes widget.
  ApiCallResponse? apiResultath;
  // Stores action output result for [Gemini - Text From Image] action in Onboard-Main2_Processes widget.
  String? result;
  // Stores action output result for [Custom Action - result] action in Onboard-Main2_Processes widget.
  dynamic usercreationJsonResult1;
  // Stores action output result for [Backend Call - API (GetProfileImage)] action in Onboard-Main2_Processes widget.
  ApiCallResponse? profileresult1;
  // Stores action output result for [Backend Call - API (CountryList)] action in Onboard-Main2_Processes widget.
  ApiCallResponse? countryRslt1;
  // Stores action output result for [Custom Action - isoRetrun] action in Onboard-Main2_Processes widget.
  String? isoInitialRslt1;
  // Stores action output result for [Backend Call - API (StateList)] action in Onboard-Main2_Processes widget.
  ApiCallResponse? sateResult1;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
