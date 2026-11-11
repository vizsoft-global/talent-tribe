import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_web_view.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/plan/payment_checker/payment_checker_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'verify_payment_model.dart';
export 'verify_payment_model.dart';

class VerifyPaymentWidget extends StatefulWidget {
  const VerifyPaymentWidget({super.key});

  static String routeName = 'VerifyPayment';
  static String routePath = '/verifyPayment';

  @override
  State<VerifyPaymentWidget> createState() => _VerifyPaymentWidgetState();
}

class _VerifyPaymentWidgetState extends State<VerifyPaymentWidget> {
  late VerifyPaymentModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => VerifyPaymentModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (_model.paymentprocess == 'initial') {
        await Future.delayed(
          Duration(
            milliseconds: 3000,
          ),
        );
        _model.paymentprocess = 'payment';
        safeSetState(() {});
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return StreamBuilder<List<TranslationRecord>>(
      stream: queryTranslationRecord(
        queryBuilder: (translationRecord) => translationRecord.where(
          'name',
          isEqualTo: 'verifypayment',
        ),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            body: Center(
              child: SizedBox(
                width: 20.0,
                height: 20.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            ),
          );
        }
        List<TranslationRecord> verifyPaymentTranslationRecordList =
            snapshot.data!;

        return Title(
            title: 'VerifyPayment',
            color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
            child: GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
                FocusManager.instance.primaryFocus?.unfocus();
              },
              child: PopScope(
                canPop: false,
                child: Scaffold(
                  key: scaffoldKey,
                  backgroundColor:
                      FlutterFlowTheme.of(context).secondaryBackground,
                  appBar: AppBar(
                    backgroundColor: FlutterFlowTheme.of(context).tertiary,
                    automaticallyImplyLeading: false,
                    title: Stack(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      children: [
                        wrapWithModel(
                          model: _model.paymentCheckerModel,
                          updateCallback: () => safeSetState(() {}),
                          child: PaymentCheckerWidget(),
                        ),
                        Align(
                          alignment: AlignmentDirectional(-1.0, 0.0),
                          child: FlutterFlowIconButton(
                            borderColor: FlutterFlowTheme.of(context).alternate,
                            borderRadius: 100.0,
                            borderWidth: 1.0,
                            buttonSize: 40.0,
                            icon: Icon(
                              Icons.arrow_back_rounded,
                              color: FlutterFlowTheme.of(context).primaryText,
                              size: 24.0,
                            ),
                            onPressed: () async {
                              context.pushNamed(CheckoutWidget.routeName);
                            },
                          ),
                        ),
                      ],
                    ),
                    actions: [],
                    flexibleSpace: FlexibleSpaceBar(
                      background: ClipRRect(
                        borderRadius: BorderRadius.circular(0.0),
                        child: Image.asset(
                          'assets/images/Appbar-Bg-White.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    centerTitle: false,
                    elevation: 0.0,
                  ),
                  body: SafeArea(
                    top: true,
                    child: Stack(
                      children: [
                        wrapWithModel(
                          model: _model.userStatusModel,
                          updateCallback: () => safeSetState(() {}),
                          child: UserStatusWidget(),
                        ),
                        wrapWithModel(
                          model: _model.appVersionCheckerModel,
                          updateCallback: () => safeSetState(() {}),
                          child: AppVersionCheckerWidget(),
                        ),
                        Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Expanded(
                                child: Stack(
                                  children: [
                                    if (_model.paymentprocess == 'initial')
                                      Align(
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Lottie.asset(
                                                'assets/jsons/card_loading_payment.json',
                                                width: 208.0,
                                                height: 221.0,
                                                fit: BoxFit.contain,
                                                animate: true,
                                              ),
                                            ),
                                            Text(
                                              valueOrDefault<String>(
                                                FFLocalizations.of(context)
                                                    .getVariableText(
                                                  enText: () {
                                                    if (verifyPaymentTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageTitle
                                                            .en !=
                                                        '') {
                                                      return verifyPaymentTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageTitle
                                                          .en;
                                                    } else if (verifyPaymentTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageTitle
                                                            .en !=
                                                        '') {
                                                      return verifyPaymentTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageTitle
                                                          .en;
                                                    } else {
                                                      return verifyPaymentTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContent
                                                          .pageTitle;
                                                    }
                                                  }(),
                                                  arText: () {
                                                    if (verifyPaymentTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageTitle
                                                            .ar !=
                                                        '') {
                                                      return verifyPaymentTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageTitle
                                                          .ar;
                                                    } else if (verifyPaymentTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageTitle
                                                            .ar !=
                                                        '') {
                                                      return verifyPaymentTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageTitle
                                                          .ar;
                                                    } else {
                                                      return verifyPaymentTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContent
                                                          .pageTitle;
                                                    }
                                                  }(),
                                                ),
                                                'Processing Payment...',
                                              ),
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .titleLarge
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleLarge
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleLarge
                                                                .fontStyle,
                                                      ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    if (_model.paymentprocess == 'payment')
                                      FlutterFlowWebView(
                                        content: FFAppState().PaymentURL,
                                        bypass: false,
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        height:
                                            MediaQuery.sizeOf(context).height *
                                                1.0,
                                        verticalScroll: false,
                                        horizontalScroll: false,
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ));
      },
    );
  }
}
