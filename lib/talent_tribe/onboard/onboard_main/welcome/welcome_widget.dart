import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/components/blank_loading/blank_loading_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'welcome_model.dart';
export 'welcome_model.dart';

class WelcomeWidget extends StatefulWidget {
  const WelcomeWidget({super.key});

  static String routeName = 'Welcome';
  static String routePath = '/welcome';

  @override
  State<WelcomeWidget> createState() => _WelcomeWidgetState();
}

class _WelcomeWidgetState extends State<WelcomeWidget> {
  late WelcomeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WelcomeModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      FFAppState().UserCreation = UsercreationStruct();
      _model.countryRslt1 = await CountryListCall.call(
        url: isWeb
            ? 'https://proxy.vizsoft.in/https://api.countrystatecity.in/'
            : 'https://api.countrystatecity.in/',
      );

      if ((_model.countryRslt1?.succeeded ?? true)) {
        _model.isoInitialRslt1 = await actions.isoRetrun(
          CountryListCall.name(
            (_model.countryRslt1?.jsonBody ?? ''),
          )?.toList(),
          CountryListCall.iso(
            (_model.countryRslt1?.jsonBody ?? ''),
          )?.toList(),
          'Kuwait',
        );
        FFAppState().updateUserCreationStruct(
          (e) => e
            ..updateUserLocation(
              (e) => e
                ..updateLocationList(
                  (e) => e
                    ..countryList = CountryListCall.name(
                      (_model.countryRslt1?.jsonBody ?? ''),
                    )!
                        .toList()
                    ..countryISOList = CountryListCall.iso(
                      (_model.countryRslt1?.jsonBody ?? ''),
                    )!
                        .toList(),
                )
                ..countryName = 'Kuwait'
                ..countryISO = _model.isoInitialRslt1,
            ),
        );
        _model.sateResult1 = await StateListCall.call(
          countryISO: _model.isoInitialRslt1,
          url: isWeb
              ? 'https://proxy.vizsoft.in/https://api.countrystatecity.in/'
              : 'https://api.countrystatecity.in/',
        );

        if ((_model.sateResult1?.succeeded ?? true)) {
          FFAppState().updateUserCreationStruct(
            (e) => e
              ..updateUserLocation(
                (e) => e
                  ..updateLocationList(
                    (e) => e
                      ..stateList = StateListCall.name(
                        (_model.sateResult1?.jsonBody ?? ''),
                      )!
                          .toList()
                      ..stateISOList = StateListCall.iso(
                        (_model.sateResult1?.jsonBody ?? ''),
                      )!
                          .toList(),
                  ),
              )
              ..userLocationPreferenceList = LocationListStruct(
                stateList: StateListCall.name(
                  (_model.sateResult1?.jsonBody ?? ''),
                ),
                stateISOList: StateListCall.iso(
                  (_model.sateResult1?.jsonBody ?? ''),
                ),
                countryList: CountryListCall.name(
                  (_model.countryRslt1?.jsonBody ?? ''),
                ),
                countryISOList: CountryListCall.iso(
                  (_model.countryRslt1?.jsonBody ?? ''),
                ),
              ),
          );
          _model.nextStatus = 'show';
          safeSetState(() {});
          return;
        } else {
          await showDialog(
            context: context,
            builder: (alertDialogContext) {
              return WebViewAware(
                child: AlertDialog(
                  content: Text(FFLocalizations.of(context).getVariableText(
                    enText: 'State api error..',
                    arText: 'خطأ في واجهة برمجة التطبيقات الخاصة بالولاية..',
                  )),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(alertDialogContext),
                      child: Text(FFLocalizations.of(context).getVariableText(
                        enText: 'Ok',
                        arText: 'نعم',
                      )),
                    ),
                  ],
                ),
              );
            },
          );
          return;
        }
      } else {
        await showDialog(
          context: context,
          builder: (alertDialogContext) {
            return WebViewAware(
              child: AlertDialog(
                content: Text(FFLocalizations.of(context).getVariableText(
                  enText: 'country api error',
                  arText: 'خطأ في واجهة برمجة التطبيقات الخاصة بالبلد',
                )),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(alertDialogContext),
                    child: Text(FFLocalizations.of(context).getVariableText(
                      enText: 'Ok',
                      arText: 'نعم',
                    )),
                  ),
                ],
              ),
            );
          },
        );
        return;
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
          isEqualTo: 'welcome',
        ),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            body: Container(
              width: 0.0,
              height: 0.0,
              child: BlankLoadingWidget(),
            ),
          );
        }
        List<TranslationRecord> welcomeTranslationRecordList = snapshot.data!;

        return Title(
            title: 'Welcome',
            color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
            child: GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
                FocusManager.instance.primaryFocus?.unfocus();
              },
              child: Scaffold(
                key: scaffoldKey,
                backgroundColor:
                    FlutterFlowTheme.of(context).secondaryBackground,
                appBar: AppBar(
                  backgroundColor: FlutterFlowTheme.of(context).tertiary,
                  automaticallyImplyLeading: false,
                  actions: [],
                  flexibleSpace: FlexibleSpaceBar(
                    background: ClipRRect(
                      borderRadius: BorderRadius.circular(0.0),
                      child: Image.asset(
                        'assets/images/Appbar-Bg.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  centerTitle: true,
                  elevation: 0.0,
                ),
                body: SafeArea(
                  top: true,
                  child: Container(
                    height: MediaQuery.sizeOf(context).height * 1.0,
                    child: Stack(
                      children: [
                        wrapWithModel(
                          model: _model.appVersionCheckerModel,
                          updateCallback: () => safeSetState(() {}),
                          child: AppVersionCheckerWidget(),
                        ),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.asset(
                            'assets/images/Get_Started.png',
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 3,
                              child: Align(
                                alignment: AlignmentDirectional(-1.0, 0.0),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 24.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8.0),
                                    child: Image.asset(
                                      'assets/images/wlcomeTT.png',
                                      width: 400.0,
                                      fit: BoxFit.contain,
                                      alignment: Alignment(-1.0, 0.0),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  valueOrDefault<double>(
                                    MediaQuery.sizeOf(context).width <
                                            kBreakpointMedium
                                        ? 24.0
                                        : 48.0,
                                    24.0,
                                  ),
                                  0.0,
                                  valueOrDefault<double>(
                                    MediaQuery.sizeOf(context).width <
                                            kBreakpointMedium
                                        ? 24.0
                                        : 48.0,
                                    24.0,
                                  ),
                                  0.0),
                              child: GradientText(
                                valueOrDefault<String>(
                                  FFLocalizations.of(context).getVariableText(
                                    enText: () {
                                      if (welcomeTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .en !=
                                          '') {
                                        return welcomeTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageTitle
                                            .en;
                                      } else if (welcomeTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .en !=
                                          '') {
                                        return welcomeTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageTitle
                                            .en;
                                      } else {
                                        return welcomeTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContent
                                            .pageTitle;
                                      }
                                    }(),
                                    arText: () {
                                      if (welcomeTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .ar !=
                                          '') {
                                        return welcomeTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageTitle
                                            .ar;
                                      } else if (welcomeTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .ar !=
                                          '') {
                                        return welcomeTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageTitle
                                            .ar;
                                      } else {
                                        return welcomeTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContent
                                            .pageTitle;
                                      }
                                    }(),
                                  ),
                                  'FIND YOUR NEXT CAREER MOVE',
                                ),
                                textAlign: TextAlign.center,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF2426A3),
                                      fontSize: 32.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                colors: [Color(0xFF2426A3), Color(0xFF202178)],
                                gradientDirection: GradientDirection.ltr,
                                gradientType: GradientType.linear,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 8.0, 0.0, 32.0),
                              child: Text(
                                valueOrDefault<String>(
                                  FFLocalizations.of(context).getVariableText(
                                    enText: () {
                                      if (welcomeTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageDescription
                                              .en !=
                                          '') {
                                        return welcomeTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageDescription
                                            .en;
                                      } else if (welcomeTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageDescription
                                              .en !=
                                          '') {
                                        return welcomeTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageDescription
                                            .en;
                                      } else {
                                        return welcomeTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContent
                                            .pageDescription;
                                      }
                                    }(),
                                    arText: () {
                                      if (welcomeTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageDescription
                                              .ar !=
                                          '') {
                                        return welcomeTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageDescription
                                            .ar;
                                      } else if (welcomeTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageDescription
                                              .ar !=
                                          '') {
                                        return welcomeTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageDescription
                                            .ar;
                                      } else {
                                        return welcomeTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContent
                                            .pageDescription;
                                      }
                                    }(),
                                  ),
                                  'Let us connect you with the rightjob just upload your resume,and we’ll handle the rest.',
                                ),
                                textAlign: TextAlign.center,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                            ),
                            Align(
                              alignment: AlignmentDirectional(0.0, -1.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    24.0, 0.0, 24.0, 16.0),
                                child: Container(
                                  width: MediaQuery.sizeOf(context).width * 0.4,
                                  height: 50.0,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xFF202178),
                                        Color(0xFF2426A3)
                                      ],
                                      stops: [0.3, 0.7],
                                      begin: AlignmentDirectional(0.34, -1.0),
                                      end: AlignmentDirectional(-0.34, 1.0),
                                    ),
                                    borderRadius: BorderRadius.circular(32.0),
                                    border: Border.all(
                                      color: Color(0xFF375DFB),
                                    ),
                                  ),
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      FFAppState().onboard = 'end';

                                      context.goNamed(SignupWidget.routeName);
                                    },
                                    text: valueOrDefault<String>(
                                      FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (welcomeTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionTypeTitle
                                                  .en !=
                                              '') {
                                            return welcomeTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .sectionTypeTitle
                                                .en;
                                          } else if (welcomeTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionTypeTitle
                                                  .en !=
                                              '') {
                                            return welcomeTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .sectionTypeTitle
                                                .en;
                                          } else {
                                            return welcomeTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .sectionTypeTitle;
                                          }
                                        }(),
                                        arText: () {
                                          if (welcomeTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionTypeTitle
                                                  .ar !=
                                              '') {
                                            return welcomeTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .sectionTypeTitle
                                                .ar;
                                          } else if (welcomeTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionTypeTitle
                                                  .ar !=
                                              '') {
                                            return welcomeTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .sectionTypeTitle
                                                .ar;
                                          } else {
                                            return welcomeTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .sectionTypeTitle;
                                          }
                                        }(),
                                      ),
                                      'Get Started',
                                    ),
                                    options: FFButtonOptions(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.4,
                                      height: 40.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 0.0, 16.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: Colors.transparent,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(0.0),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Align(
                                alignment: AlignmentDirectional(0.0, 1.0),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 24.0),
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      FFAppState().onboard = 'end';

                                      context.pushNamed(
                                        SigninWidget.routeName,
                                        extra: <String, dynamic>{
                                          '__transition_info__': TransitionInfo(
                                            hasTransition: true,
                                            transitionType:
                                                PageTransitionType.fade,
                                            duration: Duration(milliseconds: 0),
                                          ),
                                        },
                                      );
                                    },
                                    child: RichText(
                                      textScaler:
                                          MediaQuery.of(context).textScaler,
                                      key: ValueKey('RichText_nm20'),
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: valueOrDefault<String>(
                                              FFLocalizations.of(context)
                                                  .getVariableText(
                                                enText: () {
                                                  if (welcomeTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageTitle
                                                          .en !=
                                                      '') {
                                                    return welcomeTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageTitle
                                                        .en;
                                                  } else if (welcomeTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageTitle
                                                          .en !=
                                                      '') {
                                                    return welcomeTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageTitle
                                                        .en;
                                                  } else {
                                                    return welcomeTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContent
                                                        .pageTitle;
                                                  }
                                                }(),
                                                arText: () {
                                                  if (welcomeTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageTitle
                                                          .ar !=
                                                      '') {
                                                    return welcomeTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageTitle
                                                        .ar;
                                                  } else if (welcomeTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageTitle
                                                          .ar !=
                                                      '') {
                                                    return welcomeTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageTitle
                                                        .ar;
                                                  } else {
                                                    return welcomeTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContent
                                                        .pageTitle;
                                                  }
                                                }(),
                                              ),
                                              'Already have an account? ',
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  fontSize: 18.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.normal,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                          TextSpan(
                                            text: valueOrDefault<String>(
                                              FFLocalizations.of(context)
                                                  .getVariableText(
                                                enText: () {
                                                  if (welcomeTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageDescription
                                                          .en !=
                                                      '') {
                                                    return welcomeTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageDescription
                                                        .en;
                                                  } else if (welcomeTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageDescription
                                                          .en !=
                                                      '') {
                                                    return welcomeTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageDescription
                                                        .en;
                                                  } else {
                                                    return welcomeTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContent
                                                        .pageDescription;
                                                  }
                                                }(),
                                                arText: () {
                                                  if (welcomeTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageDescription
                                                          .ar !=
                                                      '') {
                                                    return welcomeTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageDescription
                                                        .ar;
                                                  } else if (welcomeTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageDescription
                                                          .ar !=
                                                      '') {
                                                    return welcomeTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageDescription
                                                        .ar;
                                                  } else {
                                                    return welcomeTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContent
                                                        .pageDescription;
                                                  }
                                                }(),
                                              ),
                                              'Login',
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .info,
                                                  fontSize: 18.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                  decoration:
                                                      TextDecoration.underline,
                                                ),
                                          )
                                        ],
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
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
