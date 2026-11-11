import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'banner_package_model.dart';
export 'banner_package_model.dart';

class BannerPackageWidget extends StatefulWidget {
  const BannerPackageWidget({
    super.key,
    required this.planList,
  });

  final List<PlanRecord>? planList;

  @override
  State<BannerPackageWidget> createState() => _BannerPackageWidgetState();
}

class _BannerPackageWidgetState extends State<BannerPackageWidget> {
  late BannerPackageModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BannerPackageModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(1.0, -1.0),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(0.0, 32.0, 0.0, 32.0),
        child: Container(
          height: 120.0,
          child: Stack(
            alignment: AlignmentDirectional(1.0, 0.0),
            children: [
              if (widget.planList!.length > 1)
                Align(
                  alignment: AlignmentDirectional(1.0, 1.0),
                  child: Material(
                    color: Colors.transparent,
                    elevation: 2.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(4.0),
                        bottomLeft: Radius.circular(4.0),
                      ),
                    ),
                    child: Container(
                      width: 150.0,
                      height: 44.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(4.0),
                          bottomLeft: Radius.circular(4.0),
                        ),
                      ),
                      child: Align(
                        alignment: AlignmentDirectional(-1.0, 1.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              8.0, 0.0, 0.0, 8.0),
                          child: RichText(
                            textScaler: MediaQuery.of(context).textScaler,
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: FFLocalizations.of(context)
                                      .getVariableText(
                                    enText: () {
                                      if (widget.planList?.lastOrNull
                                              ?.nameCustomTranslate.en !=
                                          '') {
                                        return widget.planList?.lastOrNull
                                            ?.nameCustomTranslate.en;
                                      } else if (widget.planList?.lastOrNull
                                              ?.nameAutoTranslate.en !=
                                          '') {
                                        return widget.planList?.lastOrNull
                                            ?.nameAutoTranslate.en;
                                      } else {
                                        return widget
                                            .planList?.lastOrNull?.name;
                                      }
                                    }(),
                                    arText: () {
                                      if (widget.planList?.lastOrNull
                                              ?.nameCustomTranslate.ar !=
                                          '') {
                                        return widget.planList?.lastOrNull
                                            ?.nameCustomTranslate.ar;
                                      } else if (widget.planList?.lastOrNull
                                              ?.nameAutoTranslate.ar !=
                                          '') {
                                        return widget.planList?.lastOrNull
                                            ?.nameAutoTranslate.ar;
                                      } else {
                                        return widget
                                            .planList?.lastOrNull?.name;
                                      }
                                    }(),
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                )
                              ],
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
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              Stack(
                alignment: AlignmentDirectional(-0.8, -1.1),
                children: [
                  if (widget.planList!.length > 2)
                    Align(
                      alignment: AlignmentDirectional(1.0, 0.0),
                      child: Material(
                        color: Colors.transparent,
                        elevation: 2.0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(4.0),
                            bottomLeft: Radius.circular(4.0),
                          ),
                        ),
                        child: Container(
                          width: 120.0,
                          height: 42.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(4.0),
                              bottomLeft: Radius.circular(4.0),
                            ),
                          ),
                          child: Align(
                            alignment: AlignmentDirectional(-1.0, 1.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  8.0, 0.0, 0.0, 8.0),
                              child: RichText(
                                textScaler: MediaQuery.of(context).textScaler,
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (widget.planList?.lastOrNull
                                                  ?.nameCustomTranslate.en !=
                                              '') {
                                            return widget.planList?.lastOrNull
                                                ?.nameCustomTranslate.en;
                                          } else if (widget
                                                  .planList
                                                  ?.lastOrNull
                                                  ?.nameAutoTranslate
                                                  .en !=
                                              '') {
                                            return widget.planList?.lastOrNull
                                                ?.nameAutoTranslate.en;
                                          } else {
                                            return widget
                                                .planList?.lastOrNull?.name;
                                          }
                                        }(),
                                        arText: () {
                                          if (widget.planList?.lastOrNull
                                                  ?.nameCustomTranslate.ar !=
                                              '') {
                                            return widget.planList?.lastOrNull
                                                ?.nameCustomTranslate.ar;
                                          } else if (widget
                                                  .planList
                                                  ?.lastOrNull
                                                  ?.nameAutoTranslate
                                                  .ar !=
                                              '') {
                                            return widget.planList?.lastOrNull
                                                ?.nameAutoTranslate.ar;
                                          } else {
                                            return widget
                                                .planList?.lastOrNull?.name;
                                          }
                                        }(),
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    )
                                  ],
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  Align(
                    alignment: AlignmentDirectional(0.6, -0.4),
                    child: Container(
                      width: 55.0,
                      height: 14.0,
                      decoration: BoxDecoration(
                        color: Color(0xFFFF7C17),
                        borderRadius: BorderRadius.circular(4.0),
                      ),
                      child: Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Text(
                          widget.planList!.elementAtOrNull(1)!.tagName,
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    fontSize: 8.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Stack(
                alignment: AlignmentDirectional(0.1, -1.1),
                children: [
                  if (widget.planList!.length >= 3)
                    Align(
                      alignment: AlignmentDirectional(1.0, -1.0),
                      child: Material(
                        color: Colors.transparent,
                        elevation: 2.0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(4.0),
                            bottomLeft: Radius.circular(4.0),
                          ),
                        ),
                        child: Container(
                          width: 90.0,
                          height: 40.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(4.0),
                              bottomLeft: Radius.circular(4.0),
                            ),
                          ),
                          child: Align(
                            alignment: AlignmentDirectional(-1.0, 1.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  8.0, 0.0, 0.0, 8.0),
                              child: RichText(
                                textScaler: MediaQuery.of(context).textScaler,
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (widget.planList?.lastOrNull
                                                  ?.nameCustomTranslate.en !=
                                              '') {
                                            return widget.planList?.lastOrNull
                                                ?.nameCustomTranslate.en;
                                          } else if (widget
                                                  .planList
                                                  ?.lastOrNull
                                                  ?.nameAutoTranslate
                                                  .en !=
                                              '') {
                                            return widget.planList?.lastOrNull
                                                ?.nameAutoTranslate.en;
                                          } else {
                                            return widget
                                                .planList?.lastOrNull?.name;
                                          }
                                        }(),
                                        arText: () {
                                          if (widget.planList?.lastOrNull
                                                  ?.nameCustomTranslate.ar !=
                                              '') {
                                            return widget.planList?.lastOrNull
                                                ?.nameCustomTranslate.ar;
                                          } else if (widget
                                                  .planList
                                                  ?.lastOrNull
                                                  ?.nameAutoTranslate
                                                  .ar !=
                                              '') {
                                            return widget.planList?.lastOrNull
                                                ?.nameAutoTranslate.ar;
                                          } else {
                                            return widget
                                                .planList?.lastOrNull?.name;
                                          }
                                        }(),
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    )
                                  ],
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  Align(
                    alignment: AlignmentDirectional(0.9, -1.1),
                    child: Container(
                      width: 55.0,
                      height: 14.0,
                      decoration: BoxDecoration(
                        color: Color(0xFFFF7C17),
                        borderRadius: BorderRadius.circular(4.0),
                      ),
                      child: Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Text(
                          FFLocalizations.of(context).getVariableText(
                            enText: () {
                              if (widget.planList?.lastOrNull
                                      ?.tagNameCustomTranslate.en !=
                                  '') {
                                return widget.planList?.lastOrNull
                                    ?.tagNameCustomTranslate.en;
                              } else if (widget.planList?.lastOrNull
                                      ?.tagNameAutoTranslate.en !=
                                  '') {
                                return widget.planList?.lastOrNull
                                    ?.tagNameAutoTranslate.en;
                              } else {
                                return widget.planList?.lastOrNull?.tagName;
                              }
                            }(),
                            arText: () {
                              if (widget.planList?.lastOrNull
                                      ?.tagNameCustomTranslate.ar !=
                                  '') {
                                return widget.planList?.lastOrNull
                                    ?.tagNameCustomTranslate.ar;
                              } else if (widget.planList?.lastOrNull
                                      ?.tagNameAutoTranslate.ar !=
                                  '') {
                                return widget.planList?.lastOrNull
                                    ?.tagNameAutoTranslate.ar;
                              } else {
                                return widget.planList?.lastOrNull?.tagName;
                              }
                            }(),
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    fontSize: 8.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
