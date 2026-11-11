import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'edit_education_comp_model.dart';
export 'edit_education_comp_model.dart';

class EditEducationCompWidget extends StatefulWidget {
  const EditEducationCompWidget({
    super.key,
    required this.index,
    required this.particulrEducation,
    required this.educationList,
  });

  final int? index;
  final EducationStruct? particulrEducation;
  final List<EducationStruct>? educationList;

  @override
  State<EditEducationCompWidget> createState() =>
      _EditEducationCompWidgetState();
}

class _EditEducationCompWidgetState extends State<EditEducationCompWidget> {
  late EditEducationCompModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EditEducationCompModel());

    _model.universityTextController ??=
        TextEditingController(text: widget.particulrEducation?.instituteName);
    _model.universityFocusNode ??= FocusNode();

    _model.courseTextController ??=
        TextEditingController(text: widget.particulrEducation?.course);
    _model.courseFocusNode ??= FocusNode();

    _model.percentageTextController ??= TextEditingController(
        text: widget.particulrEducation?.cGPAPercentage.toString());
    _model.percentageFocusNode ??= FocusNode();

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

    return StreamBuilder<List<TranslationRecord>>(
      stream: queryTranslationRecord(
        queryBuilder: (translationRecord) => translationRecord.where(
          'name',
          isEqualTo: 'editeducationcomp',
        ),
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
        List<TranslationRecord> containerTranslationRecordList = snapshot.data!;

        return Container(
          width: MediaQuery.sizeOf(context).width * 1.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).primaryBackground,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Form(
            key: _model.formKey,
            autovalidateMode: AutovalidateMode.disabled,
            child: Padding(
              padding: EdgeInsets.all(valueOrDefault<double>(
                MediaQuery.sizeOf(context).width < kBreakpointMedium
                    ? 16.0
                    : 24.0,
                0.0,
              )),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(1.0, -1.0),
                      child: FlutterFlowIconButton(
                        borderColor: FlutterFlowTheme.of(context).alternate,
                        borderRadius: 100.0,
                        buttonSize: 40.0,
                        fillColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                        icon: Icon(
                          Icons.close_rounded,
                          color: FlutterFlowTheme.of(context).primaryText,
                          size: 24.0,
                        ),
                        onPressed: () async {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(0.0, -1.0),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 24.0),
                        child: Text(
                          valueOrDefault<String>(
                            FFLocalizations.of(context).getVariableText(
                              enText: () {
                                if (containerTranslationRecordList
                                        .where((e) => e.type == 'Header')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContentCustom
                                        .pageTitle
                                        .en !=
                                    '') {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentCustom
                                      .pageTitle
                                      .en;
                                } else if (containerTranslationRecordList
                                        .where((e) => e.type == 'Header')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContentAuto
                                        .pageTitle
                                        .en !=
                                    '') {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentAuto
                                      .pageTitle
                                      .en;
                                } else {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContent
                                      .pageTitle;
                                }
                              }(),
                              arText: () {
                                if (containerTranslationRecordList
                                        .where((e) => e.type == 'Header')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContentCustom
                                        .pageTitle
                                        .ar !=
                                    '') {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentCustom
                                      .pageTitle
                                      .ar;
                                } else if (containerTranslationRecordList
                                        .where((e) => e.type == 'Header')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContentAuto
                                        .pageTitle
                                        .ar !=
                                    '') {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentAuto
                                      .pageTitle
                                      .ar;
                                } else {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContent
                                      .pageTitle;
                                }
                              }(),
                            ),
                            'Edit Education',
                          ),
                          textAlign: TextAlign.center,
                          style: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .override(
                                font: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).tertiary,
                                fontSize: 18.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineSmall
                                    .fontStyle,
                              ),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Align(
                            alignment: AlignmentDirectional(-1.0, -1.0),
                            child: RichText(
                              textScaler: MediaQuery.of(context).textScaler,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: valueOrDefault<String>(
                                      FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (containerTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageSubtitle
                                                  .en !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageSubtitle
                                                .en;
                                          } else if (containerTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageSubtitle
                                                  .en !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageSubtitle
                                                .en;
                                          } else {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageSubtitle;
                                          }
                                        }(),
                                        arText: () {
                                          if (containerTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageSubtitle
                                                  .ar !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageSubtitle
                                                .ar;
                                          } else if (containerTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageSubtitle
                                                  .ar !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageSubtitle
                                                .ar;
                                          } else {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageSubtitle;
                                          }
                                        }(),
                                      ),
                                      'University',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontStyle,
                                        ),
                                  ),
                                  TextSpan(
                                    text: FFLocalizations.of(context).getText(
                                      'xvsmdz7c' /*  * */,
                                    ),
                                    style: TextStyle(
                                      color: FlutterFlowTheme.of(context).error,
                                      fontSize: 12.0,
                                    ),
                                  )
                                ],
                                style: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                    ),
                              ),
                            ),
                          ),
                          Container(
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            child: TextFormField(
                              controller: _model.universityTextController,
                              focusNode: _model.universityFocusNode,
                              autofocus: false,
                              obscureText: false,
                              decoration: InputDecoration(
                                labelStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                hintStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: FlutterFlowTheme.of(context).primary,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: FlutterFlowTheme.of(context).error,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: FlutterFlowTheme.of(context).error,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                filled: true,
                                fillColor: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                              ),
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
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              validator: _model
                                  .universityTextControllerValidator
                                  .asValidator(context),
                            ),
                          ),
                        ].divide(SizedBox(height: 8.0)),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(-1.0, -1.0),
                                  child: RichText(
                                    textScaler:
                                        MediaQuery.of(context).textScaler,
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: valueOrDefault<String>(
                                            FFLocalizations.of(context)
                                                .getVariableText(
                                              enText: () {
                                                if (containerTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .sectionTypeTitle
                                                        .en !=
                                                    '') {
                                                  return containerTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .sectionTypeTitle
                                                      .en;
                                                } else if (containerTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .sectionTypeTitle
                                                        .en !=
                                                    '') {
                                                  return containerTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .sectionTypeTitle
                                                      .en;
                                                } else {
                                                  return containerTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .sectionTypeTitle;
                                                }
                                              }(),
                                              arText: () {
                                                if (containerTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .sectionTypeTitle
                                                        .ar !=
                                                    '') {
                                                  return containerTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .sectionTypeTitle
                                                      .ar;
                                                } else if (containerTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .sectionTypeTitle
                                                        .ar !=
                                                    '') {
                                                  return containerTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .sectionTypeTitle
                                                      .ar;
                                                } else {
                                                  return containerTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .sectionTypeTitle;
                                                }
                                              }(),
                                            ),
                                            'Course',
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
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                        ),
                                        TextSpan(
                                          text: FFLocalizations.of(context)
                                              .getText(
                                            'm322gdvs' /*  * */,
                                          ),
                                          style: TextStyle(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            fontSize: 12.0,
                                          ),
                                        )
                                      ],
                                      style: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ),
                                Container(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  child: TextFormField(
                                    controller: _model.courseTextController,
                                    focusNode: _model.courseFocusNode,
                                    autofocus: false,
                                    obscureText: false,
                                    decoration: InputDecoration(
                                      isDense: false,
                                      labelStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                      hintStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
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
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: FlutterFlowTheme.of(context)
                                              .error,
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: FlutterFlowTheme.of(context)
                                              .error,
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      filled: true,
                                      fillColor: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                    ),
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
                                    validator: _model
                                        .courseTextControllerValidator
                                        .asValidator(context),
                                  ),
                                ),
                              ].divide(SizedBox(height: 8.0)),
                            ),
                          ),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(-1.0, -1.0),
                                  child: Text(
                                    valueOrDefault<String>(
                                      FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (containerTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionSubType
                                                  .en !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .sectionSubType
                                                .en;
                                          } else if (containerTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionSubType
                                                  .en !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .sectionSubType
                                                .en;
                                          } else {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageSubtitle;
                                          }
                                        }(),
                                        arText: () {
                                          if (containerTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionSubType
                                                  .ar !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .sectionSubType
                                                .ar;
                                          } else if (containerTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionSubType
                                                  .ar !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .sectionSubType
                                                .ar;
                                          } else {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .sectionSubType;
                                          }
                                        }(),
                                      ),
                                      'Course Type',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Container(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  decoration: BoxDecoration(),
                                  child: FlutterFlowDropDown<String>(
                                    controller:
                                        _model.courseTypeValueController ??=
                                            FormFieldController<String>(
                                      _model.courseTypeValue ??= widget
                                          .particulrEducation?.standardType,
                                    ),
                                    options: [
                                      FFLocalizations.of(context).getText(
                                        'klpoh8p2' /* Secondary Education */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'xfzg4x00' /* Diploma Level */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'zws62q92' /* Master Degree */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'reocdxwn' /* Doctorate */,
                                      )
                                    ],
                                    onChanged: (val) => safeSetState(
                                        () => _model.courseTypeValue = val),
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    height: 50.0,
                                    textStyle: FlutterFlowTheme.of(context)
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
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      '3qlnet99' /* Select here.. */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: Colors.transparent,
                                    borderWidth: 0.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        12.0, 0.0, 12.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                              ].divide(SizedBox(height: 8.0)),
                            ),
                          ),
                        ].divide(SizedBox(width: 16.0)),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(-1.0, -1.0),
                                  child: Text(
                                    valueOrDefault<String>(
                                      FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (containerTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageTitle
                                                  .en !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageTitle
                                                .en;
                                          } else if (containerTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageTitle
                                                  .en !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageTitle
                                                .en;
                                          } else {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageTitle;
                                          }
                                        }(),
                                        arText: () {
                                          if (containerTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageTitle
                                                  .ar !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageTitle
                                                .ar;
                                          } else if (containerTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageTitle
                                                  .ar !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageTitle
                                                .ar;
                                          } else {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageTitle;
                                          }
                                        }(),
                                      ),
                                      'Start Year',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Container(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      final _datePicked1Date =
                                          await showDatePicker(
                                        context: context,
                                        initialDate: (widget.particulrEducation
                                                ?.startDate ??
                                            DateTime.now()),
                                        firstDate: DateTime(1900),
                                        lastDate: (getCurrentTimestamp ??
                                            DateTime(2050)),
                                        builder: (context, child) {
                                          return wrapInMaterialDatePickerTheme(
                                            context,
                                            child!,
                                            headerBackgroundColor:
                                                FlutterFlowTheme.of(context)
                                                    .primary,
                                            headerForegroundColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                            headerTextStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineLarge
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineLarge
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 32.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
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
                                            iconSize: 24.0,
                                          );
                                        },
                                      );

                                      if (_datePicked1Date != null) {
                                        safeSetState(() {
                                          _model.datePicked1 = DateTime(
                                            _datePicked1Date.year,
                                            _datePicked1Date.month,
                                            _datePicked1Date.day,
                                          );
                                        });
                                      } else if (_model.datePicked1 != null) {
                                        safeSetState(() {
                                          _model.datePicked1 = widget
                                              .particulrEducation?.startDate;
                                        });
                                      }
                                    },
                                    text: () {
                                      if (dateTimeFormat(
                                            "M/y",
                                            widget
                                                .particulrEducation?.startDate,
                                            locale: FFLocalizations.of(context)
                                                .languageCode,
                                          ) ==
                                          '1/1800') {
                                        return '-/-';
                                      } else if (widget
                                              .particulrEducation?.startDate !=
                                          null) {
                                        return dateTimeFormat(
                                          "M/y",
                                          widget
                                              .particulrEducation!.startDate!,
                                          locale: FFLocalizations.of(context)
                                              .languageCode,
                                        );
                                      } else {
                                        return dateTimeFormat(
                                          "M/y",
                                          _model.datePicked1,
                                          locale: FFLocalizations.of(context)
                                              .languageCode,
                                        );
                                      }
                                    }(),
                                    options: FFButtonOptions(
                                      height: 50.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          24.0, 0.0, 24.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                      elevation: 0.0,
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(height: 8.0)),
                            ),
                          ),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(-1.0, -1.0),
                                  child: Text(
                                    valueOrDefault<String>(
                                      FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (containerTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageSubtitle
                                                  .en !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageSubtitle
                                                .en;
                                          } else if (containerTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageSubtitle
                                                  .en !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageSubtitle
                                                .en;
                                          } else {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageSubtitle;
                                          }
                                        }(),
                                        arText: () {
                                          if (containerTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageSubtitle
                                                  .ar !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageSubtitle
                                                .ar;
                                          } else if (containerTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageSubtitle
                                                  .ar !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageSubtitle
                                                .ar;
                                          } else {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageSubtitle;
                                          }
                                        }(),
                                      ),
                                      'Passed Out Year',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Container(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      final _datePicked2Date =
                                          await showDatePicker(
                                        context: context,
                                        initialDate: (widget
                                                .particulrEducation?.endDate ??
                                            DateTime.now()),
                                        firstDate: DateTime(1900),
                                        lastDate: (getCurrentTimestamp ??
                                            DateTime(2050)),
                                        builder: (context, child) {
                                          return wrapInMaterialDatePickerTheme(
                                            context,
                                            child!,
                                            headerBackgroundColor:
                                                FlutterFlowTheme.of(context)
                                                    .primary,
                                            headerForegroundColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                            headerTextStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineLarge
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineLarge
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 32.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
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
                                            iconSize: 24.0,
                                          );
                                        },
                                      );

                                      if (_datePicked2Date != null) {
                                        safeSetState(() {
                                          _model.datePicked2 = DateTime(
                                            _datePicked2Date.year,
                                            _datePicked2Date.month,
                                            _datePicked2Date.day,
                                          );
                                        });
                                      } else if (_model.datePicked2 != null) {
                                        safeSetState(() {
                                          _model.datePicked2 = widget
                                              .particulrEducation?.endDate;
                                        });
                                      }
                                    },
                                    text: _model.datePicked2 == null
                                        ? dateTimeFormat(
                                            "M/y",
                                            widget
                                                .particulrEducation!.endDate!,
                                            locale: FFLocalizations.of(context)
                                                .languageCode,
                                          )
                                        : dateTimeFormat(
                                            "M/y",
                                            _model.datePicked2,
                                            locale: FFLocalizations.of(context)
                                                .languageCode,
                                          ),
                                    options: FFButtonOptions(
                                      height: 50.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          24.0, 0.0, 24.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                      elevation: 0.0,
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(height: 8.0)),
                            ),
                          ),
                        ].divide(SizedBox(width: 16.0)),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment: AlignmentDirectional(-1.0, -1.0),
                            child: RichText(
                              textScaler: MediaQuery.of(context).textScaler,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: valueOrDefault<String>(
                                      FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (containerTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageDescription
                                                  .en !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageDescription
                                                .en;
                                          } else if (containerTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageDescription
                                                  .en !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageDescription
                                                .en;
                                          } else {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageDescription;
                                          }
                                        }(),
                                        arText: () {
                                          if (containerTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageDescription
                                                  .ar !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageDescription
                                                .ar;
                                          } else if (containerTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageDescription
                                                  .ar !=
                                              '') {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageDescription
                                                .ar;
                                          } else {
                                            return containerTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageDescription;
                                          }
                                        }(),
                                      ),
                                      'Percentage/CGPA',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontStyle,
                                        ),
                                  ),
                                  TextSpan(
                                    text: FFLocalizations.of(context).getText(
                                      'gqaru7m8' /*  * */,
                                    ),
                                    style: TextStyle(
                                      color: FlutterFlowTheme.of(context).error,
                                      fontSize: 12.0,
                                    ),
                                  )
                                ],
                                style: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                    ),
                              ),
                            ),
                          ),
                          TextFormField(
                            controller: _model.percentageTextController,
                            focusNode: _model.percentageFocusNode,
                            autofocus: false,
                            textInputAction: TextInputAction.next,
                            obscureText: false,
                            decoration: InputDecoration(
                              labelStyle: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                              hintStyle: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0x00000000),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).primary,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).error,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).error,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              filled: true,
                              fillColor: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                            ),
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
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                            maxLength: 3,
                            maxLengthEnforcement: MaxLengthEnforcement.enforced,
                            buildCounter: (context,
                                    {required currentLength,
                                    required isFocused,
                                    maxLength}) =>
                                null,
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true),
                            validator: _model.percentageTextControllerValidator
                                .asValidator(context),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                  RegExp('^[1-9]\\d{0,3}\$'))
                            ],
                          ),
                        ].divide(SizedBox(height: 8.0)),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF202178), Color(0xFF2426A3)],
                          stops: [0.3, 0.7],
                          begin: AlignmentDirectional(1.0, 0.0),
                          end: AlignmentDirectional(-1.0, 0),
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                        border: Border.all(
                          color: Color(0xFF375DFB),
                        ),
                      ),
                      child: FFButtonWidget(
                        onPressed: () async {
                          if (_model.formKey.currentState == null ||
                              !_model.formKey.currentState!.validate()) {
                            return;
                          }
                          if (_model.courseTypeValue == null) {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Course Type  is required*'),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(alertDialogContext),
                                        child: Text('Ok'),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                            return;
                          }
                          FFAppState().updateUserCreationStruct(
                            (e) => e
                              ..updateEducation(
                                (e) => ((e) => e
                                  ..course = _model.courseTextController.text
                                  ..instituteName =
                                      _model.universityTextController.text
                                  ..cGPAPercentage = double.tryParse(
                                      _model.percentageTextController.text)
                                  ..startDate = _model.datePicked1 != null
                                      ? _model.datePicked1
                                      : widget.particulrEducation?.startDate
                                  ..endDate = _model.datePicked2 != null
                                      ? _model.datePicked2
                                      : widget.particulrEducation
                                          ?.endDate)(e[widget.index!]),
                              ),
                          );

                          await currentUserReference!.update({
                            ...mapToFirestore(
                              {
                                'Education': getEducationListFirestoreData(
                                  FFAppState().UserCreation.education,
                                ),
                              },
                            ),
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                FFLocalizations.of(context).getVariableText(
                                  enText: 'Updated successfully.',
                                  arText: 'تم التحديث بنجاح.',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                              ),
                              duration: Duration(milliseconds: 4000),
                              backgroundColor:
                                  FlutterFlowTheme.of(context).primary,
                            ),
                          );
                          Navigator.pop(context);
                        },
                        text: valueOrDefault<String>(
                          FFLocalizations.of(context).getVariableText(
                            enText: () {
                              if (containerTranslationRecordList
                                      .where((e) => e.type == 'Footer')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentCustom
                                      .pageTitle
                                      .en !=
                                  '') {
                                return containerTranslationRecordList
                                    .where((e) => e.type == 'Footer')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentCustom
                                    .pageTitle
                                    .en;
                              } else if (containerTranslationRecordList
                                      .where((e) => e.type == 'Footer')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentAuto
                                      .pageTitle
                                      .en !=
                                  '') {
                                return containerTranslationRecordList
                                    .where((e) => e.type == 'Footer')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentAuto
                                    .pageTitle
                                    .en;
                              } else {
                                return containerTranslationRecordList
                                    .where((e) => e.type == 'Footer')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContent
                                    .pageTitle;
                              }
                            }(),
                            arText: () {
                              if (containerTranslationRecordList
                                      .where((e) => e.type == 'Footer')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentCustom
                                      .pageTitle
                                      .ar !=
                                  '') {
                                return containerTranslationRecordList
                                    .where((e) => e.type == 'Footer')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentCustom
                                    .pageTitle
                                    .ar;
                              } else if (containerTranslationRecordList
                                      .where((e) => e.type == 'Footer')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentAuto
                                      .pageTitle
                                      .ar !=
                                  '') {
                                return containerTranslationRecordList
                                    .where((e) => e.type == 'Footer')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentAuto
                                    .pageTitle
                                    .ar;
                              } else {
                                return containerTranslationRecordList
                                    .where((e) => e.type == 'Footer')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContent
                                    .pageTitle;
                              }
                            }(),
                          ),
                          'Update',
                        ),
                        options: FFButtonOptions(
                          width: MediaQuery.sizeOf(context).width * 1.0,
                          height: 50.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              24.0, 0.0, 24.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color: Colors.transparent,
                          textStyle:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          elevation: 0.0,
                          borderSide: BorderSide(
                            color: Colors.transparent,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                    ),
                  ].divide(SizedBox(height: 16.0)),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
