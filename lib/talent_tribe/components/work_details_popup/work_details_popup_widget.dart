import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/talent_tribe/components/blank_loading/blank_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'work_details_popup_model.dart';
export 'work_details_popup_model.dart';

class WorkDetailsPopupWidget extends StatefulWidget {
  const WorkDetailsPopupWidget({super.key});

  @override
  State<WorkDetailsPopupWidget> createState() => _WorkDetailsPopupWidgetState();
}

class _WorkDetailsPopupWidgetState extends State<WorkDetailsPopupWidget> {
  late WorkDetailsPopupModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WorkDetailsPopupModel());

    _model.textController1 ??= TextEditingController();
    _model.textFieldFocusNode1 ??= FocusNode();

    _model.textController2 ??= TextEditingController();
    _model.textFieldFocusNode2 ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<TranslationRecord>>(
      stream: queryTranslationRecord(
        queryBuilder: (translationRecord) => translationRecord.where(
          'name',
          isEqualTo: 'workdetailspopup',
        ),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Container(
            width: 0.0,
            height: 0.0,
            child: BlankLoadingWidget(),
          );
        }
        List<TranslationRecord> containerTranslationRecordList = snapshot.data!;

        return Container(
          width: 320.0,
          height: 200.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      valueOrDefault<String>(
                        FFLocalizations.of(context).getVariableText(
                          enText: () {
                            if (containerTranslationRecordList
                                    .where((e) => e.type == 'Content')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentCustom
                                    .pageTitle
                                    .en !=
                                '') {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContentCustom
                                  .pageTitle
                                  .en;
                            } else if (containerTranslationRecordList
                                    .where((e) => e.type == 'Content')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentAuto
                                    .pageTitle
                                    .en !=
                                '') {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContentAuto
                                  .pageTitle
                                  .en;
                            } else {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContent
                                  .pageTitle;
                            }
                          }(),
                          arText: () {
                            if (containerTranslationRecordList
                                    .where((e) => e.type == 'Content')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentCustom
                                    .pageTitle
                                    .ar !=
                                '') {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContentCustom
                                  .pageTitle
                                  .ar;
                            } else if (containerTranslationRecordList
                                    .where((e) => e.type == 'Content')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentAuto
                                    .pageTitle
                                    .ar !=
                                '') {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContentAuto
                                  .pageTitle
                                  .ar;
                            } else {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContent
                                  .pageTitle;
                            }
                          }(),
                        ),
                        'Total Experience  -',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                    Container(
                      width: 150.0,
                      child: TextFormField(
                        controller: _model.textController1,
                        focusNode: _model.textFieldFocusNode1,
                        autofocus: false,
                        obscureText: false,
                        decoration: InputDecoration(
                          isDense: true,
                          labelStyle:
                              FlutterFlowTheme.of(context).labelMedium.override(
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
                          hintText: FFLocalizations.of(context).getText(
                            'v06w6zce' /* Total Experience */,
                          ),
                          hintStyle:
                              FlutterFlowTheme.of(context).labelMedium.override(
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
                              color: FlutterFlowTheme.of(context).alternate,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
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
                          fillColor:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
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
                        cursorColor: FlutterFlowTheme.of(context).primaryText,
                        validator: _model.textController1Validator
                            .asValidator(context),
                      ),
                    ),
                  ].divide(SizedBox(width: 8.0)),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      valueOrDefault<String>(
                        FFLocalizations.of(context).getVariableText(
                          enText: () {
                            if (containerTranslationRecordList
                                    .where((e) => e.type == 'Content')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentCustom
                                    .pageSubtitle
                                    .en !=
                                '') {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContentCustom
                                  .pageSubtitle
                                  .en;
                            } else if (containerTranslationRecordList
                                    .where((e) => e.type == 'Content')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentAuto
                                    .pageSubtitle
                                    .en !=
                                '') {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContentAuto
                                  .pageSubtitle
                                  .en;
                            } else {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContent
                                  .pageSubtitle;
                            }
                          }(),
                          arText: () {
                            if (containerTranslationRecordList
                                    .where((e) => e.type == 'Content')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentCustom
                                    .pageSubtitle
                                    .ar !=
                                '') {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContentCustom
                                  .pageSubtitle
                                  .ar;
                            } else if (containerTranslationRecordList
                                    .where((e) => e.type == 'Content')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentAuto
                                    .pageSubtitle
                                    .ar !=
                                '') {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContentAuto
                                  .pageSubtitle
                                  .ar;
                            } else {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContent
                                  .pageSubtitle;
                            }
                          }(),
                        ),
                        'Notice Period         -',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                    FlutterFlowDropDown<String>(
                      controller: _model.dropDownValueController ??=
                          FormFieldController<String>(null),
                      options: [
                        FFLocalizations.of(context).getText(
                          '26blcjui' /* 30 Days */,
                        ),
                        FFLocalizations.of(context).getText(
                          '76i5lzu6' /* 60 Days */,
                        ),
                        FFLocalizations.of(context).getText(
                          'q14lkolt' /* 90 Days */,
                        ),
                        FFLocalizations.of(context).getText(
                          'im1i9db1' /* Immediate */,
                        )
                      ],
                      onChanged: (val) =>
                          safeSetState(() => _model.dropDownValue = val),
                      width: 150.0,
                      height: 40.0,
                      textStyle:
                          FlutterFlowTheme.of(context).bodyMedium.override(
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
                      hintText: FFLocalizations.of(context).getText(
                        'ivp0iz4e' /* Select... */,
                      ),
                      icon: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: FlutterFlowTheme.of(context).secondaryText,
                        size: 24.0,
                      ),
                      fillColor:
                          FlutterFlowTheme.of(context).secondaryBackground,
                      elevation: 0.0,
                      borderColor: FlutterFlowTheme.of(context).alternate,
                      borderWidth: 0.0,
                      borderRadius: 8.0,
                      margin:
                          EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                      hidesUnderline: true,
                      isOverButton: false,
                      isSearchable: false,
                      isMultiSelect: false,
                    ),
                  ].divide(SizedBox(width: 8.0)),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      valueOrDefault<String>(
                        FFLocalizations.of(context).getVariableText(
                          enText: () {
                            if (containerTranslationRecordList
                                    .where((e) => e.type == 'Content')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentCustom
                                    .pageDescription
                                    .en !=
                                '') {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContentCustom
                                  .pageDescription
                                  .en;
                            } else if (containerTranslationRecordList
                                    .where((e) => e.type == 'Content')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentAuto
                                    .pageDescription
                                    .en !=
                                '') {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContentAuto
                                  .pageDescription
                                  .en;
                            } else {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContent
                                  .pageDescription;
                            }
                          }(),
                          arText: () {
                            if (containerTranslationRecordList
                                    .where((e) => e.type == 'Content')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentCustom
                                    .pageDescription
                                    .ar !=
                                '') {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContentCustom
                                  .pageDescription
                                  .ar;
                            } else if (containerTranslationRecordList
                                    .where((e) => e.type == 'Content')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentAuto
                                    .pageDescription
                                    .ar !=
                                '') {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContentAuto
                                  .pageDescription
                                  .ar;
                            } else {
                              return containerTranslationRecordList
                                  .where((e) => e.type == 'Content')
                                  .toList()
                                  .firstOrNull
                                  ?.translateContent
                                  .pageDescription;
                            }
                          }(),
                        ),
                        'Current CTC           -',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                    Container(
                      width: 150.0,
                      child: TextFormField(
                        controller: _model.textController2,
                        focusNode: _model.textFieldFocusNode2,
                        autofocus: false,
                        obscureText: false,
                        decoration: InputDecoration(
                          isDense: true,
                          labelStyle:
                              FlutterFlowTheme.of(context).labelMedium.override(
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
                          hintText: FFLocalizations.of(context).getText(
                            '48l9pv1b' /* Current CTC */,
                          ),
                          hintStyle:
                              FlutterFlowTheme.of(context).labelMedium.override(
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
                              color: FlutterFlowTheme.of(context).alternate,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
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
                          fillColor:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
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
                        cursorColor: FlutterFlowTheme.of(context).primaryText,
                        validator: _model.textController2Validator
                            .asValidator(context),
                      ),
                    ),
                  ].divide(SizedBox(width: 8.0)),
                ),
              ].divide(SizedBox(height: 12.0)),
            ),
          ),
        );
      },
    );
  }
}
