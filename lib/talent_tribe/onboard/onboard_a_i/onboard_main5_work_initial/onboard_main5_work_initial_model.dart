import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'onboard_main5_work_initial_widget.dart'
    show OnboardMain5WorkInitialWidget;
import 'package:flutter/material.dart';

class OnboardMain5WorkInitialModel
    extends FlutterFlowModel<OnboardMain5WorkInitialWidget> {
  ///  Local state fields for this page.

  String? userExpStatus = '';

  String changeExp = 'show';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for WorkingStatus widget.
  FormFieldController<String>? workingStatusValueController;
  // State field(s) for NoticePeriod widget.
  FocusNode? noticePeriodFocusNode;
  TextEditingController? noticePeriodTextController;
  String? Function(BuildContext, String?)? noticePeriodTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    noticePeriodFocusNode?.dispose();
    noticePeriodTextController?.dispose();
  }

  /// Additional helper methods.
  String? get workingStatusValue => workingStatusValueController?.value;
}
