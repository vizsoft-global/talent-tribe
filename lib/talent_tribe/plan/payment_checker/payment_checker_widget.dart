import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/instant_timer.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'payment_checker_model.dart';
export 'payment_checker_model.dart';

class PaymentCheckerWidget extends StatefulWidget {
  const PaymentCheckerWidget({super.key});

  @override
  State<PaymentCheckerWidget> createState() => _PaymentCheckerWidgetState();
}

class _PaymentCheckerWidgetState extends State<PaymentCheckerWidget> {
  late PaymentCheckerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaymentCheckerModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.instantTimer = InstantTimer.periodic(
        duration: Duration(milliseconds: 35000),
        callback: (timer) async {
          _model.apiResult25o = await GETMAINTAPChargeAPICall.call(
            chargeid: FFAppState().ChargeID,
            secreatKey: FFAppState().TAPsecretKey,
            url: isWeb == true
                ? 'https://proxy.vizsoft.in/https://api.tap.company/'
                : 'https://api.tap.company/',
          );

          if ((_model.apiResult25o?.succeeded ?? true)) {
            if (GETMAINTAPChargeAPICall.status(
                  (_model.apiResult25o?.jsonBody ?? ''),
                ) ==
                'INITIATED') {
              await Future.delayed(
                Duration(
                  milliseconds: 5000,
                ),
              );
              FFAppState().Refresh = FFAppState().Refresh + 1;
              safeSetState(() {});
            } else {
              if (GETMAINTAPChargeAPICall.status(
                    (_model.apiResult25o?.jsonBody ?? ''),
                  ) ==
                  'CAPTURED') {
                _model.existsOrderRslt1 = await queryOrdersRecordOnce(
                  queryBuilder: (ordersRecord) => ordersRecord.where(
                    'PaymentID',
                    isEqualTo: FFAppState().ChargeID,
                  ),
                  singleRecord: true,
                ).then((s) => s.firstOrNull);
                _model.memberCurrentDoc1 = await queryMembersRecordOnce(
                  queryBuilder: (membersRecord) => membersRecord.where(
                    'UserRef',
                    isEqualTo: currentUserReference,
                  ),
                  singleRecord: true,
                ).then((s) => s.firstOrNull);
                if ((_model.memberCurrentDoc1 != null) == true) {
                  await currentUserReference!.update(createUsersRecordData(
                    memberStatus: true,
                  ));
                  if (_model.memberCurrentDoc1!.endDate! >
                      getCurrentTimestamp) {
                    FFAppState().updateUserCartPlanStruct(
                      (e) => e
                        ..startDate = _model.memberCurrentDoc1?.startDate
                        ..endDate = functions.getDateForSubscription(
                            _model.memberCurrentDoc1!.endDate!,
                            FFAppState().userCartPlan.duration)
                        ..orderRef = _model.existsOrderRslt1?.reference,
                    );

                    await _model.memberCurrentDoc1!.reference.update({
                      ...createMembersRecordData(
                        status: 'Publish',
                        startDate: _model.memberCurrentDoc1?.startDate,
                        endDate: functions.getDateForSubscription(
                            _model.memberCurrentDoc1!.startDate!,
                            FFAppState().userCartPlan.duration),
                      ),
                      ...mapToFirestore(
                        {
                          'PresentPlanInfo': FieldValue.arrayUnion([
                            getPlanFirestoreData(
                              updatePlanStruct(
                                FFAppState().userCartPlan,
                                clearUnsetFields: false,
                              ),
                              true,
                            )
                          ]),
                        },
                      ),
                    });
                  } else {
                    FFAppState().updateUserCartPlanStruct(
                      (e) => e
                        ..startDate = getCurrentTimestamp
                        ..endDate = functions.getDateForSubscription(
                            getCurrentTimestamp,
                            FFAppState().userCartPlan.duration)
                        ..orderRef = _model.existsOrderRslt1?.reference,
                    );

                    await _model.memberCurrentDoc1!.reference.update({
                      ...createMembersRecordData(
                        status: 'Publish',
                        startDate: getCurrentTimestamp,
                        endDate: functions.getDateForSubscription(
                            getCurrentTimestamp,
                            FFAppState().userCartPlan.duration),
                      ),
                      ...mapToFirestore(
                        {
                          'PresentPlanInfo': FieldValue.arrayUnion([
                            getPlanFirestoreData(
                              updatePlanStruct(
                                FFAppState().userCartPlan,
                                clearUnsetFields: false,
                              ),
                              true,
                            )
                          ]),
                        },
                      ),
                    });
                  }
                } else {
                  FFAppState().updateUserCartPlanStruct(
                    (e) => e
                      ..startDate = getCurrentTimestamp
                      ..endDate = functions.getDateForSubscription(
                          getCurrentTimestamp,
                          FFAppState().userCartPlan.duration)
                      ..orderRef = _model.existsOrderRslt1?.reference,
                  );
                  _model.idMapResul1 = await queryIDMapRecordOnce(
                    queryBuilder: (iDMapRecord) => iDMapRecord.where(
                      'Type',
                      isEqualTo: 'Main',
                    ),
                    singleRecord: true,
                  ).then((s) => s.firstOrNull);

                  await currentUserReference!.update(createUsersRecordData(
                    memberStatus: true,
                    userMembershipId:
                        'TTMEM${_model.idMapResul1?.memberID.toString()}',
                  ));

                  await MembersRecord.collection.doc().set({
                    ...createMembersRecordData(
                      status: 'Publish',
                      createdAt: getCurrentTimestamp,
                      userRef: currentUserReference,
                      memberID:
                          'TTMEM${_model.idMapResul1?.memberID.toString()}',
                      userInfo: updateMemberDetailsStruct(
                        MemberDetailsStruct(
                          uid: currentUserUid,
                          name: currentUserDisplayName,
                          email: currentUserEmail,
                          phone: currentPhoneNumber,
                        ),
                        clearUnsetFields: false,
                        create: true,
                      ),
                      startDate: getCurrentTimestamp,
                      endDate: functions.getDateForSubscription(
                          getCurrentTimestamp,
                          FFAppState().userCartPlan.duration),
                    ),
                    ...mapToFirestore(
                      {
                        'PresentPlanInfo': [
                          getPlanFirestoreData(
                            updatePlanStruct(
                              FFAppState().userCartPlan,
                              clearUnsetFields: false,
                              create: true,
                            ),
                            true,
                          )
                        ],
                      },
                    ),
                  });

                  await _model.idMapResul1!.reference.update({
                    ...mapToFirestore(
                      {
                        'MemberID': FieldValue.increment(1),
                      },
                    ),
                  });
                }

                await _model.existsOrderRslt1!.reference
                    .update(createOrdersRecordData(
                  status: GETMAINTAPChargeAPICall.status(
                    (_model.apiResult25o?.jsonBody ?? ''),
                  ),
                  paymentType: GETMAINTAPChargeAPICall.paymentType(
                    (_model.apiResult25o?.jsonBody ?? ''),
                  ).toString(),
                  paymentMethod: GETMAINTAPChargeAPICall.paymentMethod(
                    (_model.apiResult25o?.jsonBody ?? ''),
                  ).toString(),
                ));

                context.goNamed(
                  SuccessWidget.routeName,
                  queryParameters: {
                    'dateExp': serializeParam(
                      _model.existsOrderRslt1?.endDate,
                      ParamType.DateTime,
                    ),
                  }.withoutNulls,
                );

                return;
              } else {
                _model.instantTimer?.cancel();
                _model.existsOrderRslt2 = await queryOrdersRecordOnce(
                  queryBuilder: (ordersRecord) => ordersRecord.where(
                    'PaymentID',
                    isEqualTo: FFAppState().ChargeID,
                  ),
                  singleRecord: true,
                ).then((s) => s.firstOrNull);

                await _model.existsOrderRslt2!.reference
                    .update(createOrdersRecordData(
                  status: GETMAINTAPChargeAPICall.status(
                    (_model.apiResult25o?.jsonBody ?? ''),
                  ),
                  paymentType: GETMAINTAPChargeAPICall.paymentType(
                    (_model.apiResult25o?.jsonBody ?? ''),
                  ).toString(),
                  paymentMethod: GETMAINTAPChargeAPICall.paymentMethod(
                    (_model.apiResult25o?.jsonBody ?? ''),
                  ).toString(),
                ));
                var confirmDialogResponse = await showDialog<bool>(
                      context: context,
                      builder: (alertDialogContext) {
                        return WebViewAware(
                          child: AlertDialog(
                            content: Text(GETMAINTAPChargeAPICall.status(
                              (_model.apiResult25o?.jsonBody ?? ''),
                            )!),
                            actions: [
                              TextButton(
                                onPressed: () =>
                                    Navigator.pop(alertDialogContext, false),
                                child: Text(
                                    FFLocalizations.of(context).getVariableText(
                                  enText: 'Cancel',
                                  arText: 'يلغي',
                                )),
                              ),
                              TextButton(
                                onPressed: () =>
                                    Navigator.pop(alertDialogContext, true),
                                child: Text(
                                    FFLocalizations.of(context).getVariableText(
                                  enText: 'Confirm',
                                  arText: 'يتأكد',
                                )),
                              ),
                            ],
                          ),
                        );
                      },
                    ) ??
                    false;

                context.goNamed(
                  FailedWidget.routeName,
                  queryParameters: {
                    'status': serializeParam(
                      GETMAINTAPChargeAPICall.status(
                        (_model.apiResult25o?.jsonBody ?? ''),
                      ),
                      ParamType.String,
                    ),
                  }.withoutNulls,
                );

                return;
              }
            }
          } else {
            _model.instantTimer?.cancel();
            var confirmDialogResponse = await showDialog<bool>(
                  context: context,
                  builder: (alertDialogContext) {
                    return WebViewAware(
                      child: AlertDialog(
                        content:
                            Text(FFLocalizations.of(context).getVariableText(
                          enText: 'Failed! TimeOut..',
                          arText: 'فشل! نفذ الوقت..',
                        )),
                        actions: [
                          TextButton(
                            onPressed: () =>
                                Navigator.pop(alertDialogContext, false),
                            child: Text(
                                FFLocalizations.of(context).getVariableText(
                              enText: 'Cancel',
                              arText: 'يلغي',
                            )),
                          ),
                          TextButton(
                            onPressed: () =>
                                Navigator.pop(alertDialogContext, true),
                            child: Text(
                                FFLocalizations.of(context).getVariableText(
                              enText: 'Confirm',
                              arText: 'يتأكد',
                            )),
                          ),
                        ],
                      ),
                    );
                  },
                ) ??
                false;
            _model.existsOrderRslt3 = await queryOrdersRecordOnce(
              queryBuilder: (ordersRecord) => ordersRecord.where(
                'PaymentID',
                isEqualTo: FFAppState().ChargeID,
              ),
              singleRecord: true,
            ).then((s) => s.firstOrNull);

            await _model.existsOrderRslt2!.reference
                .update(createOrdersRecordData(
              status: 'TIME out',
              paymentType: GETMAINTAPChargeAPICall.paymentType(
                (_model.apiResult25o?.jsonBody ?? ''),
              ).toString(),
              paymentMethod: GETMAINTAPChargeAPICall.paymentMethod(
                (_model.apiResult25o?.jsonBody ?? ''),
              ).toString(),
            ));
            confirmDialogResponse = await showDialog<bool>(
                  context: context,
                  builder: (alertDialogContext) {
                    return WebViewAware(
                      child: AlertDialog(
                        content: Text(GETMAINTAPChargeAPICall.status(
                          (_model.apiResult25o?.jsonBody ?? ''),
                        )!),
                        actions: [
                          TextButton(
                            onPressed: () =>
                                Navigator.pop(alertDialogContext, false),
                            child: Text(
                                FFLocalizations.of(context).getVariableText(
                              enText: 'Cancel',
                              arText: 'يلغي',
                            )),
                          ),
                          TextButton(
                            onPressed: () =>
                                Navigator.pop(alertDialogContext, true),
                            child: Text(
                                FFLocalizations.of(context).getVariableText(
                              enText: 'Confirm',
                              arText: 'يتأكد',
                            )),
                          ),
                        ],
                      ),
                    );
                  },
                ) ??
                false;

            context.goNamed(
              FailedWidget.routeName,
              queryParameters: {
                'status': serializeParam(
                  'Time Out!..',
                  ParamType.String,
                ),
              }.withoutNulls,
            );

            return;
          }
        },
        startImmediately: true,
      );
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container();
  }
}
