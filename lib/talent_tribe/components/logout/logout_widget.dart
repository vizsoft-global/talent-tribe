import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/talent_tribe/components/blank_loading/blank_loading_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'logout_model.dart';
export 'logout_model.dart';

class LogoutWidget extends StatefulWidget {
  const LogoutWidget({super.key});

  @override
  State<LogoutWidget> createState() => _LogoutWidgetState();
}

class _LogoutWidgetState extends State<LogoutWidget> {
  late LogoutModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LogoutModel());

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
          isEqualTo: 'logout',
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
          width: MediaQuery.sizeOf(context).width * 1.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8.0),
              topRight: Radius.circular(8.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 48.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 50.0,
                  height: 4.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).primary,
                    borderRadius: BorderRadius.circular(100.0),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 0.0),
                  child: Text(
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
                        arText: valueOrDefault<String>(
                          () {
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
                          'Log out',
                        ),
                      ),
                      'Log out',
                    ),
                    style: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                          color: Color(0xFF150B3D),
                          fontSize: 20.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 24.0),
                  child: Text(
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
                      'Are you sure you want to leave?',
                    ),
                    textAlign: TextAlign.center,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).secondaryText,
                          fontSize: 12.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ),
                FFButtonWidget(
                  onPressed: () async {
                    FFAppState().UserCreation = UsercreationStruct();
                    FFAppState().currentUserRef = null;
                    FFAppState().loginUserStatus = 'Email';
                    GoRouter.of(context).prepareAuthEvent();
                    await authManager.signOut();
                    GoRouter.of(context).clearRedirectLocation();

                    context.goNamedAuth(
                        SigninWidget.routeName, context.mounted);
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
                    'YES',
                  ),
                  options: FFButtonOptions(
                    width: MediaQuery.sizeOf(context).width * 1.0,
                    height: 50.0,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: FlutterFlowTheme.of(context).primaryBackground,
                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primaryText,
                          fontSize: 14.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                    elevation: 0.0,
                    borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).alternate,
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                FFButtonWidget(
                  onPressed: () async {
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
                    'CANCEL',
                  ),
                  options: FFButtonOptions(
                    width: MediaQuery.sizeOf(context).width * 1.0,
                    height: 50.0,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: FlutterFlowTheme.of(context).primary,
                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                          color: Colors.white,
                          fontSize: 14.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                    elevation: 0.0,
                    borderSide: BorderSide(
                      color: Colors.transparent,
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ].divide(SizedBox(height: 16.0)),
            ),
          ),
        );
      },
    );
  }
}
