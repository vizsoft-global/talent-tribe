import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/talent_tribe/users/profile_edit/add_work_comp/add_work_comp_widget.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'onboard_main6_work_model.dart';
export 'onboard_main6_work_model.dart';

class OnboardMain6WorkWidget extends StatefulWidget {
  const OnboardMain6WorkWidget({super.key});

  static String routeName = 'Onboard-Main6_Work';
  static String routePath = '/onboard-user-experience';

  @override
  State<OnboardMain6WorkWidget> createState() => _OnboardMain6WorkWidgetState();
}

class _OnboardMain6WorkWidgetState extends State<OnboardMain6WorkWidget> {
  late OnboardMain6WorkModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OnboardMain6WorkModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.workList1 = getJsonField(
        FFAppState().UploadResumePDFJSON,
        r'''$.WorkExperience''',
        true,
      )!
          .toList()
          .cast<dynamic>();
      if (_model.workList1.length > 0) {
        _model.count = _model.workList1.length;
        while (_model.count! > 0) {
          if (FFAppState()
                  .UserCreation
                  .experinces
                  .where((e) =>
                      e.company ==
                      getJsonField(
                        _model.workList1.elementAtOrNull((_model.count!) - 1),
                        r'''$.Company''',
                      ).toString())
                  .toList()
                  .length <=
              0) {
            FFAppState().updateUserCreationStruct(
              (e) => e
                ..updateExperinces(
                  (e) => e.add(ExperinceStruct(
                    company: getJsonField(
                      _model.workList1.elementAtOrNull((_model.count!) - 1),
                      r'''$.Company''',
                    ).toString(),
                    designation: getJsonField(
                      _model.workList1.elementAtOrNull((_model.count!) - 1),
                      r'''$.JobTitle''',
                    ).toString(),
                    status: 'published',
                    createdAt: getCurrentTimestamp,
                    jobResponsibility: getJsonField(
                      _model.workList1.elementAtOrNull((_model.count!) - 1),
                      r'''$.Responsibilities''',
                    ).toString(),
                    startDate: functions.stringtoDatetimeFormat2(getJsonField(
                      _model.workList1.elementAtOrNull((_model.count!) - 1),
                      r'''$.StartDate''',
                    ).toString()),
                    endDate: functions.stringtoDatetimeFormat2(getJsonField(
                      _model.workList1.elementAtOrNull((_model.count!) - 1),
                      r'''$.EndDate''',
                    ).toString()),
                    jobDescription: getJsonField(
                      _model.workList1.elementAtOrNull((_model.count!) - 1),
                      r'''$.Responsibilities''',
                    ).toString(),
                    workingStatus: false,
                  )),
                ),
            );
          }
          _model.count = (_model.count!) - 1;
        }
        FFAppState().Refresh = FFAppState().Refresh + 1;
        FFAppState().update(() {});
      }
    });

    _model.totalExperinceTextController ??= TextEditingController(
        text: FFAppState().UserCreation.workingStatus.totalExperience.toString());
    _model.totalExperinceFocusNode ??= FocusNode();

    _model.testTextFieldTextController ??= TextEditingController(
        text: FFAppState().UserCreation.workingStatus.totalExperience.toString());
    _model.testTextFieldFocusNode ??= FocusNode();

    _model.ctcTextController ??= TextEditingController(
        text: FFAppState().UserCreation.workingStatus.ctc.toString());
    _model.ctcFocusNode ??= FocusNode();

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
          isEqualTo: 'onboardwork',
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
        List<TranslationRecord> onboardMain6WorkTranslationRecordList =
            snapshot.data!;

        return Title(
            title: 'Onboard-Main6_Work',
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
                                    OnboardMain5WorkInitialWidget.routeName,
                                    queryParameters: {
                                      'status': serializeParam(
                                        'experience',
                                        ParamType.String,
                                      ),
                                    }.withoutNulls,
                                  );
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
                                        if (onboardMain6WorkTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageTitle
                                                .en !=
                                            '') {
                                          return onboardMain6WorkTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .en;
                                        } else if (onboardMain6WorkTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageTitle
                                                .en !=
                                            '') {
                                          return onboardMain6WorkTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .en;
                                        } else {
                                          return onboardMain6WorkTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContent
                                              .pageTitle;
                                        }
                                      }(),
                                      arText: () {
                                        if (onboardMain6WorkTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageTitle
                                                .ar !=
                                            '') {
                                          return onboardMain6WorkTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .ar;
                                        } else if (onboardMain6WorkTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageTitle
                                                .ar !=
                                            '') {
                                          return onboardMain6WorkTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .ar;
                                        } else {
                                          return onboardMain6WorkTranslationRecordList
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
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 24.0),
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding:
                                      EdgeInsets.all(valueOrDefault<double>(
                                    MediaQuery.sizeOf(context).width <
                                            kBreakpointMedium
                                        ? 24.0
                                        : 48.0,
                                    0.0,
                                  )),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            valueOrDefault<String>(
                                              FFLocalizations.of(context)
                                                  .getVariableText(
                                                enText: () {
                                                  if (onboardMain6WorkTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageSubtitle
                                                          .en !=
                                                      '') {
                                                    return onboardMain6WorkTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageSubtitle
                                                        .en;
                                                  } else if (onboardMain6WorkTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageSubtitle
                                                          .en !=
                                                      '') {
                                                    return onboardMain6WorkTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageSubtitle
                                                        .en;
                                                  } else {
                                                    return onboardMain6WorkTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContent
                                                        .pageSubtitle;
                                                  }
                                                }(),
                                                arText: () {
                                                  if (onboardMain6WorkTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageSubtitle
                                                          .ar !=
                                                      '') {
                                                    return onboardMain6WorkTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageSubtitle
                                                        .ar;
                                                  } else if (onboardMain6WorkTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageSubtitle
                                                          .ar !=
                                                      '') {
                                                    return onboardMain6WorkTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageSubtitle
                                                        .ar;
                                                  } else {
                                                    return onboardMain6WorkTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContent
                                                        .pageSubtitle;
                                                  }
                                                }(),
                                              ),
                                              'Experience',
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  fontSize: 16.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                          Builder(
                                            builder: (context) =>
                                                FFButtonWidget(
                                              onPressed: () async {
                                                await showDialog(
                                                  context: context,
                                                  builder: (dialogContext) {
                                                    return Dialog(
                                                      elevation: 0,
                                                      insetPadding:
                                                          EdgeInsets.zero,
                                                      backgroundColor:
                                                          Colors.transparent,
                                                      alignment:
                                                          AlignmentDirectional(
                                                                  0.0, 0.0)
                                                              .resolve(
                                                                  Directionality.of(
                                                                      context)),
                                                      child: WebViewAware(
                                                        child: GestureDetector(
                                                          onTap: () {
                                                            FocusScope.of(
                                                                    dialogContext)
                                                                .unfocus();
                                                            FocusManager
                                                                .instance
                                                                .primaryFocus
                                                                ?.unfocus();
                                                          },
                                                          child:
                                                              AddWorkCompWidget(
                                                            navigation:
                                                                'onboard',
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                );
                                              },
                                              text: valueOrDefault<String>(
                                                FFLocalizations.of(context)
                                                    .getVariableText(
                                                  enText: () {
                                                    if (onboardMain6WorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageDescription
                                                            .en !=
                                                        '') {
                                                      return onboardMain6WorkTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageDescription
                                                          .en;
                                                    } else if (onboardMain6WorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageDescription
                                                            .en !=
                                                        '') {
                                                      return onboardMain6WorkTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageDescription
                                                          .en;
                                                    } else {
                                                      return onboardMain6WorkTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContent
                                                          .pageDescription;
                                                    }
                                                  }(),
                                                  arText: () {
                                                    if (onboardMain6WorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageDescription
                                                            .ar !=
                                                        '') {
                                                      return onboardMain6WorkTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageDescription
                                                          .ar;
                                                    } else if (onboardMain6WorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageDescription
                                                            .ar !=
                                                        '') {
                                                      return onboardMain6WorkTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageDescription
                                                          .ar;
                                                    } else {
                                                      return onboardMain6WorkTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContent
                                                          .pageDescription;
                                                    }
                                                  }(),
                                                ),
                                                'Add New',
                                              ),
                                              icon: Icon(
                                                Icons.add_rounded,
                                                size: 15.0,
                                              ),
                                              options: FFButtonOptions(
                                                height: 40.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        8.0, 0.0, 8.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondary,
                                                textStyle: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primary,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                                elevation: 0.0,
                                                borderSide: BorderSide(
                                                  color: Colors.transparent,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Builder(
                                        builder: (context) {
                                          final experinceList = FFAppState()
                                              .UserCreation
                                              .experinces
                                              .toList();

                                          return ListView.separated(
                                            padding: EdgeInsets.zero,
                                            primary: false,
                                            shrinkWrap: true,
                                            scrollDirection: Axis.vertical,
                                            itemCount: experinceList.length,
                                            separatorBuilder: (_, __) =>
                                                SizedBox(height: 16.0),
                                            itemBuilder:
                                                (context, experinceListIndex) {
                                              final experinceListItem =
                                                  experinceList[
                                                      experinceListIndex];
                                              return Container(
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.all(12.0),
                                                  child: Container(
                                                    width: double.infinity,
                                                    color: Colors.white,
                                                    child: ExpandableNotifier(
                                                      initialExpanded: true,
                                                      child: ExpandablePanel(
                                                        header: Text(
                                                          '${FFLocalizations.of(context).getVariableText(
                                                            enText:
                                                                'Experience ',
                                                            arText: 'خبرة ',
                                                          )}${(experinceListIndex + 1).toString()}',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .titleMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                                fontSize: 16.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                        collapsed: Container(),
                                                        expanded: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      8.0,
                                                                      0.0,
                                                                      8.0),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Expanded(
                                                                    child: Text(
                                                                      valueOrDefault<
                                                                          String>(
                                                                        FFLocalizations.of(context)
                                                                            .getVariableText(
                                                                          enText:
                                                                              () {
                                                                            if (onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.pageTitle.en !=
                                                                                '') {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.pageTitle.en;
                                                                            } else if (onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.pageTitle.en !=
                                                                                '') {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.pageTitle.en;
                                                                            } else {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContent.pageTitle;
                                                                            }
                                                                          }(),
                                                                          arText:
                                                                              () {
                                                                            if (onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.pageTitle.ar !=
                                                                                '') {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.pageTitle.ar;
                                                                            } else if (onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.pageTitle.ar !=
                                                                                '') {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.pageTitle.ar;
                                                                            } else {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContent.pageTitle;
                                                                            }
                                                                          }(),
                                                                        ),
                                                                        'Designation',
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  Expanded(
                                                                    child: Text(
                                                                      experinceListItem
                                                                          .designation,
                                                                      textAlign:
                                                                          TextAlign
                                                                              .end,
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    width:
                                                                        8.0)),
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Expanded(
                                                                    child: Text(
                                                                      valueOrDefault<
                                                                          String>(
                                                                        FFLocalizations.of(context)
                                                                            .getVariableText(
                                                                          enText:
                                                                              () {
                                                                            if (onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.pageSubtitle.en !=
                                                                                '') {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.pageSubtitle.en;
                                                                            } else if (onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.pageSubtitle.en !=
                                                                                '') {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.pageSubtitle.en;
                                                                            } else {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContent.pageSubtitle;
                                                                            }
                                                                          }(),
                                                                          arText:
                                                                              () {
                                                                            if (onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.pageSubtitle.ar !=
                                                                                '') {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.pageSubtitle.ar;
                                                                            } else if (onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.pageSubtitle.ar !=
                                                                                '') {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.pageSubtitle.ar;
                                                                            } else {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContent.pageSubtitle;
                                                                            }
                                                                          }(),
                                                                        ),
                                                                        'Company',
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  Expanded(
                                                                    child: Text(
                                                                      experinceListItem
                                                                          .company,
                                                                      textAlign:
                                                                          TextAlign
                                                                              .end,
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    width:
                                                                        8.0)),
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Expanded(
                                                                    child: Text(
                                                                      valueOrDefault<
                                                                          String>(
                                                                        FFLocalizations.of(context)
                                                                            .getVariableText(
                                                                          enText:
                                                                              () {
                                                                            if (onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.pageDescription.en !=
                                                                                '') {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.pageDescription.en;
                                                                            } else if (onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.pageDescription.en !=
                                                                                '') {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.pageDescription.en;
                                                                            } else {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContent.pageDescription;
                                                                            }
                                                                          }(),
                                                                          arText:
                                                                              () {
                                                                            if (onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.pageDescription.ar !=
                                                                                '') {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.pageDescription.ar;
                                                                            } else if (onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.pageDescription.ar !=
                                                                                '') {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.pageDescription.ar;
                                                                            } else {
                                                                              return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContent.pageDescription;
                                                                            }
                                                                          }(),
                                                                        ),
                                                                        'Joined on',
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  if (dateTimeFormat(
                                                                        "y",
                                                                        experinceListItem
                                                                            .startDate,
                                                                        locale:
                                                                            FFLocalizations.of(context).languageCode,
                                                                      ) !=
                                                                      '1800')
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        dateTimeFormat(
                                                                          "M/y",
                                                                          experinceListItem
                                                                              .startDate!,
                                                                          locale:
                                                                              FFLocalizations.of(context).languageCode,
                                                                        ),
                                                                        textAlign:
                                                                            TextAlign.end,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                ].divide(SizedBox(
                                                                    width:
                                                                        8.0)),
                                                              ),
                                                              if (experinceListItem
                                                                      .workingStatus ==
                                                                  false)
                                                                Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        valueOrDefault<
                                                                            String>(
                                                                          FFLocalizations.of(context)
                                                                              .getVariableText(
                                                                            enText:
                                                                                () {
                                                                              if (onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en != '') {
                                                                                return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en;
                                                                              } else if (onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en != '') {
                                                                                return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en;
                                                                              } else {
                                                                                return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                              }
                                                                            }(),
                                                                            arText:
                                                                                () {
                                                                              if (onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar != '') {
                                                                                return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar;
                                                                              } else if (onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar != '') {
                                                                                return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar;
                                                                              } else {
                                                                                return onboardMain6WorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                              }
                                                                            }(),
                                                                          ),
                                                                          'Left on',
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                    if (dateTimeFormat(
                                                                          "y",
                                                                          experinceListItem
                                                                              .endDate,
                                                                          locale:
                                                                              FFLocalizations.of(context).languageCode,
                                                                        ) !=
                                                                        '1800')
                                                                      Expanded(
                                                                        child:
                                                                            Text(
                                                                          dateTimeFormat(
                                                                            "M/y",
                                                                            experinceListItem.endDate!,
                                                                            locale:
                                                                                FFLocalizations.of(context).languageCode,
                                                                          ),
                                                                          textAlign:
                                                                              TextAlign.end,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                  ].divide(SizedBox(
                                                                      width:
                                                                          8.0)),
                                                                ),
                                                              if ((experinceListItem
                                                                          .workingStatus ==
                                                                      true) &&
                                                                  responsiveVisibility(
                                                                    context:
                                                                        context,
                                                                    phone:
                                                                        false,
                                                                    tablet:
                                                                        false,
                                                                    tabletLandscape:
                                                                        false,
                                                                    desktop:
                                                                        false,
                                                                  ))
                                                                Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          '2d1wvv6x' /* Notice Period Days */,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        experinceListItem
                                                                            .noticePeriod
                                                                            .toString(),
                                                                        textAlign:
                                                                            TextAlign.end,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      width:
                                                                          8.0)),
                                                                ),
                                                            ].divide(SizedBox(
                                                                height: 8.0)),
                                                          ),
                                                        ),
                                                        theme:
                                                            ExpandableThemeData(
                                                          tapHeaderToExpand:
                                                              true,
                                                          tapBodyToExpand:
                                                              false,
                                                          tapBodyToCollapse:
                                                              false,
                                                          headerAlignment:
                                                              ExpandablePanelHeaderAlignment
                                                                  .center,
                                                          hasIcon: true,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          );
                                        },
                                      ),
                                      Divider(
                                        thickness: 1.0,
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            valueOrDefault<String>(
                                              FFLocalizations.of(context)
                                                  .getVariableText(
                                                enText: () {
                                                  if (onboardMain6WorkTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageTitle
                                                          .en !=
                                                      '') {
                                                    return onboardMain6WorkTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageTitle
                                                        .en;
                                                  } else if (onboardMain6WorkTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageTitle
                                                          .en !=
                                                      '') {
                                                    return onboardMain6WorkTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageTitle
                                                        .en;
                                                  } else {
                                                    return onboardMain6WorkTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContent
                                                        .pageTitle;
                                                  }
                                                }(),
                                                arText: () {
                                                  if (onboardMain6WorkTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageTitle
                                                          .ar !=
                                                      '') {
                                                    return onboardMain6WorkTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageTitle
                                                        .ar;
                                                  } else if (onboardMain6WorkTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageTitle
                                                          .ar !=
                                                      '') {
                                                    return onboardMain6WorkTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageTitle
                                                        .ar;
                                                  } else {
                                                    return onboardMain6WorkTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Footer')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContent
                                                        .pageTitle;
                                                  }
                                                }(),
                                              ),
                                              'Additional Information *',
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  fontSize: 16.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ],
                                      ),
                                      Form(
                                        key: _model.formKey,
                                        autovalidateMode:
                                            AutovalidateMode.disabled,
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 8.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  RichText(
                                                    textScaler:
                                                        MediaQuery.of(context)
                                                            .textScaler,
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: valueOrDefault<
                                                              String>(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getVariableText(
                                                              enText: () {
                                                                if (onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .pageSubtitle
                                                                        .en !=
                                                                    '') {
                                                                  return onboardMain6WorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .pageSubtitle
                                                                      .en;
                                                                } else if (onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .pageSubtitle
                                                                        .en !=
                                                                    '') {
                                                                  return onboardMain6WorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .pageSubtitle
                                                                      .en;
                                                                } else {
                                                                  return onboardMain6WorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContent
                                                                      .pageSubtitle;
                                                                }
                                                              }(),
                                                              arText: () {
                                                                if (onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .pageSubtitle
                                                                        .ar !=
                                                                    '') {
                                                                  return onboardMain6WorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .pageSubtitle
                                                                      .ar;
                                                                } else if (onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .pageSubtitle
                                                                        .ar !=
                                                                    '') {
                                                                  return onboardMain6WorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .pageSubtitle
                                                                      .ar;
                                                                } else {
                                                                  return onboardMain6WorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContent
                                                                      .pageSubtitle;
                                                                }
                                                              }(),
                                                            ),
                                                            'Career Domains',
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                fontSize: 12.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                        TextSpan(
                                                          text: FFLocalizations
                                                                  .of(context)
                                                              .getText(
                                                            '4pqalme4' /*  * */,
                                                          ),
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            fontSize: 12.0,
                                                          ),
                                                        )
                                                      ],
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            fontSize: 12.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ),
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                      border: Border.all(
                                                        color: (_model.careerDomainsListValue ==
                                                                        null ||
                                                                    _model.careerDomainsListValue ==
                                                                        '') &&
                                                                (FFAppState()
                                                                            .UserCreation
                                                                            .workingStatus
                                                                            .careerDomains ==
                                                                        '')
                                                            ? FlutterFlowTheme
                                                                    .of(context)
                                                                .error
                                                            : FlutterFlowTheme
                                                                    .of(context)
                                                                .success,
                                                        width: 2.0,
                                                      ),
                                                    ),
                                                    child: FlutterFlowDropDown<
                                                        String>(
                                                      controller: _model
                                                              .careerDomainsListValueController ??=
                                                          FormFieldController<
                                                              String>(
                                                        _model
                                                            .careerDomainsListValue ??= FFAppState()
                                                                        .UserCreation
                                                                        .workingStatus
                                                                        .careerDomains !=
                                                                    ''
                                                            ? FFAppState()
                                                                .UserCreation
                                                                .workingStatus
                                                                .careerDomains
                                                            : '',
                                                      ),
                                                      options: FFAppConstants
                                                          .careerDomainsList,
                                                      onChanged: (val) =>
                                                          safeSetState(() =>
                                                              _model.careerDomainsListValue =
                                                                  val),
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          1.0,
                                                      height: 50.0,
                                                      maxHeight: 250.0,
                                                      searchHintTextStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                      searchTextStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                      textStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                      hintText:
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                        'c4ucfuqy' /* Select Career Domains... */,
                                                      ),
                                                      searchHintText:
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                        '560gcpjq' /* Search... */,
                                                      ),
                                                      icon: Icon(
                                                        Icons
                                                            .keyboard_arrow_down_rounded,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        size: 24.0,
                                                      ),
                                                      fillColor: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      elevation: 0.0,
                                                      borderColor:
                                                          Colors.transparent,
                                                      borderWidth: 0.0,
                                                      borderRadius: 8.0,
                                                      margin:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  12.0,
                                                                  0.0,
                                                                  12.0,
                                                                  0.0),
                                                      hidesUnderline: true,
                                                      isOverButton: false,
                                                      isSearchable: true,
                                                      isMultiSelect: false,
                                                    ),
                                                  ),
                                                ].divide(SizedBox(height: 8.0)),
                                              ),
                                            ),
                                            Expanded(
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 8.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    RichText(
                                                      textScaler:
                                                          MediaQuery.of(context)
                                                              .textScaler,
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text:
                                                                valueOrDefault<
                                                                    String>(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getVariableText(
                                                                enText: () {
                                                                  if (onboardMain6WorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageDescription
                                                                          .en !=
                                                                      '') {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .pageDescription
                                                                        .en;
                                                                  } else if (onboardMain6WorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageDescription
                                                                          .en !=
                                                                      '') {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .pageDescription
                                                                        .en;
                                                                  } else {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContent
                                                                        .pageDescription;
                                                                  }
                                                                }(),
                                                                arText: () {
                                                                  if (onboardMain6WorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageDescription
                                                                          .ar !=
                                                                      '') {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .pageDescription
                                                                        .ar;
                                                                  } else if (onboardMain6WorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageDescription
                                                                          .ar !=
                                                                      '') {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .pageDescription
                                                                        .ar;
                                                                  } else {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContent
                                                                        .pageDescription;
                                                                  }
                                                                }(),
                                                              ),
                                                              'Total Experience in years',
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  fontSize:
                                                                      12.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                          TextSpan(
                                                            text: FFLocalizations
                                                                    .of(context)
                                                                .getText(
                                                              'jvoc24gf' /*  * */,
                                                            ),
                                                            style: TextStyle(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .error,
                                                              fontSize: 12.0,
                                                            ),
                                                          )
                                                        ],
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              font: GoogleFonts
                                                                  .inter(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              fontSize: 12.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                      ),
                                                    ),
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        border: Border.all(
                                                          color: _model.totalExperinceTextController
                                                                          .text ==
                                                                      ''
                                                              ? FlutterFlowTheme
                                                                      .of(
                                                                          context)
                                                                  .error
                                                              : FlutterFlowTheme
                                                                      .of(context)
                                                                  .success,
                                                          width: 2.0,
                                                        ),
                                                      ),
                                                      child: Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        child: TextFormField(
                                                          controller: _model
                                                              .totalExperinceTextController,
                                                          focusNode: _model
                                                              .totalExperinceFocusNode,
                                                          autofocus: false,
                                                          textInputAction:
                                                              TextInputAction
                                                                  .next,
                                                          obscureText: false,
                                                          decoration:
                                                              InputDecoration(
                                                            isDense: false,
                                                            labelStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontStyle,
                                                                    ),
                                                            hintStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontStyle,
                                                                    ),
                                                            enabledBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: Colors
                                                                    .transparent,
                                                                width: 0.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            focusedBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: Color(
                                                                    0x00000000),
                                                                width: 0.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            errorBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                width: 0.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            focusedErrorBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                width: 0.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            filled: true,
                                                            fillColor: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                          maxLength: 2,
                                                          maxLengthEnforcement:
                                                              MaxLengthEnforcement
                                                                  .enforced,
                                                          buildCounter: (context,
                                                                  {required currentLength,
                                                                  required isFocused,
                                                                  maxLength}) =>
                                                              null,
                                                          keyboardType:
                                                              const TextInputType
                                                                  .numberWithOptions(
                                                                  decimal:
                                                                      true),
                                                          cursorColor:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .primaryText,
                                                          validator: _model
                                                              .totalExperinceTextControllerValidator
                                                              .asValidator(
                                                                  context),
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter
                                                                .allow(RegExp(
                                                                    '^[1-9]\\d{0,2}\$'))
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    if (responsiveVisibility(
                                                      context: context,
                                                      phone: false,
                                                      tablet: false,
                                                      tabletLandscape: false,
                                                      desktop: false,
                                                    ))
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors
                                                              .transparent,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                          border: Border.all(
                                                            color: _model.testTextFieldTextController
                                                                            .text ==
                                                                        ''
                                                                ? FlutterFlowTheme.of(
                                                                        context)
                                                                    .error
                                                                : FlutterFlowTheme.of(
                                                                        context)
                                                                    .success,
                                                            width: 2.0,
                                                          ),
                                                        ),
                                                        child: TextFormField(
                                                          controller: _model
                                                              .testTextFieldTextController,
                                                          focusNode: _model
                                                              .testTextFieldFocusNode,
                                                          autofocus: false,
                                                          obscureText: false,
                                                          decoration:
                                                              InputDecoration(
                                                            isDense: false,
                                                            labelStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontStyle,
                                                                    ),
                                                            hintText:
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                              'bjd57pc1' /* TextField */,
                                                            ),
                                                            hintStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontStyle,
                                                                    ),
                                                            enabledBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: Colors
                                                                    .transparent,
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            focusedBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: Color(
                                                                    0x00000000),
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            errorBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            focusedErrorBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            filled: true,
                                                            fillColor: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                          cursorColor:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .primaryText,
                                                          validator: _model
                                                              .testTextFieldTextControllerValidator
                                                              .asValidator(
                                                                  context),
                                                        ),
                                                      ),
                                                  ].divide(
                                                      SizedBox(height: 8.0)),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 8.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    RichText(
                                                      textScaler:
                                                          MediaQuery.of(context)
                                                              .textScaler,
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text:
                                                                valueOrDefault<
                                                                    String>(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getVariableText(
                                                                enText: () {
                                                                  if (onboardMain6WorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionTypeTitle
                                                                          .en !=
                                                                      '') {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionTypeTitle
                                                                        .en;
                                                                  } else if (onboardMain6WorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionTypeTitle
                                                                          .en !=
                                                                      '') {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionTypeTitle
                                                                        .en;
                                                                  } else {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContent
                                                                        .sectionTypeTitle;
                                                                  }
                                                                }(),
                                                                arText: () {
                                                                  if (onboardMain6WorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionTypeTitle
                                                                          .ar !=
                                                                      '') {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionTypeTitle
                                                                        .ar;
                                                                  } else if (onboardMain6WorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionTypeTitle
                                                                          .ar !=
                                                                      '') {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionTypeTitle
                                                                        .ar;
                                                                  } else {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContent
                                                                        .sectionTypeTitle;
                                                                  }
                                                                }(),
                                                              ),
                                                              'Current CTC',
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  fontSize:
                                                                      12.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                          TextSpan(
                                                            text: FFLocalizations
                                                                    .of(context)
                                                                .getText(
                                                              '7i9b6lq9' /*  * */,
                                                            ),
                                                            style: TextStyle(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .error,
                                                              fontSize: 12.0,
                                                            ),
                                                          )
                                                        ],
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              font: GoogleFonts
                                                                  .inter(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              fontSize: 12.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                      ),
                                                    ),
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        border: Border.all(
                                                          color: _model.ctcTextController
                                                                          .text ==
                                                                      ''
                                                              ? FlutterFlowTheme
                                                                      .of(
                                                                          context)
                                                                  .error
                                                              : FlutterFlowTheme
                                                                      .of(context)
                                                                  .success,
                                                          width: 2.0,
                                                        ),
                                                      ),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Container(
                                                            width: 200.0,
                                                            decoration:
                                                                BoxDecoration(),
                                                            child: Container(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              child:
                                                                  TextFormField(
                                                                controller: _model
                                                                    .ctcTextController,
                                                                focusNode: _model
                                                                    .ctcFocusNode,
                                                                autofocus:
                                                                    false,
                                                                textInputAction:
                                                                    TextInputAction
                                                                        .next,
                                                                obscureText:
                                                                    false,
                                                                decoration:
                                                                    InputDecoration(
                                                                  isDense:
                                                                      false,
                                                                  labelStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  hintStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  enabledBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: Colors
                                                                          .transparent,
                                                                      width:
                                                                          0.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: Color(
                                                                          0x00000000),
                                                                      width:
                                                                          0.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  errorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          0.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedErrorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          0.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  filled: true,
                                                                  fillColor: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                maxLength: 5,
                                                                maxLengthEnforcement:
                                                                    MaxLengthEnforcement
                                                                        .enforced,
                                                                buildCounter: (context,
                                                                        {required currentLength,
                                                                        required isFocused,
                                                                        maxLength}) =>
                                                                    null,
                                                                keyboardType:
                                                                    const TextInputType
                                                                        .numberWithOptions(
                                                                        decimal:
                                                                            true),
                                                                cursorColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                validator: _model
                                                                    .ctcTextControllerValidator
                                                                    .asValidator(
                                                                        context),
                                                                inputFormatters: [
                                                                  FilteringTextInputFormatter
                                                                      .allow(RegExp(
                                                                          '^[1-9]\\d{0,5}\$'))
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                          FlutterFlowDropDown<
                                                              String>(
                                                            controller: _model
                                                                    .currencyValueController ??=
                                                                FormFieldController<
                                                                    String>(
                                                              _model
                                                                  .currencyValue ??= FFAppState()
                                                                      .UserCreation
                                                                      .workingStatus
                                                                      .currency,
                                                            ),
                                                            options: [
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'cyd5kcnr' /* KWD */,
                                                              )
                                                            ],
                                                            onChanged: (val) =>
                                                                safeSetState(() =>
                                                                    _model.currencyValue =
                                                                        val),
                                                            width: 100.0,
                                                            height: 40.0,
                                                            textStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                            hintText:
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                              'c1lfyhd3' /* KWD */,
                                                            ),
                                                            icon: Icon(
                                                              Icons
                                                                  .keyboard_arrow_down_rounded,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryText,
                                                              size: 24.0,
                                                            ),
                                                            fillColor: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            elevation: 2.0,
                                                            borderColor: Colors
                                                                .transparent,
                                                            borderWidth: 0.0,
                                                            borderRadius: 8.0,
                                                            margin:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        12.0,
                                                                        0.0,
                                                                        12.0,
                                                                        0.0),
                                                            hidesUnderline:
                                                                true,
                                                            isOverButton: false,
                                                            isSearchable: false,
                                                            isMultiSelect:
                                                                false,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 8.0)),
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 8.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            -1.0, 0.0),
                                                    child: RichText(
                                                      textScaler:
                                                          MediaQuery.of(context)
                                                              .textScaler,
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text:
                                                                valueOrDefault<
                                                                    String>(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getVariableText(
                                                                enText: () {
                                                                  if (onboardMain6WorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionSubType
                                                                          .en !=
                                                                      '') {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionSubType
                                                                        .en;
                                                                  } else if (onboardMain6WorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionSubType
                                                                          .en !=
                                                                      '') {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionSubType
                                                                        .en;
                                                                  } else {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContent
                                                                        .sectionSubType;
                                                                  }
                                                                }(),
                                                                arText: () {
                                                                  if (onboardMain6WorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionSubType
                                                                          .ar !=
                                                                      '') {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionSubType
                                                                        .ar;
                                                                  } else if (onboardMain6WorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionSubType
                                                                          .ar !=
                                                                      '') {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionSubType
                                                                        .ar;
                                                                  } else {
                                                                    return onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContent
                                                                        .sectionSubType;
                                                                  }
                                                                }(),
                                                              ),
                                                              'Type of Employment',
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodySmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                  lineHeight:
                                                                      1.5,
                                                                ),
                                                          ),
                                                          TextSpan(
                                                            text: FFLocalizations
                                                                    .of(context)
                                                                .getText(
                                                              'po4k6zem' /*  * */,
                                                            ),
                                                            style: TextStyle(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .error,
                                                              fontSize: 12.0,
                                                            ),
                                                          )
                                                        ],
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodySmall
                                                            .override(
                                                              font: GoogleFonts
                                                                  .inter(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                              ),
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                              lineHeight: 1.5,
                                                            ),
                                                      ),
                                                      textAlign:
                                                          TextAlign.start,
                                                    ),
                                                  ),
                                                  Container(
                                                    width: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        1.0,
                                                    height: 50.0,
                                                    decoration: BoxDecoration(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                      border: Border.all(
                                                        color: _model.employementTypeValue ==
                                                                    null ||
                                                                _model.employementTypeValue ==
                                                                    ''
                                                            ? FlutterFlowTheme
                                                                    .of(context)
                                                                .error
                                                            : FlutterFlowTheme
                                                                    .of(context)
                                                                .success,
                                                        width: 2.0,
                                                      ),
                                                    ),
                                                    child: Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              -1.0, 0.0),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    12.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0),
                                                        child:
                                                            FlutterFlowRadioButton(
                                                          options: [
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                              '8rgqgmlj' /* Full Time */,
                                                            ),
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                              '55w7zmb4' /* Part Time */,
                                                            )
                                                          ].toList(),
                                                          onChanged: (val) =>
                                                              safeSetState(
                                                                  () {}),
                                                          controller: _model.employementTypeValueController ??= FormFieldController<
                                                              String>(FFAppState()
                                                                          .UserCreation
                                                                          .workingStatus
                                                                          .employmentType !=
                                                                      ''
                                                              ? FFAppState()
                                                                  .UserCreation
                                                                  .workingStatus
                                                                  .employmentType
                                                              : ''),
                                                          optionHeight: 32.0,
                                                          textStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                          selectedTextStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                          buttonPosition:
                                                              RadioButtonPosition
                                                                  .left,
                                                          direction:
                                                              Axis.horizontal,
                                                          radioButtonColor:
                                                              Color(0xFFFF4C9F),
                                                          inactiveRadioButtonColor:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .secondaryText,
                                                          toggleable: false,
                                                          horizontalAlignment:
                                                              WrapAlignment
                                                                  .start,
                                                          verticalAlignment:
                                                              WrapCrossAlignment
                                                                  .start,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(height: 8.0)),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 8.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  RichText(
                                                    textScaler:
                                                        MediaQuery.of(context)
                                                            .textScaler,
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: valueOrDefault<
                                                              String>(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getVariableText(
                                                              enText: () {
                                                                if (onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionType
                                                                        .en !=
                                                                    '') {
                                                                  return onboardMain6WorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .sectionType
                                                                      .en;
                                                                } else if (onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionType
                                                                        .en !=
                                                                    '') {
                                                                  return onboardMain6WorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .sectionType
                                                                      .en;
                                                                } else {
                                                                  return onboardMain6WorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContent
                                                                      .sectionType;
                                                                }
                                                              }(),
                                                              arText: () {
                                                                if (onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionType
                                                                        .ar !=
                                                                    '') {
                                                                  return onboardMain6WorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .sectionType
                                                                      .ar;
                                                                } else if (onboardMain6WorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionType
                                                                        .ar !=
                                                                    '') {
                                                                  return onboardMain6WorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .sectionType
                                                                      .ar;
                                                                } else {
                                                                  return onboardMain6WorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContent
                                                                      .sectionType;
                                                                }
                                                              }(),
                                                            ),
                                                            'Notice Period',
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                fontSize: 12.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                        TextSpan(
                                                          text: FFLocalizations
                                                                  .of(context)
                                                              .getText(
                                                            'u3zvv2f6' /*  * */,
                                                          ),
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            fontSize: 12.0,
                                                          ),
                                                        )
                                                      ],
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            fontSize: 12.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ),
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                      border: Border.all(
                                                        color: _model.noticeValue ==
                                                                    null ||
                                                                _model.noticeValue ==
                                                                    ''
                                                            ? FlutterFlowTheme
                                                                    .of(context)
                                                                .error
                                                            : FlutterFlowTheme
                                                                    .of(context)
                                                                .success,
                                                        width: 2.0,
                                                      ),
                                                    ),
                                                    child: FlutterFlowDropDown<
                                                        String>(
                                                      controller: _model
                                                              .noticeValueController ??=
                                                          FormFieldController<
                                                              String>(
                                                        _model
                                                            .noticeValue ??= () {
                                                                if (FFAppState()
                                                                        .UserCreation
                                                                        .workingStatus
                                                                        .noticePeriod ==
                                                                    0) {
                                                                  return 'Immediate';
                                                                } else if (FFAppState()
                                                                        .UserCreation
                                                                        .workingStatus
                                                                        .noticePeriod ==
                                                                    15) {
                                                                  return '15 Days';
                                                                } else if (FFAppState()
                                                                        .UserCreation
                                                                        .workingStatus
                                                                        .noticePeriod ==
                                                                    30) {
                                                                  return '30 Days';
                                                                } else if (FFAppState()
                                                                        .UserCreation
                                                                        .workingStatus
                                                                        .noticePeriod ==
                                                                    60) {
                                                                  return '60 Days';
                                                                } else {
                                                                  return '90 Days';
                                                                }
                                                              }(),
                                                      ),
                                                      options: [
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'i9nuqr3f' /* Immediate */,
                                                        ),
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'ohewocl4' /* 15 Days */,
                                                        ),
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'kts213t8' /* 30 Days */,
                                                        ),
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'iag1lj92' /* 60 Days */,
                                                        ),
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'r82f7gkn' /* 90 Days */,
                                                        )
                                                      ],
                                                      onChanged: (val) =>
                                                          safeSetState(() =>
                                                              _model.noticeValue =
                                                                  val),
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          1.0,
                                                      height: 50.0,
                                                      textStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                      hintText:
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                        'pyzo4myk' /* Select... */,
                                                      ),
                                                      icon: Icon(
                                                        Icons
                                                            .keyboard_arrow_down_rounded,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        size: 24.0,
                                                      ),
                                                      fillColor: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      elevation: 0.0,
                                                      borderColor:
                                                          Colors.transparent,
                                                      borderWidth: 0.0,
                                                      borderRadius: 8.0,
                                                      margin:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  12.0,
                                                                  0.0,
                                                                  12.0,
                                                                  0.0),
                                                      hidesUnderline: true,
                                                      isOverButton: false,
                                                      isSearchable: false,
                                                      isMultiSelect: false,
                                                    ),
                                                  ),
                                                ].divide(SizedBox(height: 8.0)),
                                              ),
                                            ),
                                          ].divide(SizedBox(height: 12.0)),
                                        ),
                                      ),
                                      Divider(
                                        thickness: 1.0,
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                      ),
                                      if ((_model.careerDomainsListValue != null && _model.careerDomainsListValue != '') &&
                                          (_model.totalExperinceTextController
                                                      .text !=
                                                  '') &&
                                          (_model.ctcTextController.text !=
                                                  '') &&
                                          (_model.employementTypeValue !=
                                                  null &&
                                              _model.employementTypeValue !=
                                                  '') &&
                                          (_model.noticeValue != null &&
                                              _model.noticeValue != ''))
                                        Align(
                                          alignment:
                                              AlignmentDirectional(0.0, 1.0),
                                          child: Container(
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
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
                                                end: AlignmentDirectional(
                                                    -1.0, 0),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Visibility(
                                              visible: (_model
                                                              .careerDomainsListValue !=
                                                          null &&
                                                      _model.careerDomainsListValue !=
                                                          '') &&
                                                  (_model.totalExperinceTextController
                                                              .text !=
                                                          '') &&
                                                  (_model.ctcTextController
                                                              .text !=
                                                          '') &&
                                                  (_model.employementTypeValue !=
                                                          null &&
                                                      _model.employementTypeValue !=
                                                          '') &&
                                                  (_model.noticeValue != null &&
                                                      _model.noticeValue != ''),
                                              child: FFButtonWidget(
                                                onPressed: () async {
                                                  if (_model.formKey
                                                              .currentState ==
                                                          null ||
                                                      !_model
                                                          .formKey.currentState!
                                                          .validate()) {
                                                    return;
                                                  }
                                                  if (_model
                                                          .careerDomainsListValue ==
                                                      null) {
                                                    await showDialog(
                                                      context: context,
                                                      builder:
                                                          (alertDialogContext) {
                                                        return WebViewAware(
                                                          child: AlertDialog(
                                                            content: Text(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                              enText:
                                                                  'Choose Career Domain',
                                                              arText:
                                                                  'اختر المجال الوظيفي',
                                                            )),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext),
                                                                child: Text(FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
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
                                                  if (_model
                                                          .employementTypeValue ==
                                                      null) {
                                                    await showDialog(
                                                      context: context,
                                                      builder:
                                                          (alertDialogContext) {
                                                        return WebViewAware(
                                                          child: AlertDialog(
                                                            content: Text(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                              enText:
                                                                  'Select Employment type',
                                                              arText:
                                                                  'اختر نوع التوظيف',
                                                            )),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext),
                                                                child: Text(FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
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
                                                  if (_model.noticeValue ==
                                                      null) {
                                                    await showDialog(
                                                      context: context,
                                                      builder:
                                                          (alertDialogContext) {
                                                        return WebViewAware(
                                                          child: AlertDialog(
                                                            content: Text(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                              enText:
                                                                  'Please select Notice period days',
                                                              arText:
                                                                  'يرجى تحديد أيام فترة الإخطار',
                                                            )),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext),
                                                                child: Text(FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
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
                                                  if ((double.parse(_model
                                                          .totalExperinceTextController
                                                          .text)) >=
                                                      60.0) {
                                                    await showDialog(
                                                      context: context,
                                                      builder:
                                                          (alertDialogContext) {
                                                        return WebViewAware(
                                                          child: AlertDialog(
                                                            content: Text(
                                                                'Total experience need ideally range from 0 to 60.'),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext),
                                                                child:
                                                                    Text('Ok'),
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      },
                                                    );
                                                    return;
                                                  }
                                                  if (!(((double.parse(_model
                                                              .ctcTextController
                                                              .text)) >=
                                                          100.0) &&
                                                      ((double.parse(_model
                                                              .ctcTextController
                                                              .text)) <=
                                                          3000.0))) {
                                                    await showDialog(
                                                      context: context,
                                                      builder:
                                                          (alertDialogContext) {
                                                        return WebViewAware(
                                                          child: AlertDialog(
                                                            content: Text(
                                                                'CTC need ideally range from 100 to 3000.'),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext),
                                                                child:
                                                                    Text('Ok'),
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      },
                                                    );
                                                    return;
                                                  }
                                                  FFAppState().Locationlist =
                                                      FFAppState()
                                                          .UserCreation
                                                          .userLocation
                                                          .locationList;
                                                  if (loggedIn == true) {
                                                    await currentUserReference!
                                                        .update(
                                                            createUsersRecordData(
                                                      profileCompletedStatus:
                                                          true,
                                                    ));

                                                    await currentUserReference!
                                                        .update({
                                                      ...createUsersRecordData(
                                                        workingStatus:
                                                            createWorkingStatusStruct(
                                                          totalExperience: double
                                                              .tryParse(_model
                                                                  .totalExperinceTextController
                                                                  .text),
                                                          ctc: double.tryParse(
                                                              _model
                                                                  .ctcTextController
                                                                  .text),
                                                          noticePeriod: () {
                                                            if (_model
                                                                    .noticeValue ==
                                                                'Immediate') {
                                                              return 0;
                                                            } else if (_model
                                                                    .noticeValue ==
                                                                '15 Days') {
                                                              return 15;
                                                            } else if (_model
                                                                    .noticeValue ==
                                                                '30 Days') {
                                                              return 30;
                                                            } else if (_model
                                                                    .noticeValue ==
                                                                '60 Days') {
                                                              return 60;
                                                            } else {
                                                              return 90;
                                                            }
                                                          }(),
                                                          status: 'active',
                                                          createdAt:
                                                              getCurrentTimestamp,
                                                          noticeStatus:
                                                              _model.noticeValue ==
                                                                      'Immediate'
                                                                  ? false
                                                                  : true,
                                                          employmentType: _model
                                                              .employementTypeValue,
                                                          careerDomains: _model
                                                              .careerDomainsListValue,
                                                          currency: _model
                                                              .currencyValue,
                                                          clearUnsetFields:
                                                              false,
                                                        ),
                                                      ),
                                                      ...mapToFirestore(
                                                        {
                                                          'Experince':
                                                              getExperinceListFirestoreData(
                                                            FFAppState()
                                                                .UserCreation
                                                                .experinces,
                                                          ),
                                                        },
                                                      ),
                                                    });
                                                  }

                                                  context.goNamed(
                                                      HomeWidget.routeName);
                                                },
                                                text: valueOrDefault<String>(
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (onboardMain6WorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionTypeTitle
                                                              .en !=
                                                          '') {
                                                        return onboardMain6WorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .en;
                                                      } else if (onboardMain6WorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionTypeTitle
                                                              .en !=
                                                          '') {
                                                        return onboardMain6WorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .en;
                                                      } else {
                                                        return onboardMain6WorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContent
                                                            .sectionTypeTitle;
                                                      }
                                                    }(),
                                                    arText: () {
                                                      if (onboardMain6WorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionTypeTitle
                                                              .ar !=
                                                          '') {
                                                        return onboardMain6WorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .ar;
                                                      } else if (onboardMain6WorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionTypeTitle
                                                              .ar !=
                                                          '') {
                                                        return onboardMain6WorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .ar;
                                                      } else {
                                                        return onboardMain6WorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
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
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 50.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: Color(0x00202178),
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                        fontSize: 16.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  elevation: 0.0,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                ),
                              ],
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
