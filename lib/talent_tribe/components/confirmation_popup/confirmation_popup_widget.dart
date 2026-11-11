import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/talent_tribe/components/blank_loading/blank_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'confirmation_popup_model.dart';
export 'confirmation_popup_model.dart';

class ConfirmationPopupWidget extends StatefulWidget {
  const ConfirmationPopupWidget({super.key});

  @override
  State<ConfirmationPopupWidget> createState() =>
      _ConfirmationPopupWidgetState();
}

class _ConfirmationPopupWidgetState extends State<ConfirmationPopupWidget> {
  late ConfirmationPopupModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ConfirmationPopupModel());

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
          isEqualTo: 'confirmationpopup',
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
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Padding(
            padding: EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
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
                    'Are you sure?',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FontWeight.w500,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).primary,
                        fontSize: 20.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w500,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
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
                    'Are you sure you want to proceed? Existing data will be erased & cannot be recovered.',
                  ),
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).secondaryText,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xFFEDEDF4),
                          borderRadius: BorderRadius.circular(8.0),
                          border: Border.all(
                            color: Color(0xFFC5C5EF),
                          ),
                        ),
                        child: FFButtonWidget(
                          onPressed: () async {
                            FFAppState().ClearData = 'yes';
                            safeSetState(() {});
                            Navigator.pop(context);
                          },
                          text: valueOrDefault<String>(
                            FFLocalizations.of(context).getVariableText(
                              enText: () {
                                if (containerTranslationRecordList
                                        .where((e) => e.type == 'Content')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContentCustom
                                        .sectionTypeTitle
                                        .en !=
                                    '') {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Content')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentCustom
                                      .sectionTypeTitle
                                      .en;
                                } else if (containerTranslationRecordList
                                        .where((e) => e.type == 'Content')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContentAuto
                                        .sectionTypeTitle
                                        .en !=
                                    '') {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Content')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentAuto
                                      .sectionTypeTitle
                                      .en;
                                } else {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Content')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContent
                                      .sectionTypeTitle;
                                }
                              }(),
                              arText: () {
                                if (containerTranslationRecordList
                                        .where((e) => e.type == 'Content')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContentCustom
                                        .sectionTypeTitle
                                        .ar !=
                                    '') {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Content')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentCustom
                                      .sectionTypeTitle
                                      .ar;
                                } else if (containerTranslationRecordList
                                        .where((e) => e.type == 'Content')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContentAuto
                                        .sectionTypeTitle
                                        .ar !=
                                    '') {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Content')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentAuto
                                      .sectionTypeTitle
                                      .ar;
                                } else {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Content')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContent
                                      .sectionTypeTitle;
                                }
                              }(),
                            ),
                            'Yes',
                          ),
                          options: FFButtonOptions(
                            height: 46.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Colors.transparent,
                            textStyle: FlutterFlowTheme.of(context)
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
                                  color: FlutterFlowTheme.of(context).tertiary,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                            elevation: 0.0,
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF202178), Color(0xFF2426A3)],
                            stops: [0.3, 0.7],
                            begin: AlignmentDirectional(0.34, -1.0),
                            end: AlignmentDirectional(-0.34, 1.0),
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: FFButtonWidget(
                          onPressed: () async {
                            FFAppState().ClearData = 'no';
                            safeSetState(() {});
                            Navigator.pop(context);
                          },
                          text: valueOrDefault<String>(
                            FFLocalizations.of(context).getVariableText(
                              enText: () {
                                if (containerTranslationRecordList
                                        .where((e) => e.type == 'Content')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContentCustom
                                        .sectionSubType
                                        .en !=
                                    '') {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Content')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentCustom
                                      .sectionSubType
                                      .en;
                                } else if (containerTranslationRecordList
                                        .where((e) => e.type == 'Content')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContentAuto
                                        .sectionSubType
                                        .en !=
                                    '') {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Content')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentAuto
                                      .sectionSubType
                                      .en;
                                } else {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Content')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContent
                                      .sectionSubType;
                                }
                              }(),
                              arText: () {
                                if (containerTranslationRecordList
                                        .where((e) => e.type == 'Content')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContentCustom
                                        .sectionSubType
                                        .ar !=
                                    '') {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Content')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentCustom
                                      .sectionSubType
                                      .ar;
                                } else if (containerTranslationRecordList
                                        .where((e) => e.type == 'Content')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContentAuto
                                        .sectionSubType
                                        .ar !=
                                    '') {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Content')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentAuto
                                      .sectionSubType
                                      .ar;
                                } else {
                                  return containerTranslationRecordList
                                      .where((e) => e.type == 'Content')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContent
                                      .sectionSubType;
                                }
                              }(),
                            ),
                            'No',
                          ),
                          options: FFButtonOptions(
                            height: 46.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Colors.transparent,
                            textStyle: FlutterFlowTheme.of(context)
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
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                            elevation: 0.0,
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                      ),
                    ),
                  ].divide(SizedBox(width: 12.0)),
                ),
              ].divide(SizedBox(height: 24.0)),
            ),
          ),
        );
      },
    );
  }
}
