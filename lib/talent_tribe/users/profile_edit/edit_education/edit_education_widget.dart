import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'edit_education_model.dart';
export 'edit_education_model.dart';

class EditEducationWidget extends StatefulWidget {
  const EditEducationWidget({super.key});

  static String routeName = 'Edit-Education';
  static String routePath = '/edit-education';

  @override
  State<EditEducationWidget> createState() => _EditEducationWidgetState();
}

class _EditEducationWidgetState extends State<EditEducationWidget> {
  late EditEducationModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EditEducationModel());

    _model.universityTextController ??= TextEditingController();
    _model.universityFocusNode ??= FocusNode();

    _model.courseTextController ??= TextEditingController();
    _model.courseFocusNode ??= FocusNode();

    _model.percentageTextController ??= TextEditingController();
    _model.percentageFocusNode ??= FocusNode();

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
          isEqualTo: 'editeducation',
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
        List<TranslationRecord> editEducationTranslationRecordList =
            snapshot.data!;

        return Title(
            title: 'Edit-Education',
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
                                  context.goNamed(ProfileWidget.routeName);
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
                                  FFLocalizations.of(context).getVariableText(
                                    enText: () {
                                      if (editEducationTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .en !=
                                          '') {
                                        return editEducationTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageTitle
                                            .en;
                                      } else if (editEducationTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .en !=
                                          '') {
                                        return editEducationTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageTitle
                                            .en;
                                      } else {
                                        return editEducationTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContent
                                            .pageTitle;
                                      }
                                    }(),
                                    arText: () {
                                      if (editEducationTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .ar !=
                                          '') {
                                        return editEducationTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageTitle
                                            .ar;
                                      } else if (editEducationTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .ar !=
                                          '') {
                                        return editEducationTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageTitle
                                            .ar;
                                      } else {
                                        return editEducationTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContent
                                            .pageTitle;
                                      }
                                    }(),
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
                          borderRadius: BorderRadius.circular(0.0),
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
                            SingleChildScrollView(
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Builder(
                                          builder: (context) {
                                            final educationList = FFAppState()
                                                .UserCreation
                                                .education
                                                .toList();

                                            return ListView.separated(
                                              padding: EdgeInsets.zero,
                                              primary: false,
                                              shrinkWrap: true,
                                              scrollDirection: Axis.vertical,
                                              itemCount: educationList.length,
                                              separatorBuilder: (_, __) =>
                                                  SizedBox(height: 16.0),
                                              itemBuilder: (context,
                                                  educationListIndex) {
                                                final educationListItem =
                                                    educationList[
                                                        educationListIndex];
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
                                                    padding:
                                                        EdgeInsets.all(16.0),
                                                    child: Container(
                                                      width: double.infinity,
                                                      color: Colors.white,
                                                      child: ExpandableNotifier(
                                                        initialExpanded: true,
                                                        child: ExpandablePanel(
                                                          header: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Text(
                                                                '${FFLocalizations.of(context).getVariableText(
                                                                  enText:
                                                                      'Education ',
                                                                  arText:
                                                                      'تعليم',
                                                                )}${(educationListIndex + 1).toString()}',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryText,
                                                                      fontSize:
                                                                          16.0,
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
                                                              InkWell(
                                                                splashColor: Colors
                                                                    .transparent,
                                                                focusColor: Colors
                                                                    .transparent,
                                                                hoverColor: Colors
                                                                    .transparent,
                                                                highlightColor:
                                                                    Colors
                                                                        .transparent,
                                                                onTap:
                                                                    () async {
                                                                  var confirmDialogResponse =
                                                                      await showDialog<
                                                                              bool>(
                                                                            context:
                                                                                context,
                                                                            builder:
                                                                                (alertDialogContext) {
                                                                              return WebViewAware(
                                                                                child: AlertDialog(
                                                                                  content: Text(FFLocalizations.of(context).getVariableText(
                                                                                    enText: 'Do you want to delete this education details?',
                                                                                    arText: 'هل تريد حذف تفاصيل التعليم هذه؟',
                                                                                  )),
                                                                                  actions: [
                                                                                    TextButton(
                                                                                      onPressed: () => Navigator.pop(alertDialogContext, false),
                                                                                      child: Text(FFLocalizations.of(context).getVariableText(
                                                                                        enText: 'Cancel',
                                                                                        arText: 'يلغي',
                                                                                      )),
                                                                                    ),
                                                                                    TextButton(
                                                                                      onPressed: () => Navigator.pop(alertDialogContext, true),
                                                                                      child: Text(FFLocalizations.of(context).getVariableText(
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
                                                                  if (confirmDialogResponse) {
                                                                    FFAppState()
                                                                        .updateUserCreationStruct(
                                                                      (e) => e
                                                                        ..updateEducation(
                                                                          (e) =>
                                                                              e.removeAt(educationListIndex),
                                                                        ),
                                                                    );
                                                                    safeSetState(
                                                                        () {});
                                                                    ScaffoldMessenger.of(
                                                                            context)
                                                                        .showSnackBar(
                                                                      SnackBar(
                                                                        content:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getVariableText(
                                                                            enText:
                                                                                'Deleted Successfully.',
                                                                            arText:
                                                                                'تم الحذف بنجاح.',
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                              ),
                                                                        ),
                                                                        duration:
                                                                            Duration(milliseconds: 4000),
                                                                        backgroundColor:
                                                                            FlutterFlowTheme.of(context).primary,
                                                                      ),
                                                                    );
                                                                  } else {
                                                                    return;
                                                                  }
                                                                },
                                                                child: Icon(
                                                                  FFIcons
                                                                      .kvector15,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .error,
                                                                  size: 20.0,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          collapsed:
                                                              Container(),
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
                                                                      child:
                                                                          Text(
                                                                        FFLocalizations.of(context)
                                                                            .getVariableText(
                                                                          enText:
                                                                              () {
                                                                            if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionType.en !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionType.en;
                                                                            } else if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionType.en !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionType.en;
                                                                            } else {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.sectionType;
                                                                            }
                                                                          }(),
                                                                          arText:
                                                                              () {
                                                                            if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionType.ar !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionType.ar;
                                                                            } else if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionType.ar !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionType.ar;
                                                                            } else {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.sectionType;
                                                                            }
                                                                          }(),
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
                                                                        educationListItem
                                                                            .instituteName,
                                                                        textAlign:
                                                                            TextAlign.end,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.normal,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.normal,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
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
                                                                      child:
                                                                          Text(
                                                                        FFLocalizations.of(context)
                                                                            .getVariableText(
                                                                          enText:
                                                                              () {
                                                                            if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en;
                                                                            } else if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en;
                                                                            } else {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                            }
                                                                          }(),
                                                                          arText:
                                                                              () {
                                                                            if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar;
                                                                            } else if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar;
                                                                            } else {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                            }
                                                                          }(),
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
                                                                        educationListItem
                                                                            .course,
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
                                                                            .getVariableText(
                                                                          enText:
                                                                              () {
                                                                            if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionSubType.en !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionSubType.en;
                                                                            } else if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionSubType.en !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionSubType.en;
                                                                            } else {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.sectionSubType;
                                                                            }
                                                                          }(),
                                                                          arText:
                                                                              () {
                                                                            if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionSubType.ar !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionSubType.ar;
                                                                            } else if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionSubType.ar !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionSubType.ar;
                                                                            } else {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.sectionSubType;
                                                                            }
                                                                          }(),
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
                                                                        educationListItem
                                                                            .standardType,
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
                                                                            .getVariableText(
                                                                          enText:
                                                                              () {
                                                                            if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageSubtitle.en !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageSubtitle.en;
                                                                            } else if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageSubtitle.en !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageSubtitle.en;
                                                                            } else {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.pageSubtitle;
                                                                            }
                                                                          }(),
                                                                          arText:
                                                                              () {
                                                                            if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageSubtitle.ar !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageSubtitle.ar;
                                                                            } else if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageSubtitle.ar !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageSubtitle.ar;
                                                                            } else {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.pageSubtitle;
                                                                            }
                                                                          }(),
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
                                                                        dateTimeFormat(
                                                                                  "y",
                                                                                  educationListItem.startDate,
                                                                                  locale: FFLocalizations.of(context).languageCode,
                                                                                ) ==
                                                                                '1800'
                                                                            ? '--/--'
                                                                            : dateTimeFormat(
                                                                                "y",
                                                                                educationListItem.startDate!,
                                                                                locale: FFLocalizations.of(context).languageCode,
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
                                                                            .getVariableText(
                                                                          enText:
                                                                              () {
                                                                            if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageDescription.en !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageDescription.en;
                                                                            } else if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageDescription.en !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageDescription.en;
                                                                            } else {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.pageDescription;
                                                                            }
                                                                          }(),
                                                                          arText:
                                                                              () {
                                                                            if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageDescription.ar !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageDescription.ar;
                                                                            } else if (editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageDescription.ar !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageDescription.ar;
                                                                            } else {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.pageDescription;
                                                                            }
                                                                          }(),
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
                                                                        dateTimeFormat(
                                                                                  "y",
                                                                                  educationListItem.endDate,
                                                                                  locale: FFLocalizations.of(context).languageCode,
                                                                                ) ==
                                                                                '1800'
                                                                            ? '--/--'
                                                                            : dateTimeFormat(
                                                                                "y",
                                                                                educationListItem.endDate!,
                                                                                locale: FFLocalizations.of(context).languageCode,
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
                                                                            .getVariableText(
                                                                          enText:
                                                                              () {
                                                                            if (editEducationTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionType.en !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionType.en;
                                                                            } else if (editEducationTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionType.en !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionType.en;
                                                                            } else {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContent.sectionType;
                                                                            }
                                                                          }(),
                                                                          arText:
                                                                              () {
                                                                            if (editEducationTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionType.ar !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionType.ar;
                                                                            } else if (editEducationTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionType.ar !=
                                                                                '') {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionType.ar;
                                                                            } else {
                                                                              return editEducationTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContent.sectionType;
                                                                            }
                                                                          }(),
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
                                                                        educationListItem.cGPAPercentage ==
                                                                                0.0
                                                                            ? '-'
                                                                            : educationListItem.cGPAPercentage.toString(),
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
                                        Form(
                                          key: _model.formKey2,
                                          autovalidateMode:
                                              AutovalidateMode.disabled,
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 8.0),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          -1.0, -1.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getVariableText(
                                                      enText: () {
                                                        if (editEducationTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageTitle
                                                                .en !=
                                                            '') {
                                                          return editEducationTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageTitle
                                                              .en;
                                                        } else if (editEducationTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageTitle
                                                                .en !=
                                                            '') {
                                                          return editEducationTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageTitle
                                                              .en;
                                                        } else {
                                                          return editEducationTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContent
                                                              .pageTitle;
                                                        }
                                                      }(),
                                                      arText: () {
                                                        if (editEducationTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageTitle
                                                                .ar !=
                                                            '') {
                                                          return editEducationTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageTitle
                                                              .ar;
                                                        } else if (editEducationTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageTitle
                                                                .ar !=
                                                            '') {
                                                          return editEducationTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageTitle
                                                              .ar;
                                                        } else {
                                                          return editEducationTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContent
                                                              .pageTitle;
                                                        }
                                                      }(),
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodySmall
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                Container(
                                                  decoration: BoxDecoration(),
                                                  child: AuthUserStreamWidget(
                                                    builder: (context) =>
                                                        FlutterFlowDropDown<
                                                            String>(
                                                      controller: _model
                                                              .higheredulistValueController ??=
                                                          FormFieldController<
                                                              String>(
                                                        _model.higheredulistValue ??=
                                                            currentUserDocument
                                                                ?.higherEducation
                                                                .standardType,
                                                      ),
                                                      options: [
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'pmtpd2d1' /* Secondary Education */,
                                                        ),
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'z4rwhm9e' /* Diploma Level */,
                                                        ),
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          '3pn9a1za' /* Master Degree */,
                                                        ),
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'tjfr7e33' /* Doctorate */,
                                                        )
                                                      ],
                                                      onChanged: (val) =>
                                                          safeSetState(() =>
                                                              _model.higheredulistValue =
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
                                                        'q1ggiydz' /* Select here.. */,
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
                                                      elevation: 2.0,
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
                                                ),
                                              ].divide(SizedBox(height: 8.0)),
                                            ),
                                          ),
                                        ),
                                        Form(
                                          key: _model.formKey1,
                                          autovalidateMode:
                                              AutovalidateMode.disabled,
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 8.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              -1.0, -1.0),
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getVariableText(
                                                          enText: () {
                                                            if (editEducationTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Header')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .sectionType
                                                                    .en !=
                                                                '') {
                                                              return editEducationTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .sectionType
                                                                  .en;
                                                            } else if (editEducationTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Header')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .sectionType
                                                                    .en !=
                                                                '') {
                                                              return editEducationTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .sectionType
                                                                  .en;
                                                            } else {
                                                              return editEducationTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContent
                                                                  .sectionType;
                                                            }
                                                          }(),
                                                          arText: () {
                                                            if (editEducationTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Header')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .sectionType
                                                                    .ar !=
                                                                '') {
                                                              return editEducationTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .sectionType
                                                                  .ar;
                                                            } else if (editEducationTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Header')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .sectionType
                                                                    .ar !=
                                                                '') {
                                                              return editEducationTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .sectionType
                                                                  .ar;
                                                            } else {
                                                              return editEducationTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContent
                                                                  .sectionType;
                                                            }
                                                          }(),
                                                        ),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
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
                                                                ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          1.0,
                                                      child: TextFormField(
                                                        controller: _model
                                                            .universityTextController,
                                                        focusNode: _model
                                                            .universityFocusNode,
                                                        autofocus: false,
                                                        obscureText: false,
                                                        decoration:
                                                            InputDecoration(
                                                          labelStyle:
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
                                                          hintStyle:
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
                                                          enabledBorder:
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
                                                          focusedBorder:
                                                              OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .primary,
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
                                                              color: FlutterFlowTheme
                                                                      .of(context)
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
                                                              color: FlutterFlowTheme
                                                                      .of(context)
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
                                                        style:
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
                                                        validator: _model
                                                            .universityTextControllerValidator
                                                            .asValidator(
                                                                context),
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 8.0)),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 8.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    -1.0, -1.0),
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getVariableText(
                                                                enText: () {
                                                                  if (editEducationTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionTypeTitle
                                                                          .en !=
                                                                      '') {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionTypeTitle
                                                                        .en;
                                                                  } else if (editEducationTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionTypeTitle
                                                                          .en !=
                                                                      '') {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionTypeTitle
                                                                        .en;
                                                                  } else {
                                                                    return editEducationTranslationRecordList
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
                                                                  if (editEducationTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionTypeTitle
                                                                          .ar !=
                                                                      '') {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionTypeTitle
                                                                        .ar;
                                                                  } else if (editEducationTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionTypeTitle
                                                                          .ar !=
                                                                      '') {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionTypeTitle
                                                                        .ar;
                                                                  } else {
                                                                    return editEducationTranslationRecordList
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
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                          Container(
                                                            height: 70.0,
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
                                                                    .courseTextController,
                                                                focusNode: _model
                                                                    .courseFocusNode,
                                                                autofocus:
                                                                    false,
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
                                                                      color: Color(
                                                                          0x00000000),
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary,
                                                                      width:
                                                                          1.0,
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
                                                                          1.0,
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
                                                                          1.0,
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
                                                                validator: _model
                                                                    .courseTextControllerValidator
                                                                    .asValidator(
                                                                        context),
                                                              ),
                                                            ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            height: 8.0)),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    -1.0, -1.0),
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getVariableText(
                                                                enText: () {
                                                                  if (editEducationTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionSubType
                                                                          .en !=
                                                                      '') {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionSubType
                                                                        .en;
                                                                  } else if (editEducationTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionSubType
                                                                          .en !=
                                                                      '') {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionSubType
                                                                        .en;
                                                                  } else {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContent
                                                                        .sectionSubType;
                                                                  }
                                                                }(),
                                                                arText: () {
                                                                  if (editEducationTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionSubType
                                                                          .ar !=
                                                                      '') {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionSubType
                                                                        .ar;
                                                                  } else if (editEducationTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionSubType
                                                                          .ar !=
                                                                      '') {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionSubType
                                                                        .ar;
                                                                  } else {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContent
                                                                        .sectionSubType;
                                                                  }
                                                                }(),
                                                              ),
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
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                          Container(
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                1.0,
                                                            decoration:
                                                                BoxDecoration(),
                                                            child:
                                                                FlutterFlowDropDown<
                                                                    String>(
                                                              controller: _model
                                                                      .courseTypeValueController ??=
                                                                  FormFieldController<
                                                                          String>(
                                                                      null),
                                                              options: [
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                                  '3rb7eeky' /* Secondary Education */,
                                                                ),
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                                  '7rpg2wzl' /* Diploma Level */,
                                                                ),
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                                  'n0h4639p' /* Master's Degree */,
                                                                ),
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                                  '8cinblku' /* Doctorate */,
                                                                )
                                                              ],
                                                              onChanged: (val) =>
                                                                  safeSetState(() =>
                                                                      _model.courseTypeValue =
                                                                          val),
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              height: 50.0,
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
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                              hintText:
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                '8tbekedw' /* Select here.. */,
                                                              ),
                                                              icon: Icon(
                                                                Icons
                                                                    .keyboard_arrow_down_rounded,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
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
                                                              isOverButton:
                                                                  false,
                                                              isSearchable:
                                                                  false,
                                                              isMultiSelect:
                                                                  false,
                                                            ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            height: 8.0)),
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 16.0)),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 8.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    -1.0, -1.0),
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getVariableText(
                                                                enText: () {
                                                                  if (editEducationTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageSubtitle
                                                                          .en !=
                                                                      '') {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .pageSubtitle
                                                                        .en;
                                                                  } else if (editEducationTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageSubtitle
                                                                          .en !=
                                                                      '') {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .pageSubtitle
                                                                        .en;
                                                                  } else {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContent
                                                                        .pageSubtitle;
                                                                  }
                                                                }(),
                                                                arText: () {
                                                                  if (editEducationTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageSubtitle
                                                                          .ar !=
                                                                      '') {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .pageSubtitle
                                                                        .ar;
                                                                  } else if (editEducationTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageSubtitle
                                                                          .ar !=
                                                                      '') {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .pageSubtitle
                                                                        .ar;
                                                                  } else {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContent
                                                                        .pageSubtitle;
                                                                  }
                                                                }(),
                                                              ),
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
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                          FFButtonWidget(
                                                            onPressed:
                                                                () async {
                                                              final _datePicked1Date =
                                                                  await showDatePicker(
                                                                context:
                                                                    context,
                                                                initialDate: ((_model.datePicked1 ==
                                                                            null
                                                                        ? getCurrentTimestamp
                                                                        : _model
                                                                            .datePicked1) ??
                                                                    DateTime
                                                                        .now()),
                                                                firstDate:
                                                                    DateTime(
                                                                        1900),
                                                                lastDate: ((_model.datePicked1 ==
                                                                            null
                                                                        ? getCurrentTimestamp
                                                                        : _model
                                                                            .datePicked1) ??
                                                                    DateTime
                                                                        .now()),
                                                                builder:
                                                                    (context,
                                                                        child) {
                                                                  return wrapInMaterialDatePickerTheme(
                                                                    context,
                                                                    child!,
                                                                    headerBackgroundColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primary,
                                                                    headerForegroundColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                    headerTextStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineLarge
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).headlineLarge.fontStyle,
                                                                          ),
                                                                          fontSize:
                                                                              32.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .headlineLarge
                                                                              .fontStyle,
                                                                        ),
                                                                    pickerBackgroundColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                    pickerForegroundColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primaryText,
                                                                    selectedDateTimeBackgroundColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primary,
                                                                    selectedDateTimeForegroundColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                    actionButtonForegroundColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primaryText,
                                                                    iconSize:
                                                                        24.0,
                                                                  );
                                                                },
                                                              );

                                                              if (_datePicked1Date !=
                                                                  null) {
                                                                safeSetState(
                                                                    () {
                                                                  _model.datePicked1 =
                                                                      DateTime(
                                                                    _datePicked1Date
                                                                        .year,
                                                                    _datePicked1Date
                                                                        .month,
                                                                    _datePicked1Date
                                                                        .day,
                                                                  );
                                                                });
                                                              } else if (_model
                                                                      .datePicked1 !=
                                                                  null) {
                                                                safeSetState(
                                                                    () {
                                                                  _model
                                                                      .datePicked1 = (_model
                                                                              .datePicked1 ==
                                                                          null
                                                                      ? getCurrentTimestamp
                                                                      : _model
                                                                          .datePicked1);
                                                                });
                                                              }
                                                            },
                                                            text: _model.datePicked1 ==
                                                                    null
                                                                ? '--/--'
                                                                : dateTimeFormat(
                                                                    "M/y",
                                                                    _model
                                                                        .datePicked1,
                                                                    locale: FFLocalizations.of(
                                                                            context)
                                                                        .languageCode,
                                                                  ),
                                                            options:
                                                                FFButtonOptions(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              height: 50.0,
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          16.0,
                                                                          0.0,
                                                                          16.0,
                                                                          0.0),
                                                              iconPadding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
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
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                              elevation: 0.0,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            height: 8.0)),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    -1.0, -1.0),
                                                            child: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getVariableText(
                                                                enText: () {
                                                                  if (editEducationTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageDescription
                                                                          .en !=
                                                                      '') {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .pageDescription
                                                                        .en;
                                                                  } else if (editEducationTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageDescription
                                                                          .en !=
                                                                      '') {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .pageDescription
                                                                        .en;
                                                                  } else {
                                                                    return editEducationTranslationRecordList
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
                                                                  if (editEducationTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageDescription
                                                                          .ar !=
                                                                      '') {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .pageDescription
                                                                        .ar;
                                                                  } else if (editEducationTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageDescription
                                                                          .ar !=
                                                                      '') {
                                                                    return editEducationTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .pageDescription
                                                                        .ar;
                                                                  } else {
                                                                    return editEducationTranslationRecordList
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
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                          FFButtonWidget(
                                                            onPressed:
                                                                () async {
                                                              final _datePicked2Date =
                                                                  await showDatePicker(
                                                                context:
                                                                    context,
                                                                initialDate: ((_model.datePicked2 ==
                                                                            null
                                                                        ? getCurrentTimestamp
                                                                        : _model
                                                                            .datePicked2) ??
                                                                    DateTime
                                                                        .now()),
                                                                firstDate:
                                                                    DateTime(
                                                                        1900),
                                                                lastDate: ((_model.datePicked2 ==
                                                                            null
                                                                        ? getCurrentTimestamp
                                                                        : _model
                                                                            .datePicked2) ??
                                                                    DateTime
                                                                        .now()),
                                                                builder:
                                                                    (context,
                                                                        child) {
                                                                  return wrapInMaterialDatePickerTheme(
                                                                    context,
                                                                    child!,
                                                                    headerBackgroundColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primary,
                                                                    headerForegroundColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                    headerTextStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .headlineLarge
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).headlineLarge.fontStyle,
                                                                          ),
                                                                          fontSize:
                                                                              32.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .headlineLarge
                                                                              .fontStyle,
                                                                        ),
                                                                    pickerBackgroundColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                    pickerForegroundColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primaryText,
                                                                    selectedDateTimeBackgroundColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primary,
                                                                    selectedDateTimeForegroundColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                    actionButtonForegroundColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primaryText,
                                                                    iconSize:
                                                                        24.0,
                                                                  );
                                                                },
                                                              );

                                                              if (_datePicked2Date !=
                                                                  null) {
                                                                safeSetState(
                                                                    () {
                                                                  _model.datePicked2 =
                                                                      DateTime(
                                                                    _datePicked2Date
                                                                        .year,
                                                                    _datePicked2Date
                                                                        .month,
                                                                    _datePicked2Date
                                                                        .day,
                                                                  );
                                                                });
                                                              } else if (_model
                                                                      .datePicked2 !=
                                                                  null) {
                                                                safeSetState(
                                                                    () {
                                                                  _model
                                                                      .datePicked2 = (_model
                                                                              .datePicked2 ==
                                                                          null
                                                                      ? getCurrentTimestamp
                                                                      : _model
                                                                          .datePicked2);
                                                                });
                                                              }
                                                            },
                                                            text: _model.datePicked2 ==
                                                                    null
                                                                ? '--/--'
                                                                : dateTimeFormat(
                                                                    "M/y",
                                                                    _model
                                                                        .datePicked2,
                                                                    locale: FFLocalizations.of(
                                                                            context)
                                                                        .languageCode,
                                                                  ),
                                                            options:
                                                                FFButtonOptions(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              height: 50.0,
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          16.0,
                                                                          0.0,
                                                                          16.0,
                                                                          0.0),
                                                              iconPadding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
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
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                              elevation: 0.0,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            height: 8.0)),
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 16.0)),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 8.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              -1.0, -1.0),
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getVariableText(
                                                          enText: () {
                                                            if (editEducationTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Content')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .sectionType
                                                                    .en !=
                                                                '') {
                                                              return editEducationTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .sectionType
                                                                  .en;
                                                            } else if (editEducationTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Content')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .sectionType
                                                                    .en !=
                                                                '') {
                                                              return editEducationTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .sectionType
                                                                  .en;
                                                            } else {
                                                              return editEducationTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContent
                                                                  .sectionType;
                                                            }
                                                          }(),
                                                          arText: () {
                                                            if (editEducationTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Content')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .sectionType
                                                                    .ar !=
                                                                '') {
                                                              return editEducationTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .sectionType
                                                                  .ar;
                                                            } else if (editEducationTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Content')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .sectionType
                                                                    .ar !=
                                                                '') {
                                                              return editEducationTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .sectionType
                                                                  .ar;
                                                            } else {
                                                              return editEducationTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContent
                                                                  .sectionType;
                                                            }
                                                          }(),
                                                        ),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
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
                                                                ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          1.0,
                                                      child: TextFormField(
                                                        controller: _model
                                                            .percentageTextController,
                                                        focusNode: _model
                                                            .percentageFocusNode,
                                                        autofocus: false,
                                                        textInputAction:
                                                            TextInputAction
                                                                .next,
                                                        obscureText: false,
                                                        decoration:
                                                            InputDecoration(
                                                          labelStyle:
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
                                                          hintStyle:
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
                                                          enabledBorder:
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
                                                          focusedBorder:
                                                              OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .primary,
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
                                                              color: FlutterFlowTheme
                                                                      .of(context)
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
                                                              color: FlutterFlowTheme
                                                                      .of(context)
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
                                                        style:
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
                                                        maxLength: 3,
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
                                                                decimal: true),
                                                        validator: _model
                                                            .percentageTextControllerValidator
                                                            .asValidator(
                                                                context),
                                                        inputFormatters: [
                                                          FilteringTextInputFormatter
                                                              .allow(RegExp(
                                                                  '^[1-9]\\d{0,3}\$'))
                                                        ],
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 8.0)),
                                                ),
                                              ),
                                              FFButtonWidget(
                                                onPressed: () async {
                                                  if (_model.formKey1
                                                              .currentState ==
                                                          null ||
                                                      !_model.formKey1
                                                          .currentState!
                                                          .validate()) {
                                                    return;
                                                  }
                                                  if (_model.courseTypeValue ==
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
                                                                  'Choose Course type',
                                                              arText:
                                                                  'اختر نوع الدورة',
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
                                                  if ((_model.datePicked1 !=
                                                          null) &&
                                                      (_model.datePicked2 !=
                                                          null)) {
                                                    if (_model.datePicked2! >
                                                        _model.datePicked1!) {
                                                      FFAppState()
                                                          .updateUserCreationStruct(
                                                        (e) => e
                                                          ..updateEducation(
                                                            (e) => e.add(
                                                                EducationStruct(
                                                              status: 'Publish',
                                                              createdAt:
                                                                  getCurrentTimestamp,
                                                              course: _model
                                                                  .courseTextController
                                                                  .text,
                                                              instituteName: _model
                                                                  .universityTextController
                                                                  .text,
                                                              cGPAPercentage: double
                                                                  .tryParse(_model
                                                                      .percentageTextController
                                                                      .text),
                                                              endDate: _model
                                                                  .datePicked2,
                                                              startDate: _model
                                                                  .datePicked1,
                                                              standardType: _model
                                                                  .courseTypeValue,
                                                            )),
                                                          ),
                                                      );
                                                      safeSetState(() {
                                                        _model
                                                            .universityTextController
                                                            ?.clear();
                                                        _model
                                                            .courseTextController
                                                            ?.clear();
                                                        _model
                                                            .percentageTextController
                                                            ?.clear();
                                                      });

                                                      context.goNamed(
                                                          EditEducationWidget
                                                              .routeName);
                                                    } else {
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
                                                                    'End year should be greater than Start year',
                                                                arText:
                                                                    'يجب أن تكون سنة النهاية أكبر من سنة البداية',
                                                              )),
                                                              actions: [
                                                                TextButton(
                                                                  onPressed: () =>
                                                                      Navigator.pop(
                                                                          alertDialogContext),
                                                                  child: Text(FFLocalizations.of(
                                                                          context)
                                                                      .getVariableText(
                                                                    enText:
                                                                        'Ok',
                                                                    arText:
                                                                        'نعم',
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
                                                      builder:
                                                          (alertDialogContext) {
                                                        return WebViewAware(
                                                          child: AlertDialog(
                                                            content: Text(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                              enText:
                                                                  'Add Start & End year',
                                                              arText:
                                                                  'إضافة بداية ونهاية السنة',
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
                                                },
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getVariableText(
                                                  enText: () {
                                                    if (editEducationTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .en !=
                                                        '') {
                                                      return editEducationTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .sectionTypeTitle
                                                          .en;
                                                    } else if (editEducationTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .en !=
                                                        '') {
                                                      return editEducationTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .sectionTypeTitle
                                                          .en;
                                                    } else {
                                                      return editEducationTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContent
                                                          .sectionTypeTitle;
                                                    }
                                                  }(),
                                                  arText: () {
                                                    if (editEducationTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .ar !=
                                                        '') {
                                                      return editEducationTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .sectionTypeTitle
                                                          .ar;
                                                    } else if (editEducationTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .ar !=
                                                        '') {
                                                      return editEducationTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .sectionTypeTitle
                                                          .ar;
                                                    } else {
                                                      return editEducationTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContent
                                                          .sectionTypeTitle;
                                                    }
                                                  }(),
                                                ),
                                                icon: Icon(
                                                  Icons.add_rounded,
                                                  size: 15.0,
                                                ),
                                                options: FFButtonOptions(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 50.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          24.0, 0.0, 24.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                              ),
                                            ].divide(SizedBox(height: 16.0)),
                                          ),
                                        ),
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
                                                    0.34, -1.0),
                                                end: AlignmentDirectional(
                                                    -0.34, 1.0),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color: Color(0xFF375DFB),
                                              ),
                                            ),
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: FFButtonWidget(
                                              onPressed: () async {
                                                if (_model.formKey2
                                                            .currentState ==
                                                        null ||
                                                    !_model
                                                        .formKey2.currentState!
                                                        .validate()) {
                                                  return;
                                                }
                                                if (_model.higheredulistValue ==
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
                                                                'Plase select your highest education',
                                                            arText:
                                                                'يرجى اختيار أعلى مستوى تعليمي لديك',
                                                          )),
                                                          actions: [
                                                            TextButton(
                                                              onPressed: () =>
                                                                  Navigator.pop(
                                                                      alertDialogContext),
                                                              child: Text(
                                                                  FFLocalizations.of(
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
                                                if (loggedIn == true) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...createUsersRecordData(
                                                      higherEducation:
                                                          createEducationStruct(
                                                        standardType: _model
                                                            .higheredulistValue,
                                                        clearUnsetFields: false,
                                                      ),
                                                    ),
                                                    ...mapToFirestore(
                                                      {
                                                        'Education':
                                                            getEducationListFirestoreData(
                                                          FFAppState()
                                                              .UserCreation
                                                              .education,
                                                        ),
                                                      },
                                                    ),
                                                  });
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getVariableText(
                                                          enText:
                                                              'Saved changes.',
                                                          arText:
                                                              'التغييرات المحفوظة.',
                                                        ),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                      duration: Duration(
                                                          milliseconds: 4000),
                                                      backgroundColor:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primary,
                                                    ),
                                                  );
                                                }

                                                context.goNamed(
                                                    ProfileWidget.routeName);
                                              },
                                              text: FFLocalizations.of(context)
                                                  .getVariableText(
                                                enText: () {
                                                  if (editEducationTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .sectionSubType
                                                          .en !=
                                                      '') {
                                                    return editEducationTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .sectionSubType
                                                        .en;
                                                  } else if (editEducationTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .sectionSubType
                                                          .en !=
                                                      '') {
                                                    return editEducationTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .sectionSubType
                                                        .en;
                                                  } else {
                                                    return editEducationTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContent
                                                        .sectionSubType;
                                                  }
                                                }(),
                                                arText: () {
                                                  if (editEducationTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .sectionSubType
                                                          .ar !=
                                                      '') {
                                                    return editEducationTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .sectionSubType
                                                        .ar;
                                                  } else if (editEducationTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .sectionSubType
                                                          .ar !=
                                                      '') {
                                                    return editEducationTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .sectionSubType
                                                        .ar;
                                                  } else {
                                                    return editEducationTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContent
                                                        .sectionSubType;
                                                  }
                                                }(),
                                              ),
                                              options: FFButtonOptions(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        1.0,
                                                height: 50.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        24.0, 0.0, 24.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: Color(0x00202178),
                                                textStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontStyle,
                                                          ),
                                                          color: Colors.white,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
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
                                        ),
                                      ].divide(SizedBox(height: 16.0)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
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
