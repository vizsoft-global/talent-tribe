import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/talent_tribe/components/blank_loading/blank_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'coming_soon_model.dart';
export 'coming_soon_model.dart';

class ComingSoonWidget extends StatefulWidget {
  const ComingSoonWidget({super.key});

  @override
  State<ComingSoonWidget> createState() => _ComingSoonWidgetState();
}

class _ComingSoonWidgetState extends State<ComingSoonWidget> {
  late ComingSoonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ComingSoonModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: StreamBuilder<List<TranslationRecord>>(
        stream: queryTranslationRecord(
          queryBuilder: (translationRecord) => translationRecord.where(
            'name',
            isEqualTo: 'comingsoon',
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
          List<TranslationRecord> containerTranslationRecordList =
              snapshot.data!;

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
                  Align(
                    alignment: AlignmentDirectional(1.0, -1.0),
                    child: InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        Navigator.pop(context);
                      },
                      child: Icon(
                        Icons.close_rounded,
                        color: FlutterFlowTheme.of(context).primaryText,
                        size: 24.0,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: SvgPicture.asset(
                        'assets/images/Group_(5).svg',
                        width: MediaQuery.sizeOf(context).width * 1.0,
                        height: 150.0,
                        fit: BoxFit.contain,
                      ),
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
                      'Coming soon...',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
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
                      'Your dream job is just around the corner. Unlock priority placement with employers as a Plus member!',
                    ),
                    textAlign: TextAlign.center,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).secondaryText,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ].divide(SizedBox(height: 16.0)),
              ),
            ),
          );
        },
      ),
    );
  }
}
