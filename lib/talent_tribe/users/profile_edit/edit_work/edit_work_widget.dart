import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/users/profile_edit/add_work_comp/add_work_comp_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'edit_work_model.dart';
export 'edit_work_model.dart';

class EditWorkWidget extends StatefulWidget {
  const EditWorkWidget({super.key});

  static String routeName = 'Edit-Work';
  static String routePath = '/edit-experience';

  @override
  State<EditWorkWidget> createState() => _EditWorkWidgetState();
}

class _EditWorkWidgetState extends State<EditWorkWidget> {
  late EditWorkModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EditWorkModel());

    _model.totalExperinceTextController ??= TextEditingController(
        text: currentUserDocument?.workingStatus.totalExperience.toString());
    _model.totalExperinceFocusNode ??= FocusNode();

    _model.ctcTextController ??= TextEditingController(
        text: currentUserDocument?.workingStatus.ctc.toString());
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
          isEqualTo: 'editexperience',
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
        List<TranslationRecord> editWorkTranslationRecordList = snapshot.data!;

        return Title(
            title: 'Edit-Work',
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
                                      if (editWorkTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .en !=
                                          '') {
                                        return editWorkTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageTitle
                                            .en;
                                      } else if (editWorkTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .en !=
                                          '') {
                                        return editWorkTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageTitle
                                            .en;
                                      } else {
                                        return editWorkTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContent
                                            .pageTitle;
                                      }
                                    }(),
                                    arText: () {
                                      if (editWorkTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .ar !=
                                          '') {
                                        return editWorkTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageTitle
                                            .ar;
                                      } else if (editWorkTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .ar !=
                                          '') {
                                        return editWorkTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageTitle
                                            .ar;
                                      } else {
                                        return editWorkTranslationRecordList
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
                        child: FutureBuilder<List<SettingRecord>>(
                          future: querySettingRecordOnce(
                            queryBuilder: (settingRecord) =>
                                settingRecord.where(
                              'Type',
                              isEqualTo: 'Company',
                            ),
                            singleRecord: true,
                          ),
                          builder: (context, snapshot) {
                            // Customize what your widget looks like when it's loading.
                            if (!snapshot.hasData) {
                              return Center(
                                child: SizedBox(
                                  width: 20.0,
                                  height: 20.0,
                                  child: CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      FlutterFlowTheme.of(context).primary,
                                    ),
                                  ),
                                ),
                              );
                            }
                            List<SettingRecord> stackSettingRecordList =
                                snapshot.data!;
                            // Return an empty Container when the item does not exist.
                            if (snapshot.data!.isEmpty) {
                              return Container();
                            }
                            final stackSettingRecord =
                                stackSettingRecordList.isNotEmpty
                                    ? stackSettingRecordList.first
                                    : null;

                            return Stack(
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
                                        padding: EdgeInsets.all(
                                            valueOrDefault<double>(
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
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Text(
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (editWorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageSubtitle
                                                              .en !=
                                                          '') {
                                                        return editWorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageSubtitle
                                                            .en;
                                                      } else if (editWorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageSubtitle
                                                              .en !=
                                                          '') {
                                                        return editWorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageSubtitle
                                                            .en;
                                                      } else {
                                                        return editWorkTranslationRecordList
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
                                                      if (editWorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageSubtitle
                                                              .ar !=
                                                          '') {
                                                        return editWorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageSubtitle
                                                            .ar;
                                                      } else if (editWorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageSubtitle
                                                              .ar !=
                                                          '') {
                                                        return editWorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageSubtitle
                                                            .ar;
                                                      } else {
                                                        return editWorkTranslationRecordList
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
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: 16.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                                        builder:
                                                            (dialogContext) {
                                                          return Dialog(
                                                            elevation: 0,
                                                            insetPadding:
                                                                EdgeInsets.zero,
                                                            backgroundColor:
                                                                Colors
                                                                    .transparent,
                                                            alignment: AlignmentDirectional(
                                                                    0.0, 0.0)
                                                                .resolve(
                                                                    Directionality.of(
                                                                        context)),
                                                            child: WebViewAware(
                                                              child:
                                                                  GestureDetector(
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
                                                                      'default',
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      );
                                                    },
                                                    text: FFLocalizations.of(
                                                            context)
                                                        .getVariableText(
                                                      enText: () {
                                                        if (editWorkTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Header')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageDescription
                                                                .en !=
                                                            '') {
                                                          return editWorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageDescription
                                                              .en;
                                                        } else if (editWorkTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Header')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageDescription
                                                                .en !=
                                                            '') {
                                                          return editWorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageDescription
                                                              .en;
                                                        } else {
                                                          return editWorkTranslationRecordList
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
                                                        if (editWorkTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Header')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageDescription
                                                                .ar !=
                                                            '') {
                                                          return editWorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageDescription
                                                              .ar;
                                                        } else if (editWorkTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Header')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageDescription
                                                                .ar !=
                                                            '') {
                                                          return editWorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageDescription
                                                              .ar;
                                                        } else {
                                                          return editWorkTranslationRecordList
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
                                                    icon: Icon(
                                                      Icons.add_rounded,
                                                      size: 15.0,
                                                    ),
                                                    options: FFButtonOptions(
                                                      height: 40.0,
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  8.0,
                                                                  0.0,
                                                                  8.0,
                                                                  0.0),
                                                      iconPadding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondary,
                                                      textStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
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
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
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
                                                      elevation: 0.0,
                                                      borderSide: BorderSide(
                                                        color:
                                                            Colors.transparent,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Builder(
                                              builder: (context) {
                                                final experinceList =
                                                    FFAppState()
                                                        .UserCreation
                                                        .experinces
                                                        .toList();

                                                return ListView.separated(
                                                  padding: EdgeInsets.zero,
                                                  primary: false,
                                                  shrinkWrap: true,
                                                  scrollDirection:
                                                      Axis.vertical,
                                                  itemCount:
                                                      experinceList.length,
                                                  separatorBuilder: (_, __) =>
                                                      SizedBox(height: 8.0),
                                                  itemBuilder: (context,
                                                      experinceListIndex) {
                                                    final experinceListItem =
                                                        experinceList[
                                                            experinceListIndex];
                                                    return Container(
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      child: Padding(
                                                        padding: EdgeInsets.all(
                                                            16.0),
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          color: Colors.white,
                                                          child:
                                                              ExpandableNotifier(
                                                            initialExpanded:
                                                                true,
                                                            child:
                                                                ExpandablePanel(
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
                                                                          () {
                                                                        if (editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageSubtitle.en !=
                                                                            '') {
                                                                          return editWorkTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentCustom
                                                                              .pageSubtitle
                                                                              .en;
                                                                        } else if (editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageSubtitle.en !=
                                                                            '') {
                                                                          return editWorkTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentAuto
                                                                              .pageSubtitle
                                                                              .en;
                                                                        } else {
                                                                          return editWorkTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContent
                                                                              .pageSubtitle;
                                                                        }
                                                                      }(),
                                                                      arText:
                                                                          () {
                                                                        if (editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageSubtitle.ar !=
                                                                            '') {
                                                                          return editWorkTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentCustom
                                                                              .pageSubtitle
                                                                              .ar;
                                                                        } else if (editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageSubtitle.ar !=
                                                                            '') {
                                                                          return editWorkTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentAuto
                                                                              .pageSubtitle
                                                                              .ar;
                                                                        } else {
                                                                          return editWorkTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContent
                                                                              .pageSubtitle;
                                                                        }
                                                                      }(),
                                                                    )}${(experinceListIndex + 1).toString()}',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                          fontSize:
                                                                              16.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .titleMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                  InkWell(
                                                                    splashColor:
                                                                        Colors
                                                                            .transparent,
                                                                    focusColor:
                                                                        Colors
                                                                            .transparent,
                                                                    hoverColor:
                                                                        Colors
                                                                            .transparent,
                                                                    highlightColor:
                                                                        Colors
                                                                            .transparent,
                                                                    onTap:
                                                                        () async {
                                                                      var confirmDialogResponse = await showDialog<
                                                                              bool>(
                                                                            context:
                                                                                context,
                                                                            builder:
                                                                                (alertDialogContext) {
                                                                              return WebViewAware(
                                                                                child: AlertDialog(
                                                                                  content: Text(FFLocalizations.of(context).getVariableText(
                                                                                    enText: 'Do you want to delete this work-experience?',
                                                                                    arText: 'هل تريد حذف تجربة العمل هذه؟',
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
                                                                            ..updateExperinces(
                                                                              (e) => e.removeAt(experinceListIndex),
                                                                            ),
                                                                        );
                                                                        safeSetState(
                                                                            () {});
                                                                        ScaffoldMessenger.of(context)
                                                                            .showSnackBar(
                                                                          SnackBar(
                                                                            content:
                                                                                Text(
                                                                              FFLocalizations.of(context).getVariableText(
                                                                                enText: 'Deleted Successfully.',
                                                                                arText: 'تم الحذف بنجاح.',
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).titleSmall.override(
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
                                                                      size:
                                                                          20.0,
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
                                                                      children:
                                                                          [
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getVariableText(
                                                                              enText: () {
                                                                                if (editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionSubType.en != '') {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionSubType.en;
                                                                                } else if (editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionSubType.en != '') {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionSubType.en;
                                                                                } else {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.sectionSubType;
                                                                                }
                                                                              }(),
                                                                              arText: () {
                                                                                if (editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionSubType.ar != '') {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionSubType.ar;
                                                                                } else if (editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionSubType.ar != '') {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionSubType.ar;
                                                                                } else {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.sectionSubType;
                                                                                }
                                                                              }(),
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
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
                                                                            experinceListItem.designation,
                                                                            textAlign:
                                                                                TextAlign.end,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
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
                                                                              width: 8.0)),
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
                                                                      children:
                                                                          [
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getVariableText(
                                                                              enText: () {
                                                                                if (editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en != '') {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en;
                                                                                } else if (editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en != '') {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en;
                                                                                } else {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                                }
                                                                              }(),
                                                                              arText: () {
                                                                                if (editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar != '') {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar;
                                                                                } else if (editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar != '') {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar;
                                                                                } else {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                                }
                                                                              }(),
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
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
                                                                            experinceListItem.company,
                                                                            textAlign:
                                                                                TextAlign.end,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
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
                                                                              width: 8.0)),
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
                                                                      children:
                                                                          [
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getVariableText(
                                                                              enText: () {
                                                                                if (editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionType.en != '') {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionType.en;
                                                                                } else if (editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionType.en != '') {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionType.en;
                                                                                } else {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.sectionType;
                                                                                }
                                                                              }(),
                                                                              arText: () {
                                                                                if (editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionType.ar != '') {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionType.ar;
                                                                                } else if (editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionType.ar != '') {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionType.ar;
                                                                                } else {
                                                                                  return editWorkTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.sectionType;
                                                                                }
                                                                              }(),
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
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
                                                                                      experinceListItem.startDate,
                                                                                      locale: FFLocalizations.of(context).languageCode,
                                                                                    ) ==
                                                                                    '1800'
                                                                                ? '--/--'
                                                                                : dateTimeFormat(
                                                                                    "M/y",
                                                                                    experinceListItem.startDate!,
                                                                                    locale: FFLocalizations.of(context).languageCode,
                                                                                  ),
                                                                            textAlign:
                                                                                TextAlign.end,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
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
                                                                              width: 8.0)),
                                                                    ),
                                                                    if (experinceListItem
                                                                            .workingStatus ==
                                                                        false)
                                                                      Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.spaceBetween,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children:
                                                                            [
                                                                          Expanded(
                                                                            child:
                                                                                Text(
                                                                              FFLocalizations.of(context).getVariableText(
                                                                                enText: () {
                                                                                  if (editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionType.en != '') {
                                                                                    return editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionType.en;
                                                                                  } else if (editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionType.en != '') {
                                                                                    return editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionType.en;
                                                                                  } else {
                                                                                    return editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContent.sectionType;
                                                                                  }
                                                                                }(),
                                                                                arText: () {
                                                                                  if (editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionType.ar != '') {
                                                                                    return editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionType.ar;
                                                                                  } else if (editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionType.ar != '') {
                                                                                    return editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionType.ar;
                                                                                  } else {
                                                                                    return editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContent.sectionType;
                                                                                  }
                                                                                }(),
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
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
                                                                                        experinceListItem.endDate,
                                                                                        locale: FFLocalizations.of(context).languageCode,
                                                                                      ) ==
                                                                                      '1800'
                                                                                  ? '--/--'
                                                                                  : dateTimeFormat(
                                                                                      "M/y",
                                                                                      experinceListItem.endDate!,
                                                                                      locale: FFLocalizations.of(context).languageCode,
                                                                                    ),
                                                                              textAlign: TextAlign.end,
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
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
                                                                        ].divide(SizedBox(width: 8.0)),
                                                                      ),
                                                                    if (experinceListItem
                                                                            .workingStatus ==
                                                                        true)
                                                                      Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.spaceBetween,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children:
                                                                            [
                                                                          Expanded(
                                                                            child:
                                                                                Text(
                                                                              FFLocalizations.of(context).getVariableText(
                                                                                enText: () {
                                                                                  if (editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en != '') {
                                                                                    return editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en;
                                                                                  } else if (editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en != '') {
                                                                                    return editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en;
                                                                                  } else {
                                                                                    return editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                                  }
                                                                                }(),
                                                                                arText: () {
                                                                                  if (editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar != '') {
                                                                                    return editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar;
                                                                                  } else if (editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar != '') {
                                                                                    return editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar;
                                                                                  } else {
                                                                                    return editWorkTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                                  }
                                                                                }(),
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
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
                                                                              experinceListItem.noticePeriod.toString(),
                                                                              textAlign: TextAlign.end,
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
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
                                                                        ].divide(SizedBox(width: 8.0)),
                                                                      ),
                                                                  ].divide(SizedBox(
                                                                      height:
                                                                          8.0)),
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
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Text(
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (editWorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionSubType
                                                              .en !=
                                                          '') {
                                                        return editWorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionSubType
                                                            .en;
                                                      } else if (editWorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionSubType
                                                              .en !=
                                                          '') {
                                                        return editWorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionSubType
                                                            .en;
                                                      } else {
                                                        return editWorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContent
                                                            .sectionSubType;
                                                      }
                                                    }(),
                                                    arText: () {
                                                      if (editWorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionSubType
                                                              .ar !=
                                                          '') {
                                                        return editWorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionSubType
                                                            .ar;
                                                      } else if (editWorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionSubType
                                                              .ar !=
                                                          '') {
                                                        return editWorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionSubType
                                                            .ar;
                                                      } else {
                                                        return editWorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContent
                                                            .sectionSubType;
                                                      }
                                                    }(),
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: 16.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                0.0, 8.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        RichText(
                                                          textScaler:
                                                              MediaQuery.of(
                                                                      context)
                                                                  .textScaler,
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                                  enText: () {
                                                                    if (editWorkTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageTitle
                                                                            .en !=
                                                                        '') {
                                                                      return editWorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageTitle
                                                                          .en;
                                                                    } else if (editWorkTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageTitle
                                                                            .en !=
                                                                        '') {
                                                                      return editWorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageTitle
                                                                          .en;
                                                                    } else {
                                                                      return editWorkTranslationRecordList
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
                                                                    if (editWorkTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageTitle
                                                                            .ar !=
                                                                        '') {
                                                                      return editWorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageTitle
                                                                          .ar;
                                                                    } else if (editWorkTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageTitle
                                                                            .ar !=
                                                                        '') {
                                                                      return editWorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageTitle
                                                                          .ar;
                                                                    } else {
                                                                      return editWorkTranslationRecordList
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
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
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
                                                                text: FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                                  '8gu0rt10' /*  * */,
                                                                ),
                                                                style:
                                                                    TextStyle(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .error,
                                                                  fontSize:
                                                                      12.0,
                                                                ),
                                                              )
                                                            ],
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
                                                        ),
                                                        AuthUserStreamWidget(
                                                          builder: (context) =>
                                                              FlutterFlowDropDown<
                                                                  String>(
                                                            controller: _model
                                                                    .careerDomainsListValueController ??=
                                                                FormFieldController<
                                                                    String>(
                                                              _model.careerDomainsListValue ??=
                                                                  currentUserDocument
                                                                      ?.workingStatus
                                                                      .careerDomains,
                                                            ),
                                                            options: FFAppConstants
                                                                .careerDomainsList,
                                                            onChanged: (val) =>
                                                                safeSetState(() =>
                                                                    _model.careerDomainsListValue =
                                                                        val),
                                                            width: MediaQuery
                                                                        .sizeOf(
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
                                                            searchTextStyle:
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
                                                              'b207uecj' /* Select Career Domains... */,
                                                            ),
                                                            searchHintText:
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                              'g0a7uu29' /* Search... */,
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
                                                            elevation: 0.0,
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
                                                            isSearchable: true,
                                                            isMultiSelect:
                                                                false,
                                                          ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 8.0)),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                0.0, 8.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        RichText(
                                                          textScaler:
                                                              MediaQuery.of(
                                                                      context)
                                                                  .textScaler,
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                                  enText: () {
                                                                    if (editWorkTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageSubtitle
                                                                            .en !=
                                                                        '') {
                                                                      return editWorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageSubtitle
                                                                          .en;
                                                                    } else if (editWorkTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageSubtitle
                                                                            .en !=
                                                                        '') {
                                                                      return editWorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageSubtitle
                                                                          .en;
                                                                    } else {
                                                                      return editWorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContent
                                                                          .pageSubtitle;
                                                                    }
                                                                  }(),
                                                                  arText: () {
                                                                    if (editWorkTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageSubtitle
                                                                            .ar !=
                                                                        '') {
                                                                      return editWorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageSubtitle
                                                                          .ar;
                                                                    } else if (editWorkTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageSubtitle
                                                                            .ar !=
                                                                        '') {
                                                                      return editWorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageSubtitle
                                                                          .ar;
                                                                    } else {
                                                                      return editWorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContent
                                                                          .pageSubtitle;
                                                                    }
                                                                  }(),
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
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
                                                                text: FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                                  'sy9c8mcv' /*  * */,
                                                                ),
                                                                style:
                                                                    TextStyle(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .error,
                                                                  fontSize:
                                                                      12.0,
                                                                ),
                                                              )
                                                            ],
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
                                                        ),
                                                        AuthUserStreamWidget(
                                                          builder: (context) =>
                                                              Container(
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                1.0,
                                                            child:
                                                                TextFormField(
                                                              controller: _model
                                                                  .totalExperinceTextController,
                                                              focusNode: _model
                                                                  .totalExperinceFocusNode,
                                                              autofocus: false,
                                                              obscureText:
                                                                  false,
                                                              decoration:
                                                                  InputDecoration(
                                                                isDense: false,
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
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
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
                                                                fillColor: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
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
                                                              maxLength: 4,
                                                              maxLengthEnforcement:
                                                                  MaxLengthEnforcement
                                                                      .enforced,
                                                              buildCounter: (context,
                                                                      {required currentLength,
                                                                      required isFocused,
                                                                      maxLength}) =>
                                                                  null,
                                                              keyboardType:
                                                                  TextInputType
                                                                      .number,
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
                                                                        '[0-9]'))
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 8.0)),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                0.0, 8.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        RichText(
                                                          textScaler:
                                                              MediaQuery.of(
                                                                      context)
                                                                  .textScaler,
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                                  enText: () {
                                                                    if (editWorkTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageDescription
                                                                            .en !=
                                                                        '') {
                                                                      return editWorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageDescription
                                                                          .en;
                                                                    } else if (editWorkTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageDescription
                                                                            .en !=
                                                                        '') {
                                                                      return editWorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageDescription
                                                                          .en;
                                                                    } else {
                                                                      return editWorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContent
                                                                          .pageDescription;
                                                                    }
                                                                  }(),
                                                                  arText: () {
                                                                    if (editWorkTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageDescription
                                                                            .ar !=
                                                                        '') {
                                                                      return editWorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageDescription
                                                                          .ar;
                                                                    } else if (editWorkTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageDescription
                                                                            .ar !=
                                                                        '') {
                                                                      return editWorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageDescription
                                                                          .ar;
                                                                    } else {
                                                                      return editWorkTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContent
                                                                          .pageDescription;
                                                                    }
                                                                  }(),
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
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
                                                                text: FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                                  'fyg2ohc4' /*  * */,
                                                                ),
                                                                style:
                                                                    TextStyle(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .error,
                                                                  fontSize:
                                                                      12.0,
                                                                ),
                                                              )
                                                            ],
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
                                                        ),
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Container(
                                                                width: 200.0,
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child:
                                                                    AuthUserStreamWidget(
                                                                  builder:
                                                                      (context) =>
                                                                          Container(
                                                                    width: MediaQuery.sizeOf(context)
                                                                            .width *
                                                                        1.0,
                                                                    child:
                                                                        TextFormField(
                                                                      controller:
                                                                          _model
                                                                              .ctcTextController,
                                                                      focusNode:
                                                                          _model
                                                                              .ctcFocusNode,
                                                                      autofocus:
                                                                          false,
                                                                      obscureText:
                                                                          false,
                                                                      decoration:
                                                                          InputDecoration(
                                                                        isDense:
                                                                            false,
                                                                        labelStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                        hintText:
                                                                            FFLocalizations.of(context).getText(
                                                                          '1atfzmdc' /* CTC in thousands/year */,
                                                                        ),
                                                                        hintStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                        enabledBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                Colors.transparent,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        focusedBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                Color(0x00000000),
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        errorBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).error,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        focusedErrorBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).error,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        filled:
                                                                            true,
                                                                        fillColor:
                                                                            FlutterFlowTheme.of(context).secondaryBackground,
                                                                      ),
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
                                                                      maxLength:
                                                                          5,
                                                                      maxLengthEnforcement:
                                                                          MaxLengthEnforcement
                                                                              .enforced,
                                                                      buildCounter: (context,
                                                                              {required currentLength,
                                                                              required isFocused,
                                                                              maxLength}) =>
                                                                          null,
                                                                      keyboardType:
                                                                          TextInputType
                                                                              .number,
                                                                      cursorColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .primaryText,
                                                                      validator: _model
                                                                          .ctcTextControllerValidator
                                                                          .asValidator(
                                                                              context),
                                                                      inputFormatters: [
                                                                        FilteringTextInputFormatter.allow(
                                                                            RegExp('[0-9]'))
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              AuthUserStreamWidget(
                                                                builder: (context) =>
                                                                    FlutterFlowDropDown<
                                                                        String>(
                                                                  controller: _model
                                                                          .currencyValueController ??=
                                                                      FormFieldController<
                                                                          String>(
                                                                    _model.currencyValue ??=
                                                                        currentUserDocument
                                                                            ?.workingStatus
                                                                            .currency,
                                                                  ),
                                                                  options: stackSettingRecord!
                                                                      .siteData
                                                                      .currencyList,
                                                                  onChanged: (val) =>
                                                                      safeSetState(() =>
                                                                          _model.currencyValue =
                                                                              val),
                                                                  width: 100.0,
                                                                  height: 40.0,
                                                                  textStyle: FlutterFlowTheme.of(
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
                                                                  hintText: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'o4i29q8k' /* KWD */,
                                                                  ),
                                                                  icon: Icon(
                                                                    Icons
                                                                        .keyboard_arrow_down_rounded,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText,
                                                                    size: 24.0,
                                                                  ),
                                                                  fillColor: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                  elevation:
                                                                      2.0,
                                                                  borderColor:
                                                                      Colors
                                                                          .transparent,
                                                                  borderWidth:
                                                                      0.0,
                                                                  borderRadius:
                                                                      8.0,
                                                                  margin: EdgeInsetsDirectional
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
                                                            ],
                                                          ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 8.0)),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                0.0, 8.0),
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
                                                                  -1.0, 0.0),
                                                          child: Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getVariableText(
                                                              enText: () {
                                                                if (editWorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionType
                                                                        .en !=
                                                                    '') {
                                                                  return editWorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .sectionType
                                                                      .en;
                                                                } else if (editWorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionType
                                                                        .en !=
                                                                    '') {
                                                                  return editWorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .sectionType
                                                                      .en;
                                                                } else {
                                                                  return editWorkTranslationRecordList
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
                                                                if (editWorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionType
                                                                        .ar !=
                                                                    '') {
                                                                  return editWorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .sectionType
                                                                      .ar;
                                                                } else if (editWorkTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Footer')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionType
                                                                        .ar !=
                                                                    '') {
                                                                  return editWorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .sectionType
                                                                      .ar;
                                                                } else {
                                                                  return editWorkTranslationRecordList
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
                                                            textAlign:
                                                                TextAlign.start,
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
                                                        ),
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  -1.0, 0.0),
                                                          child: Container(
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                1.0,
                                                            height: 50.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            child: Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      -1.0,
                                                                      0.0),
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            12.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                child:
                                                                    AuthUserStreamWidget(
                                                                  builder:
                                                                      (context) =>
                                                                          FlutterFlowRadioButton(
                                                                    options: [
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'n8r2wwhf' /* Full Time */,
                                                                      ),
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'euq56e7d' /* Part Time */,
                                                                      )
                                                                    ].toList(),
                                                                    onChanged: (val) =>
                                                                        safeSetState(
                                                                            () {}),
                                                                    controller: _model
                                                                        .employementTypeValueController ??= FormFieldController<
                                                                            String>(
                                                                        currentUserDocument!
                                                                            .workingStatus
                                                                            .employmentType),
                                                                    optionHeight:
                                                                        32.0,
                                                                    textStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontStyle,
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
                                                                    selectedTextStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                    buttonPosition:
                                                                        RadioButtonPosition
                                                                            .left,
                                                                    direction: Axis
                                                                        .horizontal,
                                                                    radioButtonColor:
                                                                        Color(
                                                                            0xFFFF4C9F),
                                                                    inactiveRadioButtonColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .secondaryText,
                                                                    toggleable:
                                                                        false,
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
                                                          ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 8.0)),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                0.0, 8.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getVariableText(
                                                            enText: () {
                                                              if (editWorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .sectionTypeTitle
                                                                      .en !=
                                                                  '') {
                                                                return editWorkTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .sectionTypeTitle
                                                                    .en;
                                                              } else if (editWorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .sectionTypeTitle
                                                                      .en !=
                                                                  '') {
                                                                return editWorkTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .sectionTypeTitle
                                                                    .en;
                                                              } else {
                                                                return editWorkTranslationRecordList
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
                                                              if (editWorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .sectionTypeTitle
                                                                      .ar !=
                                                                  '') {
                                                                return editWorkTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .sectionTypeTitle
                                                                    .ar;
                                                              } else if (editWorkTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .sectionTypeTitle
                                                                      .ar !=
                                                                  '') {
                                                                return editWorkTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .sectionTypeTitle
                                                                    .ar;
                                                              } else {
                                                                return editWorkTranslationRecordList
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
                                                        AuthUserStreamWidget(
                                                          builder: (context) =>
                                                              FlutterFlowDropDown<
                                                                  String>(
                                                            controller: _model
                                                                    .noticeValueController ??=
                                                                FormFieldController<
                                                                    String>(
                                                              _model.noticeValue ??=
                                                                  () {
                                                                if (currentUserDocument
                                                                        ?.workingStatus
                                                                        .noticePeriod ==
                                                                    0) {
                                                                  return 'Immediate';
                                                                } else if (currentUserDocument
                                                                        ?.workingStatus
                                                                        .noticePeriod ==
                                                                    15) {
                                                                  return '15 Days';
                                                                } else if (currentUserDocument
                                                                        ?.workingStatus
                                                                        .noticePeriod ==
                                                                    30) {
                                                                  return '30 Days';
                                                                } else if (currentUserDocument
                                                                        ?.workingStatus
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
                                                                'djggaqma' /* Immediate */,
                                                              ),
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'sluf83nd' /* 15 Days */,
                                                              ),
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                '2nmshi2c' /* 30 Days */,
                                                              ),
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'w8hwmqkx' /* 60 Days */,
                                                              ),
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'f33d2i98' /* 90 Days */,
                                                              )
                                                            ],
                                                            onChanged: (val) =>
                                                                safeSetState(() =>
                                                                    _model.noticeValue =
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
                                                              '2job7kzt' /* Select... */,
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
                                                            elevation: 0.0,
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
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 8.0)),
                                                    ),
                                                  ),
                                                ].divide(
                                                    SizedBox(height: 16.0)),
                                              ),
                                            ),
                                            Divider(
                                              thickness: 1.0,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 1.0),
                                              child: Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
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
                                                      BorderRadius.circular(
                                                          8.0),
                                                  border: Border.all(
                                                    color: Color(0xFF375DFB),
                                                  ),
                                                ),
                                                alignment: AlignmentDirectional(
                                                    0.0, 0.0),
                                                child: FFButtonWidget(
                                                  onPressed: () async {
                                                    if (_model.formKey
                                                                .currentState ==
                                                            null ||
                                                        !_model.formKey
                                                            .currentState!
                                                            .validate()) {
                                                      return;
                                                    }
                                                    if (_model
                                                            .careerDomainsListValue ==
                                                        null) {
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
                                                                    'Select type of Employment',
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
                                                                    'Choose Notice period days',
                                                                arText:
                                                                    'اختر أيام فترة الإشعار',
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
                                                                  child: Text(
                                                                      'Ok'),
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
                                                                  child: Text(
                                                                      'Ok'),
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
                                                          workingStatus:
                                                              createWorkingStatusStruct(
                                                            totalExperience: double
                                                                .tryParse(_model
                                                                    .totalExperinceTextController
                                                                    .text),
                                                            ctc: double
                                                                .tryParse(_model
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
                                                            noticeStatus: _model
                                                                        .noticeValue ==
                                                                    'Immediate'
                                                                ? false
                                                                : true,
                                                            careerDomains: _model
                                                                .careerDomainsListValue,
                                                            employmentType: _model
                                                                .employementTypeValue,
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
                                                      ScaffoldMessenger.of(
                                                              context)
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
                                                            style: FlutterFlowTheme
                                                                    .of(context)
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
                                                              milliseconds:
                                                                  4000),
                                                          backgroundColor:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .primary,
                                                        ),
                                                      );
                                                    }

                                                    context.goNamed(
                                                        ProfileWidget
                                                            .routeName);
                                                  },
                                                  text: FFLocalizations.of(
                                                          context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (editWorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionSubType
                                                              .en !=
                                                          '') {
                                                        return editWorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionSubType
                                                            .en;
                                                      } else if (editWorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionSubType
                                                              .en !=
                                                          '') {
                                                        return editWorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionSubType
                                                            .en;
                                                      } else {
                                                        return editWorkTranslationRecordList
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
                                                      if (editWorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionSubType
                                                              .ar !=
                                                          '') {
                                                        return editWorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionSubType
                                                            .ar;
                                                      } else if (editWorkTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionSubType
                                                              .ar !=
                                                          '') {
                                                        return editWorkTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionSubType
                                                            .ar;
                                                      } else {
                                                        return editWorkTranslationRecordList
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
                                                  options: FFButtonOptions(
                                                    width: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        1.0,
                                                    height: 50.0,
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(24.0, 0.0,
                                                                24.0, 0.0),
                                                    iconPadding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                0.0, 0.0),
                                                    color: Color(0x00202178),
                                                    textStyle: FlutterFlowTheme
                                                            .of(context)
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
                                                        BorderRadius.circular(
                                                            8.0),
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
                            );
                          },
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
