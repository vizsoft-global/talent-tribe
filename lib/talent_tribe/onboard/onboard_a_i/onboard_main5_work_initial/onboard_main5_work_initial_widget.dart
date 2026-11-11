import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'onboard_main5_work_initial_model.dart';
export 'onboard_main5_work_initial_model.dart';

class OnboardMain5WorkInitialWidget extends StatefulWidget {
  const OnboardMain5WorkInitialWidget({
    super.key,
    this.status,
  });

  final String? status;

  static String routeName = 'Onboard-Main5_WorkInitial';
  static String routePath = '/onboard-user-work-initial';

  @override
  State<OnboardMain5WorkInitialWidget> createState() =>
      _OnboardMain5WorkInitialWidgetState();
}

class _OnboardMain5WorkInitialWidgetState
    extends State<OnboardMain5WorkInitialWidget> {
  late OnboardMain5WorkInitialModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OnboardMain5WorkInitialModel());

    _model.noticePeriodTextController ??= TextEditingController();
    _model.noticePeriodFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<TranslationRecord>>(
      stream: queryTranslationRecord(
        queryBuilder: (translationRecord) => translationRecord.where(
          'name',
          isEqualTo: 'onboardworkinitial',
        ),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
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
        List<TranslationRecord> onboardMain5WorkInitialTranslationRecordList =
            snapshot.data!;

        return Title(
            title: 'Onboard-Main5_WorkInitial',
            color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
            child: GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
                FocusManager.instance.primaryFocus?.unfocus();
              },
              child: Scaffold(
                key: scaffoldKey,
                backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
                body: NestedScrollView(
                  floatHeaderSlivers: false,
                  headerSliverBuilder: (context, _) => [
                    SliverAppBar(
                      expandedHeight: 150.0,
                      pinned: false,
                      floating: false,
                      backgroundColor: FlutterFlowTheme.of(context).tertiary,
                      automaticallyImplyLeading: false,
                      actions: [],
                      flexibleSpace: FlexibleSpaceBar(
                        title: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              24.0, 0.0, 24.0, 24.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  context.goNamed(
                                      OnboardMain4EducationWidget.routeName);
                                },
                                child: Icon(
                                  Icons.arrow_back,
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  size: 24.0,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  valueOrDefault<String>(
                                    FFLocalizations.of(context).getVariableText(
                                      enText: () {
                                        if (onboardMain5WorkInitialTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageTitle
                                                .en !=
                                            '') {
                                          return onboardMain5WorkInitialTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .en;
                                        } else if (onboardMain5WorkInitialTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageTitle
                                                .en !=
                                            '') {
                                          return onboardMain5WorkInitialTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .en;
                                        } else {
                                          return onboardMain5WorkInitialTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContent
                                              .pageTitle;
                                        }
                                      }(),
                                      arText: () {
                                        if (onboardMain5WorkInitialTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageTitle
                                                .ar !=
                                            '') {
                                          return onboardMain5WorkInitialTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .ar;
                                        } else if (onboardMain5WorkInitialTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageTitle
                                                .ar !=
                                            '') {
                                          return onboardMain5WorkInitialTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .ar;
                                        } else {
                                          return onboardMain5WorkInitialTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContent
                                              .pageTitle;
                                        }
                                      }(),
                                    ),
                                    'Any Work Experience?',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .headlineMedium
                                                  .fontStyle,
                                        ),
                                        color: Colors.white,
                                        fontSize: 24.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ].divide(SizedBox(width: 16.0)),
                          ),
                        ),
                        background: ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.asset(
                            'assets/images/Head_(1).jpg',
                            fit: BoxFit.cover,
                          ),
                        ),
                        centerTitle: false,
                        expandedTitleScale: 1.0,
                      ),
                      elevation: 0.0,
                    )
                  ],
                  body: Builder(
                    builder: (context) {
                      return SafeArea(
                        top: false,
                        child: Padding(
                          padding: EdgeInsets.all(valueOrDefault<double>(
                            MediaQuery.sizeOf(context).width < kBreakpointMedium
                                ? 16.0
                                : 24.0,
                            0.0,
                          )),
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Form(
                                  key: _model.formKey,
                                  autovalidateMode: AutovalidateMode.disabled,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      FFButtonWidget(
                                        onPressed: () async {
                                          _model.userExpStatus = 'fresher';
                                          _model.changeExp = 'hide';
                                          safeSetState(() {});
                                        },
                                        text: valueOrDefault<String>(
                                          FFLocalizations.of(context)
                                              .getVariableText(
                                            enText: () {
                                              if (onboardMain5WorkInitialTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageTitle
                                                      .en !=
                                                  '') {
                                                return onboardMain5WorkInitialTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageTitle
                                                    .en;
                                              } else if (onboardMain5WorkInitialTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageTitle
                                                      .en !=
                                                  '') {
                                                return onboardMain5WorkInitialTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageTitle
                                                    .en;
                                              } else {
                                                return onboardMain5WorkInitialTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContent
                                                    .pageTitle;
                                              }
                                            }(),
                                            arText: () {
                                              if (onboardMain5WorkInitialTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageTitle
                                                      .ar !=
                                                  '') {
                                                return onboardMain5WorkInitialTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageTitle
                                                    .ar;
                                              } else if (onboardMain5WorkInitialTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageTitle
                                                      .ar !=
                                                  '') {
                                                return onboardMain5WorkInitialTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageTitle
                                                    .ar;
                                              } else {
                                                return onboardMain5WorkInitialTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContent
                                                    .pageTitle;
                                              }
                                            }(),
                                          ),
                                          'Fresher',
                                        ),
                                        options: FFButtonOptions(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          height: 50.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  24.0, 0.0, 24.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          color: () {
                                            if ((widget.status == 'fresher') &&
                                                (_model.changeExp == 'show')) {
                                              return FlutterFlowTheme.of(
                                                      context)
                                                  .secondary;
                                            } else if ((_model.userExpStatus ==
                                                    'fresher') &&
                                                (_model.changeExp == 'hide')) {
                                              return FlutterFlowTheme.of(
                                                      context)
                                                  .secondary;
                                            } else {
                                              return FlutterFlowTheme.of(
                                                      context)
                                                  .secondaryBackground;
                                            }
                                          }(),
                                          textStyle: FlutterFlowTheme.of(
                                                  context)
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
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                          elevation: 0.0,
                                          borderSide: BorderSide(
                                            width: 0.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 24.0),
                                        child: FFButtonWidget(
                                          onPressed: () async {
                                            _model.userExpStatus = 'experience';
                                            _model.changeExp = 'hide';
                                            safeSetState(() {});
                                          },
                                          text: valueOrDefault<String>(
                                            FFLocalizations.of(context)
                                                .getVariableText(
                                              enText: () {
                                                if (onboardMain5WorkInitialTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageSubtitle
                                                        .en !=
                                                    '') {
                                                  return onboardMain5WorkInitialTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageSubtitle
                                                      .en;
                                                } else if (onboardMain5WorkInitialTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageSubtitle
                                                        .en !=
                                                    '') {
                                                  return onboardMain5WorkInitialTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageSubtitle
                                                      .en;
                                                } else {
                                                  return onboardMain5WorkInitialTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageSubtitle;
                                                }
                                              }(),
                                              arText: () {
                                                if (onboardMain5WorkInitialTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageSubtitle
                                                        .ar !=
                                                    '') {
                                                  return onboardMain5WorkInitialTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageSubtitle
                                                      .ar;
                                                } else if (onboardMain5WorkInitialTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageSubtitle
                                                        .ar !=
                                                    '') {
                                                  return onboardMain5WorkInitialTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageSubtitle
                                                      .ar;
                                                } else {
                                                  return onboardMain5WorkInitialTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageSubtitle;
                                                }
                                              }(),
                                            ),
                                            'Experienced',
                                          ),
                                          options: FFButtonOptions(
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                1.0,
                                            height: 50.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    24.0, 0.0, 24.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: () {
                                              if ((widget.status ==
                                                      'experience') &&
                                                  (_model.changeExp ==
                                                      'show')) {
                                                return FlutterFlowTheme.of(
                                                        context)
                                                    .secondary;
                                              } else if ((_model
                                                          .userExpStatus ==
                                                      'experience') &&
                                                  (_model.changeExp ==
                                                      'hide')) {
                                                return FlutterFlowTheme.of(
                                                        context)
                                                    .secondary;
                                              } else {
                                                return FlutterFlowTheme.of(
                                                        context)
                                                    .secondaryBackground;
                                              }
                                            }(),
                                            textStyle: FlutterFlowTheme.of(
                                                    context)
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
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                            elevation: 0.0,
                                            borderSide: BorderSide(
                                              width: 0.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                        ),
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(0.0, 1.0),
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          height: 50.0,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                Color(0xFF202178),
                                                Color(0xFF2426A3)
                                              ],
                                              stops: [0.3, 0.7],
                                              begin: AlignmentDirectional(
                                                  1.0, 0.0),
                                              end:
                                                  AlignmentDirectional(-1.0, 0),
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: FFButtonWidget(
                                            onPressed: () async {
                                              if (_model.userExpStatus ==
                                                      null ||
                                                  _model.userExpStatus == '') {
                                                _model.userExpStatus =
                                                    widget.status;
                                              }
                                              if (_model.userExpStatus ==
                                                  'fresher') {
                                                await currentUserReference!
                                                    .update(
                                                        createUsersRecordData(
                                                  profileCompletedStatus: true,
                                                ));

                                                context.goNamed(
                                                    HomeWidget.routeName);
                                              } else {
                                                if (_model.userExpStatus ==
                                                    'experience') {
                                                  context.pushNamed(
                                                      OnboardMain6WorkWidget
                                                          .routeName);
                                                }
                                              }
                                            },
                                            text: valueOrDefault<String>(
                                              FFLocalizations.of(context)
                                                  .getVariableText(
                                                enText: () {
                                                  if (onboardMain5WorkInitialTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .sectionTypeTitle
                                                          .en !=
                                                      '') {
                                                    return onboardMain5WorkInitialTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .sectionTypeTitle
                                                        .en;
                                                  } else if (onboardMain5WorkInitialTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .sectionTypeTitle
                                                          .en !=
                                                      '') {
                                                    return onboardMain5WorkInitialTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .sectionTypeTitle
                                                        .en;
                                                  } else {
                                                    return onboardMain5WorkInitialTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContent
                                                        .sectionTypeTitle;
                                                  }
                                                }(),
                                                arText: () {
                                                  if (onboardMain5WorkInitialTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .sectionTypeTitle
                                                          .ar !=
                                                      '') {
                                                    return onboardMain5WorkInitialTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .sectionTypeTitle
                                                        .ar;
                                                  } else if (onboardMain5WorkInitialTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .sectionTypeTitle
                                                          .ar !=
                                                      '') {
                                                    return onboardMain5WorkInitialTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .sectionTypeTitle
                                                        .ar;
                                                  } else {
                                                    return onboardMain5WorkInitialTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContent
                                                        .sectionTypeTitle;
                                                  }
                                                }(),
                                              ),
                                              'Next',
                                            ),
                                            options: FFButtonOptions(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              height: 50.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: Color(0x00202178),
                                              textStyle: FlutterFlowTheme.of(
                                                      context)
                                                  .bodyMedium
                                                  .override(
                                                    font: GoogleFonts.inter(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryBackground,
                                                    fontSize: 16.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                              elevation: 0.0,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                ),
                                if ((_model.userExpStatus == 'experience') &&
                                    responsiveVisibility(
                                      context: context,
                                      phone: false,
                                      tablet: false,
                                      tabletLandscape: false,
                                      desktop: false,
                                    ))
                                  Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Align(
                                            alignment: AlignmentDirectional(
                                                -1.0, -1.0),
                                            child: Text(
                                              FFLocalizations.of(context)
                                                  .getText(
                                                'rxalywuk' /* Currently Working here */,
                                              ),
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                            ),
                                          ),
                                          Align(
                                            alignment:
                                                AlignmentDirectional(-1.0, 0.0),
                                            child: FlutterFlowRadioButton(
                                              options: [
                                                FFLocalizations.of(context)
                                                    .getText(
                                                  'wei341g9' /* Yes */,
                                                ),
                                                FFLocalizations.of(context)
                                                    .getText(
                                                  'gh39ubn7' /* No */,
                                                )
                                              ].toList(),
                                              onChanged: (val) =>
                                                  safeSetState(() {}),
                                              controller: _model
                                                      .workingStatusValueController ??=
                                                  FormFieldController<String>(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                '7obyq8wi' /* Yes */,
                                              )),
                                              optionHeight: 32.0,
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                              selectedTextStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                              buttonPosition:
                                                  RadioButtonPosition.left,
                                              direction: Axis.horizontal,
                                              radioButtonColor:
                                                  Color(0xFFFF4C9F),
                                              inactiveRadioButtonColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              toggleable: false,
                                              horizontalAlignment:
                                                  WrapAlignment.start,
                                              verticalAlignment:
                                                  WrapCrossAlignment.start,
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (_model.workingStatusValue == 'Yes')
                                        Align(
                                          alignment:
                                              AlignmentDirectional(-1.0, -1.0),
                                          child: Text(
                                            FFLocalizations.of(context).getText(
                                              '6nzfbegz' /* Notice Period */,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodySmall
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodySmall
                                                            .fontStyle,
                                                  ),
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                      Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller:
                                              _model.noticePeriodTextController,
                                          focusNode:
                                              _model.noticePeriodFocusNode,
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Color(0x00000000),
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: TextInputType.number,
                                          validator: _model
                                              .noticePeriodTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9]'))
                                          ],
                                        ),
                                      ),
                                    ].divide(SizedBox(height: 12.0)),
                                  ),
                                if (responsiveVisibility(
                                  context: context,
                                  phone: false,
                                  tablet: false,
                                  tabletLandscape: false,
                                  desktop: false,
                                ))
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 24.0, 0.0, 0.0),
                                    child: FFButtonWidget(
                                      onPressed: () async {
                                        if (_model.userExpStatus == null ||
                                            _model.userExpStatus == '') {
                                          _model.userExpStatus = widget.status;
                                        }
                                        if (_model.userExpStatus == 'fresher') {
                                          context.goNamed(HomeWidget.routeName);
                                        } else {
                                          if (_model.userExpStatus ==
                                              'experience') {
                                            context.pushNamed(
                                                OnboardMain6WorkWidget
                                                    .routeName);
                                          }
                                        }
                                      },
                                      text: FFLocalizations.of(context).getText(
                                        'pkcqaurh' /* Next */,
                                      ),
                                      options: FFButtonOptions(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        height: 50.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            24.0, 0.0, 24.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                              color: Colors.white,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                        elevation: 0.0,
                                        borderSide: BorderSide(
                                          color: Color(0xFF375DFB),
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                    ),
                                  ),
                              ].divide(SizedBox(height: 16.0)),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ));
      },
    );
  }
}
