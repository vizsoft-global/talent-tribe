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
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'edit_languages_model.dart';
export 'edit_languages_model.dart';

class EditLanguagesWidget extends StatefulWidget {
  const EditLanguagesWidget({super.key});

  static String routeName = 'Edit-Languages';
  static String routePath = '/edit-language';

  @override
  State<EditLanguagesWidget> createState() => _EditLanguagesWidgetState();
}

class _EditLanguagesWidgetState extends State<EditLanguagesWidget> {
  late EditLanguagesModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EditLanguagesModel());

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
          isEqualTo: 'editlanguages',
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
        List<TranslationRecord> editLanguagesTranslationRecordList =
            snapshot.data!;

        return Title(
            title: 'Edit-Languages',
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
                                      if (editLanguagesTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .sectionType
                                              .en !=
                                          '') {
                                        return editLanguagesTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .sectionType
                                            .en;
                                      } else if (editLanguagesTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .sectionType
                                              .en !=
                                          '') {
                                        return editLanguagesTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .sectionType
                                            .en;
                                      } else {
                                        return editLanguagesTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContent
                                            .sectionType;
                                      }
                                    }(),
                                    arText: () {
                                      if (editLanguagesTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .sectionType
                                              .ar !=
                                          '') {
                                        return editLanguagesTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .sectionType
                                            .ar;
                                      } else if (editLanguagesTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .sectionType
                                              .ar !=
                                          '') {
                                        return editLanguagesTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .sectionType
                                            .ar;
                                      } else {
                                        return editLanguagesTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContent
                                            .sectionType;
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
                                Form(
                                  key: _model.formKey,
                                  autovalidateMode: AutovalidateMode.disabled,
                                  child: Padding(
                                    padding:
                                        EdgeInsets.all(valueOrDefault<double>(
                                      MediaQuery.sizeOf(context).width <
                                              kBreakpointMedium
                                          ? 24.0
                                          : 48.0,
                                      0.0,
                                    )),
                                    child: SingleChildScrollView(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.all(16.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            -1.0, 0.0),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  4.0),
                                                      child: Builder(
                                                        builder: (context) {
                                                          final selectedLanguage =
                                                              FFAppState()
                                                                  .UserCreation
                                                                  .langauges
                                                                  .toList();

                                                          return Wrap(
                                                            spacing: 16.0,
                                                            runSpacing: 16.0,
                                                            alignment:
                                                                WrapAlignment
                                                                    .start,
                                                            crossAxisAlignment:
                                                                WrapCrossAlignment
                                                                    .start,
                                                            direction:
                                                                Axis.horizontal,
                                                            runAlignment:
                                                                WrapAlignment
                                                                    .start,
                                                            verticalDirection:
                                                                VerticalDirection
                                                                    .down,
                                                            clipBehavior:
                                                                Clip.none,
                                                            children: List.generate(
                                                                selectedLanguage
                                                                    .length,
                                                                (selectedLanguageIndex) {
                                                              final selectedLanguageItem =
                                                                  selectedLanguage[
                                                                      selectedLanguageIndex];
                                                              return Stack(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        1.0,
                                                                        0.0),
                                                                children: [
                                                                  Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Text(
                                                                        selectedLanguageItem
                                                                            .name,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).primaryText,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                      Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        children:
                                                                            [
                                                                          FFButtonWidget(
                                                                            onPressed:
                                                                                () async {
                                                                              if (selectedLanguageItem.read == true) {
                                                                                FFAppState().updateUserCreationStruct(
                                                                                  (e) => e
                                                                                    ..updateLangauges(
                                                                                      (e) => ((e) => e..read = false)(e[selectedLanguageIndex]),
                                                                                    ),
                                                                                );
                                                                                safeSetState(() {});
                                                                              } else {
                                                                                FFAppState().updateUserCreationStruct(
                                                                                  (e) => e
                                                                                    ..updateLangauges(
                                                                                      (e) => ((e) => e..read = true)(e[selectedLanguageIndex]),
                                                                                    ),
                                                                                );
                                                                                safeSetState(() {});
                                                                              }
                                                                            },
                                                                            text:
                                                                                FFLocalizations.of(context).getVariableText(
                                                                              enText: () {
                                                                                if (editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionSubType.en != '') {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionSubType.en;
                                                                                } else if (editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionSubType.en != '') {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionSubType.en;
                                                                                } else {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.sectionSubType;
                                                                                }
                                                                              }(),
                                                                              arText: () {
                                                                                if (editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionSubType.ar != '') {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionSubType.ar;
                                                                                } else if (editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionSubType.ar != '') {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionSubType.ar;
                                                                                } else {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.sectionSubType;
                                                                                }
                                                                              }(),
                                                                            ),
                                                                            options:
                                                                                FFButtonOptions(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                                                                              iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                              color: selectedLanguageItem.read == true ? FlutterFlowTheme.of(context).tertiary : FlutterFlowTheme.of(context).alternate,
                                                                              textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                    ),
                                                                                    color: selectedLanguageItem.read == true ? FlutterFlowTheme.of(context).secondaryBackground : FlutterFlowTheme.of(context).primaryText,
                                                                                    fontSize: 10.0,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                  ),
                                                                              elevation: 0.0,
                                                                              borderSide: BorderSide(
                                                                                color: Colors.transparent,
                                                                                width: 1.0,
                                                                              ),
                                                                              borderRadius: BorderRadius.circular(100.0),
                                                                            ),
                                                                          ),
                                                                          FFButtonWidget(
                                                                            onPressed:
                                                                                () async {
                                                                              if (selectedLanguageItem.write == true) {
                                                                                FFAppState().updateUserCreationStruct(
                                                                                  (e) => e
                                                                                    ..updateLangauges(
                                                                                      (e) => ((e) => e..write = false)(e[selectedLanguageIndex]),
                                                                                    ),
                                                                                );
                                                                                safeSetState(() {});
                                                                              } else {
                                                                                FFAppState().updateUserCreationStruct(
                                                                                  (e) => e
                                                                                    ..updateLangauges(
                                                                                      (e) => ((e) => e..write = true)(e[selectedLanguageIndex]),
                                                                                    ),
                                                                                );
                                                                                safeSetState(() {});
                                                                              }
                                                                            },
                                                                            text:
                                                                                FFLocalizations.of(context).getVariableText(
                                                                              enText: () {
                                                                                if (editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageTitle.en != '') {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageTitle.en;
                                                                                } else if (editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageTitle.en != '') {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageTitle.en;
                                                                                } else {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.pageTitle;
                                                                                }
                                                                              }(),
                                                                              arText: () {
                                                                                if (editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageTitle.ar != '') {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageTitle.ar;
                                                                                } else if (editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageTitle.ar != '') {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageTitle.ar;
                                                                                } else {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.pageTitle;
                                                                                }
                                                                              }(),
                                                                            ),
                                                                            options:
                                                                                FFButtonOptions(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                                                                              iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                              color: selectedLanguageItem.write == true ? FlutterFlowTheme.of(context).tertiary : FlutterFlowTheme.of(context).alternate,
                                                                              textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                    ),
                                                                                    color: selectedLanguageItem.write == true ? FlutterFlowTheme.of(context).secondaryBackground : FlutterFlowTheme.of(context).primaryText,
                                                                                    fontSize: 10.0,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                  ),
                                                                              elevation: 0.0,
                                                                              borderSide: BorderSide(
                                                                                color: Colors.transparent,
                                                                                width: 1.0,
                                                                              ),
                                                                              borderRadius: BorderRadius.circular(100.0),
                                                                            ),
                                                                          ),
                                                                          FFButtonWidget(
                                                                            onPressed:
                                                                                () async {
                                                                              if (selectedLanguageItem.speak == true) {
                                                                                FFAppState().updateUserCreationStruct(
                                                                                  (e) => e
                                                                                    ..updateLangauges(
                                                                                      (e) => ((e) => e..speak = false)(e[selectedLanguageIndex]),
                                                                                    ),
                                                                                );
                                                                                safeSetState(() {});
                                                                              } else {
                                                                                FFAppState().updateUserCreationStruct(
                                                                                  (e) => e
                                                                                    ..updateLangauges(
                                                                                      (e) => ((e) => e..speak = true)(e[selectedLanguageIndex]),
                                                                                    ),
                                                                                );
                                                                                safeSetState(() {});
                                                                              }
                                                                            },
                                                                            text:
                                                                                FFLocalizations.of(context).getVariableText(
                                                                              enText: () {
                                                                                if (editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageSubtitle.en != '') {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageSubtitle.en;
                                                                                } else if (editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageSubtitle.en != '') {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageSubtitle.en;
                                                                                } else {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.pageSubtitle;
                                                                                }
                                                                              }(),
                                                                              arText: () {
                                                                                if (editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageSubtitle.ar != '') {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageSubtitle.ar;
                                                                                } else if (editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageSubtitle.ar != '') {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageSubtitle.ar;
                                                                                } else {
                                                                                  return editLanguagesTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.pageSubtitle;
                                                                                }
                                                                              }(),
                                                                            ),
                                                                            options:
                                                                                FFButtonOptions(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                                                                              iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                              color: selectedLanguageItem.speak == true ? FlutterFlowTheme.of(context).tertiary : FlutterFlowTheme.of(context).alternate,
                                                                              textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                    ),
                                                                                    color: selectedLanguageItem.speak == true ? FlutterFlowTheme.of(context).secondaryBackground : FlutterFlowTheme.of(context).primaryText,
                                                                                    fontSize: 10.0,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                  ),
                                                                              elevation: 0.0,
                                                                              borderSide: BorderSide(
                                                                                color: Colors.transparent,
                                                                                width: 1.0,
                                                                              ),
                                                                              borderRadius: BorderRadius.circular(100.0),
                                                                            ),
                                                                          ),
                                                                        ].divide(SizedBox(width: 8.0)),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        height:
                                                                            8.0)),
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
                                                                      FFAppState()
                                                                          .updateUserCreationStruct(
                                                                        (e) => e
                                                                          ..updateLangauges(
                                                                            (e) =>
                                                                                e.removeAt(selectedLanguageIndex),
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
                                                                    },
                                                                    child: Icon(
                                                                      FFIcons
                                                                          .kvector15,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      size:
                                                                          18.0,
                                                                    ),
                                                                  ),
                                                                ],
                                                              );
                                                            }),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                  FlutterFlowDropDown<String>(
                                                    controller: _model
                                                            .dropdownValueController ??=
                                                        FormFieldController<
                                                            String>(null),
                                                    options: stackSettingRecord!
                                                        .siteData.languageList,
                                                    onChanged: (val) async {
                                                      safeSetState(() => _model
                                                          .dropdownValue = val);
                                                      _model.count =
                                                          FFAppState()
                                                              .UserCreation
                                                              .langauges
                                                              .length;
                                                      while (
                                                          _model.count! > 0) {
                                                        if (FFAppState()
                                                                .UserCreation
                                                                .langauges
                                                                .elementAtOrNull(
                                                                    (_model.count!) -
                                                                        1)
                                                                ?.name ==
                                                            _model
                                                                .dropdownValue) {
                                                          return;
                                                        }
                                                        _model.count =
                                                            (_model.count!) - 1;
                                                      }
                                                      FFAppState()
                                                          .updateUserCreationStruct(
                                                        (e) => e
                                                          ..updateLangauges(
                                                            (e) => e.add(
                                                                LanguageStruct(
                                                              status:
                                                                  'Published',
                                                              createdAt:
                                                                  getCurrentTimestamp,
                                                              name: _model
                                                                  .dropdownValue,
                                                              read: true,
                                                              write: true,
                                                              speak: true,
                                                            )),
                                                          ),
                                                      );

                                                      context.goNamed(
                                                          EditLanguagesWidget
                                                              .routeName);
                                                    },
                                                    width: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        1.0,
                                                    height: 48.0,
                                                    searchHintTextStyle:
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
                                                    searchTextStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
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
                                                    textStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                          lineHeight: 1.0,
                                                        ),
                                                    hintText:
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                      'dhvn3hsu' /* Select Languages */,
                                                    ),
                                                    searchHintText:
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                      'twr4h4mo' /* Search */,
                                                    ),
                                                    searchCursorColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primary,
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
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .alternate,
                                                    borderWidth: 0.0,
                                                    borderRadius: 8.0,
                                                    margin:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(16.0, 4.0,
                                                                16.0, 4.0),
                                                    hidesUnderline: true,
                                                    isOverButton: false,
                                                    isSearchable: true,
                                                    isMultiSelect: false,
                                                  ),
                                                ].divide(
                                                    SizedBox(height: 16.0)),
                                              ),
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
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: FFButtonWidget(
                                                onPressed: () async {
                                                  if (loggedIn == true) {
                                                    await currentUserReference!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'Langauge':
                                                              getLanguageListFirestoreData(
                                                            FFAppState()
                                                                .UserCreation
                                                                .langauges,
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
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getVariableText(
                                                  enText: () {
                                                    if (editLanguagesTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .en !=
                                                        '') {
                                                      return editLanguagesTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .sectionTypeTitle
                                                          .en;
                                                    } else if (editLanguagesTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .en !=
                                                        '') {
                                                      return editLanguagesTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .sectionTypeTitle
                                                          .en;
                                                    } else {
                                                      return editLanguagesTranslationRecordList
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
                                                    if (editLanguagesTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .ar !=
                                                        '') {
                                                      return editLanguagesTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .sectionTypeTitle
                                                          .ar;
                                                    } else if (editLanguagesTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .ar !=
                                                        '') {
                                                      return editLanguagesTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .sectionTypeTitle
                                                          .ar;
                                                    } else {
                                                      return editLanguagesTranslationRecordList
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
                                                  color: Color(0x00202178),
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        font: GoogleFonts.inter(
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
                                        ].divide(SizedBox(height: 24.0)),
                                      ),
                                    ),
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
