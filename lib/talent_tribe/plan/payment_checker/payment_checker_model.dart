import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/instant_timer.dart';
import 'payment_checker_widget.dart' show PaymentCheckerWidget;
import 'package:flutter/material.dart';

class PaymentCheckerModel extends FlutterFlowModel<PaymentCheckerWidget> {
  ///  State fields for stateful widgets in this component.

  InstantTimer? instantTimer;
  // Stores action output result for [Backend Call - API (GET MAINTAP ChargeAPI)] action in PaymentChecker widget.
  ApiCallResponse? apiResult25o;
  // Stores action output result for [Firestore Query - Query a collection] action in PaymentChecker widget.
  OrdersRecord? existsOrderRslt1;
  // Stores action output result for [Firestore Query - Query a collection] action in PaymentChecker widget.
  MembersRecord? memberCurrentDoc1;
  // Stores action output result for [Firestore Query - Query a collection] action in PaymentChecker widget.
  IDMapRecord? idMapResul1;
  // Stores action output result for [Firestore Query - Query a collection] action in PaymentChecker widget.
  OrdersRecord? existsOrderRslt2;
  // Stores action output result for [Firestore Query - Query a collection] action in PaymentChecker widget.
  OrdersRecord? existsOrderRslt3;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    instantTimer?.cancel();
  }
}
