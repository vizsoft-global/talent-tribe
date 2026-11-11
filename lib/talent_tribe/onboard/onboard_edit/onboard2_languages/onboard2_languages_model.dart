import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'onboard2_languages_widget.dart' show Onboard2LanguagesWidget;
import 'package:flutter/material.dart';

class Onboard2LanguagesModel extends FlutterFlowModel<Onboard2LanguagesWidget> {
  ///  Local state fields for this page.

  int? count;

  List<dynamic> languageList = [];
  void addToLanguageList(dynamic item) => languageList.add(item);
  void removeFromLanguageList(dynamic item) => languageList.remove(item);
  void removeAtIndexFromLanguageList(int index) => languageList.removeAt(index);
  void insertAtIndexInLanguageList(int index, dynamic item) =>
      languageList.insert(index, item);
  void updateLanguageListAtIndex(int index, Function(dynamic) updateFn) =>
      languageList[index] = updateFn(languageList[index]);

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for dropdown widget.
  String? dropdownValue;
  FormFieldController<String>? dropdownValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
