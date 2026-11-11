import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/talent_tribe/components/blank_loading/blank_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'no_notifications_model.dart';
export 'no_notifications_model.dart';

class NoNotificationsWidget extends StatefulWidget {
  const NoNotificationsWidget({super.key});

  @override
  State<NoNotificationsWidget> createState() => _NoNotificationsWidgetState();
}

class _NoNotificationsWidgetState extends State<NoNotificationsWidget> {
  late NoNotificationsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NoNotificationsModel());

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
          isEqualTo: 'nonotifications',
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
          decoration: BoxDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: SvgPicture.asset(
                  'assets/images/nonotifications.svg',
                  fit: BoxFit.cover,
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
                  'No Notifications...',
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      fontSize: 16.0,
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
                  'Try to upgrade your skills to get more job offers.',
                ),
                textAlign: TextAlign.center,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.inter(
                        fontWeight: FontWeight.normal,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).secondaryText,
                      fontSize: 12.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.normal,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
              ),
            ].divide(SizedBox(height: 8.0)),
          ),
        );
      },
    );
  }
}
