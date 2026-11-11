import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'test_widget.dart' show TestWidget;
import 'package:flutter/material.dart';

class TestModel extends FlutterFlowModel<TestWidget> {
  ///  Local state fields for this page.

  bool result1 = false;

  String? fileURL;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadData7n42121 = false;
  FFUploadedFile uploadedLocalFile_uploadData7n42121 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (PDFtoImgConverter)] action in Button widget.
  ApiCallResponse? apiResult1;
  // Stores action output result for [Gemini - Text From Image] action in Button widget.
  String? result;
  // Stores action output result for [Custom Action - result] action in Button widget.
  dynamic directtest;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
