import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'onboard_main1_upload_widget.dart' show OnboardMain1UploadWidget;
import 'package:flutter/material.dart';

class OnboardMain1UploadModel
    extends FlutterFlowModel<OnboardMain1UploadWidget> {
  ///  Local state fields for this page.

  String uploadstatus = 'hide';

  String message = ' ';

  String? aiResponse;

  String uploading = 'no';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_userCreationTimePDFfile1 = false;
  FFUploadedFile uploadedLocalFile_userCreationTimePDFfile1 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (PDFtoImgConverter New)] action in Container widget.
  ApiCallResponse? userCreationTimePDFtoIMG;
  // Stores action output result for [Gemini - Text From Image] action in Container widget.
  String? result;
  // Stores action output result for [Custom Action - result] action in Container widget.
  dynamic usercreationJsonResult1;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
