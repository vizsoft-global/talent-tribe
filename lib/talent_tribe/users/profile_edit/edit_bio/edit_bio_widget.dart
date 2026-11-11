import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'edit_bio_model.dart';
export 'edit_bio_model.dart';

class EditBioWidget extends StatefulWidget {
  const EditBioWidget({super.key});

  static String routeName = 'Edit-Bio';
  static String routePath = '/edit-bio';

  @override
  State<EditBioWidget> createState() => _EditBioWidgetState();
}

class _EditBioWidgetState extends State<EditBioWidget> {
  late EditBioModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EditBioModel());

    _model.textController ??= TextEditingController(
        text: valueOrDefault<String>(
      FFAppState().UserCreation.personal.bio,
      'ProfessionalSummary',
    ));
    _model.textFieldFocusNode ??= FocusNode();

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
          isEqualTo: 'editbio',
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
        List<TranslationRecord> editBioTranslationRecordList = snapshot.data!;

        return Title(
            title: 'Edit-Bio',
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
                                      if (editBioTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .en !=
                                          '') {
                                        return editBioTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageTitle
                                            .en;
                                      } else if (editBioTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .en !=
                                          '') {
                                        return editBioTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageTitle
                                            .en;
                                      } else {
                                        return editBioTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContent
                                            .pageTitle;
                                      }
                                    }(),
                                    arText: () {
                                      if (editBioTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .ar !=
                                          '') {
                                        return editBioTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageTitle
                                            .ar;
                                      } else if (editBioTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .ar !=
                                          '') {
                                        return editBioTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageTitle
                                            .ar;
                                      } else {
                                        return editBioTranslationRecordList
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
                            Padding(
                              padding: EdgeInsets.all(valueOrDefault<double>(
                                MediaQuery.sizeOf(context).width <
                                        kBreakpointMedium
                                    ? 24.0
                                    : 48.0,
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
                                      autovalidateMode:
                                          AutovalidateMode.disabled,
                                      child: Container(
                                        decoration: BoxDecoration(),
                                        child: TextFormField(
                                          controller: _model.textController,
                                          focusNode: _model.textFieldFocusNode,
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
                                            hintText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              '95ye1bpa' /* Describe yourself */,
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
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .alternate,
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
                                                  fontWeight: FontWeight.normal,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                fontSize: 13.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                                lineHeight: 1.5,
                                              ),
                                          maxLines: null,
                                          validator: _model
                                              .textControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(0.0, -1.0),
                                      child: Text(
                                        FFLocalizations.of(context)
                                            .getVariableText(
                                          enText: () {
                                            if (editBioTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageDescription
                                                    .en !=
                                                '') {
                                              return editBioTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageDescription
                                                  .en;
                                            } else if (editBioTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageDescription
                                                    .en !=
                                                '') {
                                              return editBioTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageDescription
                                                  .en;
                                            } else {
                                              return editBioTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContent
                                                  .pageDescription;
                                            }
                                          }(),
                                          arText: () {
                                            if (editBioTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageDescription
                                                    .ar !=
                                                '') {
                                              return editBioTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageDescription
                                                  .ar;
                                            } else if (editBioTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageDescription
                                                    .ar !=
                                                '') {
                                              return editBioTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageDescription
                                                  .ar;
                                            } else {
                                              return editBioTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContent
                                                  .pageDescription;
                                            }
                                          }(),
                                        ),
                                        textAlign: TextAlign.center,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              fontSize: 12.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                              lineHeight: 1.5,
                                            ),
                                      ),
                                    ),
                                    Align(
                                      alignment: AlignmentDirectional(0.0, 1.0),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 24.0, 0.0, 0.0),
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
                                              if (_model.formKey.currentState ==
                                                      null ||
                                                  !_model.formKey.currentState!
                                                      .validate()) {
                                                return;
                                              }
                                              if (loggedIn == true) {
                                                await currentUserReference!
                                                    .update(
                                                        createUsersRecordData(
                                                  personal:
                                                      createPersonalStruct(
                                                    bio: _model
                                                        .textController.text,
                                                    clearUnsetFields: false,
                                                  ),
                                                ));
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
                                                if (editBioTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageSubtitle
                                                        .en !=
                                                    '') {
                                                  return editBioTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageSubtitle
                                                      .en;
                                                } else if (editBioTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageSubtitle
                                                        .en !=
                                                    '') {
                                                  return editBioTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageSubtitle
                                                      .en;
                                                } else {
                                                  return editBioTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageSubtitle;
                                                }
                                              }(),
                                              arText: () {
                                                if (editBioTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageSubtitle
                                                        .ar !=
                                                    '') {
                                                  return editBioTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageSubtitle
                                                      .ar;
                                                } else if (editBioTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageSubtitle
                                                        .ar !=
                                                    '') {
                                                  return editBioTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageSubtitle
                                                      .ar;
                                                } else {
                                                  return editBioTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageSubtitle;
                                                }
                                              }(),
                                            ),
                                            options: FFButtonOptions(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              height: 50.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      24.0, 0.0, 24.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: Color(0x00202178),
                                              textStyle:
                                                  FlutterFlowTheme.of(context)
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
                                                  BorderRadius.circular(8.0),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ].divide(SizedBox(height: 16.0)),
                                ),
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
