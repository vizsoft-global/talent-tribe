import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'about_us_model.dart';
export 'about_us_model.dart';

class AboutUsWidget extends StatefulWidget {
  const AboutUsWidget({super.key});

  static String routeName = 'AboutUs';
  static String routePath = '/AboutTalentTribe';

  @override
  State<AboutUsWidget> createState() => _AboutUsWidgetState();
}

class _AboutUsWidgetState extends State<AboutUsWidget> {
  late AboutUsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AboutUsModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<TranslationRecord>>(
      stream: queryTranslationRecord(
        queryBuilder: (translationRecord) => translationRecord.where(
          'name',
          isEqualTo: 'aboutus',
        ),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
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
        List<TranslationRecord> aboutUsTranslationRecordList = snapshot.data!;

        return Title(
            title: 'AboutUs',
            color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
            child: GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
                FocusManager.instance.primaryFocus?.unfocus();
              },
              child: Scaffold(
                key: scaffoldKey,
                backgroundColor:
                    FlutterFlowTheme.of(context).secondaryBackground,
                appBar: AppBar(
                  backgroundColor: FlutterFlowTheme.of(context).tertiary,
                  automaticallyImplyLeading: false,
                  title: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          FlutterFlowIconButton(
                            borderColor: FlutterFlowTheme.of(context).alternate,
                            borderRadius: 100.0,
                            borderWidth: 1.0,
                            buttonSize: 40.0,
                            fillColor: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            icon: Icon(
                              Icons.arrow_back_rounded,
                              color: FlutterFlowTheme.of(context).primaryText,
                              size: 24.0,
                            ),
                            onPressed: () async {
                              context.goNamed(HomeWidget.routeName);
                            },
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 40.0, 0.0),
                              child: Text(
                                valueOrDefault<String>(
                                  FFLocalizations.of(context).getVariableText(
                                    enText: () {
                                      if (aboutUsTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .en !=
                                          '') {
                                        return aboutUsTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageTitle
                                            .en;
                                      } else if (aboutUsTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .en !=
                                          '') {
                                        return aboutUsTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageTitle
                                            .en;
                                      } else {
                                        return aboutUsTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContent
                                            .pageTitle;
                                      }
                                    }(),
                                    arText: () {
                                      if (aboutUsTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .ar !=
                                          '') {
                                        return aboutUsTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageTitle
                                            .ar;
                                      } else if (aboutUsTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .ar !=
                                          '') {
                                        return aboutUsTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageTitle
                                            .ar;
                                      } else {
                                        return aboutUsTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContent
                                            .pageTitle;
                                      }
                                    }(),
                                  ),
                                  'About Talent Tribe',
                                ),
                                textAlign: TextAlign.center,
                                style: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      fontSize: 16.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontStyle,
                                    ),
                              ),
                            ),
                          ),
                          if (responsiveVisibility(
                            context: context,
                            phone: false,
                            tablet: false,
                            tabletLandscape: false,
                            desktop: false,
                          ))
                            FlutterFlowIconButton(
                              borderColor:
                                  FlutterFlowTheme.of(context).alternate,
                              borderRadius: 100.0,
                              buttonSize: 40.0,
                              fillColor: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              icon: Icon(
                                FFIcons.kvector10,
                                color: FlutterFlowTheme.of(context).primaryText,
                                size: 24.0,
                              ),
                              onPressed: () async {
                                context.pushNamed(
                                  NotificationWidget.routeName,
                                  extra: <String, dynamic>{
                                    '__transition_info__': TransitionInfo(
                                      hasTransition: true,
                                      transitionType: PageTransitionType.fade,
                                      duration: Duration(milliseconds: 0),
                                    ),
                                  },
                                );
                              },
                            ),
                        ].divide(SizedBox(width: 8.0)),
                      ),
                    ],
                  ),
                  actions: [],
                  flexibleSpace: FlexibleSpaceBar(
                    background: ClipRRect(
                      borderRadius: BorderRadius.circular(0.0),
                      child: Image.asset(
                        'assets/images/Appbar-Bg-White.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  centerTitle: false,
                  elevation: 0.0,
                ),
                body: SafeArea(
                  top: true,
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
                      SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Padding(
                              padding: EdgeInsets.all(24.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 16.0),
                                    child: Text(
                                      valueOrDefault<String>(
                                        FFLocalizations.of(context)
                                            .getVariableText(
                                          enText: () {
                                            if (aboutUsTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageSubtitle
                                                    .en !=
                                                '') {
                                              return aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageSubtitle
                                                  .en;
                                            } else if (aboutUsTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageSubtitle
                                                    .en !=
                                                '') {
                                              return aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageSubtitle
                                                  .en;
                                            } else {
                                              return aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContent
                                                  .pageSubtitle;
                                            }
                                          }(),
                                          arText: () {
                                            if (aboutUsTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageSubtitle
                                                    .ar !=
                                                '') {
                                              return aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageSubtitle
                                                  .ar;
                                            } else if (aboutUsTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageSubtitle
                                                    .ar !=
                                                '') {
                                              return aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageSubtitle
                                                  .ar;
                                            } else {
                                              return aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContent
                                                  .pageSubtitle;
                                            }
                                          }(),
                                        ),
                                        'What is Talent Tribe?',
                                      ),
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
                                            fontSize: 14.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 24.0),
                                    child: Text(
                                      FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageDescription
                                                  .en !=
                                              '') {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageDescription
                                                .en;
                                          } else if (aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageDescription
                                                  .en !=
                                              '') {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageDescription
                                                .en;
                                          } else {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageDescription;
                                          }
                                        }(),
                                        arText: () {
                                          if (aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageDescription
                                                  .ar !=
                                              '') {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageDescription
                                                .ar;
                                          } else if (aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageDescription
                                                  .ar !=
                                              '') {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageDescription
                                                .ar;
                                          } else {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageDescription;
                                          }
                                        }(),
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
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 16.0),
                                    child: Text(
                                      valueOrDefault<String>(
                                        FFLocalizations.of(context)
                                            .getVariableText(
                                          enText: () {
                                            if (aboutUsTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageSubtitle
                                                    .en !=
                                                '') {
                                              return aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageSubtitle
                                                  .en;
                                            } else if (aboutUsTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageSubtitle
                                                    .en !=
                                                '') {
                                              return aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageSubtitle
                                                  .en;
                                            } else {
                                              return aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContent
                                                  .pageSubtitle;
                                            }
                                          }(),
                                          arText: () {
                                            if (aboutUsTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageSubtitle
                                                    .ar !=
                                                '') {
                                              return aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageSubtitle
                                                  .ar;
                                            } else if (aboutUsTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageSubtitle
                                                    .ar !=
                                                '') {
                                              return aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageSubtitle
                                                  .ar;
                                            } else {
                                              return aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContent
                                                  .pageSubtitle;
                                            }
                                          }(),
                                        ),
                                        'How It Works',
                                      ),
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
                                            fontSize: 14.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 24.0),
                                    child: Text(
                                      FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageDescription
                                                  .en !=
                                              '') {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageDescription
                                                .en;
                                          } else if (aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageDescription
                                                  .en !=
                                              '') {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageDescription
                                                .en;
                                          } else {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageDescription;
                                          }
                                        }(),
                                        arText: () {
                                          if (aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageDescription
                                                  .ar !=
                                              '') {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageDescription
                                                .ar;
                                          } else if (aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageDescription
                                                  .ar !=
                                              '') {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageDescription
                                                .ar;
                                          } else {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageDescription;
                                          }
                                        }(),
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
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 16.0),
                                    child: Text(
                                      valueOrDefault<String>(
                                        FFLocalizations.of(context)
                                            .getVariableText(
                                          enText: () {
                                            if (aboutUsTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .sectionTypeTitle
                                                    .en !=
                                                '') {
                                              return aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionTypeTitle
                                                  .en;
                                            } else if (aboutUsTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .sectionTypeTitle
                                                    .en !=
                                                '') {
                                              return aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionTypeTitle
                                                  .en;
                                            } else {
                                              return aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContent
                                                  .sectionTypeTitle;
                                            }
                                          }(),
                                          arText: () {
                                            if (aboutUsTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .sectionTypeTitle
                                                    .ar !=
                                                '') {
                                              return aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionTypeTitle
                                                  .ar;
                                            } else if (aboutUsTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .sectionTypeTitle
                                                    .ar !=
                                                '') {
                                              return aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionTypeTitle
                                                  .ar;
                                            } else {
                                              return aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContent
                                                  .sectionTypeTitle;
                                            }
                                          }(),
                                        ),
                                        'Why Choose Us?',
                                      ),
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
                                            fontSize: 14.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 24.0),
                                    child: Text(
                                      FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionSubType
                                                  .en !=
                                              '') {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .sectionSubType
                                                .en;
                                          } else if (aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionSubType
                                                  .en !=
                                              '') {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .sectionSubType
                                                .en;
                                          } else {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .sectionSubType;
                                          }
                                        }(),
                                        arText: () {
                                          if (aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionSubType
                                                  .ar !=
                                              '') {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .sectionSubType
                                                .ar;
                                          } else if (aboutUsTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionTypeTitle
                                                  .ar !=
                                              '') {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .sectionSubType
                                                .ar;
                                          } else {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .sectionSubType;
                                          }
                                        }(),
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
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 16.0),
                                    child: Text(
                                      valueOrDefault<String>(
                                        FFLocalizations.of(context)
                                            .getVariableText(
                                          enText: () {
                                            if (aboutUsTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .sectionTypeTitle
                                                    .en !=
                                                '') {
                                              return aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionTypeTitle
                                                  .en;
                                            } else if (aboutUsTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .sectionTypeTitle
                                                    .en !=
                                                '') {
                                              return aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionTypeTitle
                                                  .en;
                                            } else {
                                              return aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContent
                                                  .sectionTypeTitle;
                                            }
                                          }(),
                                          arText: () {
                                            if (aboutUsTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .sectionTypeTitle
                                                    .ar !=
                                                '') {
                                              return aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionTypeTitle
                                                  .ar;
                                            } else if (aboutUsTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .sectionTypeTitle
                                                    .ar !=
                                                '') {
                                              return aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionTypeTitle
                                                  .ar;
                                            } else {
                                              return aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContent
                                                  .sectionTypeTitle;
                                            }
                                          }(),
                                        ),
                                        'Our Commitment',
                                      ),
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
                                            fontSize: 14.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 24.0),
                                    child: Text(
                                      FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionSubType
                                                  .en !=
                                              '') {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .sectionSubType
                                                .en;
                                          } else if (aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionSubType
                                                  .en !=
                                              '') {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .sectionSubType
                                                .en;
                                          } else {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .sectionSubType;
                                          }
                                        }(),
                                        arText: () {
                                          if (aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionTypeTitle
                                                  .ar !=
                                              '') {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .sectionTypeTitle
                                                .ar;
                                          } else if (aboutUsTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionTypeTitle
                                                  .ar !=
                                              '') {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .sectionTypeTitle
                                                .ar;
                                          } else {
                                            return aboutUsTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .sectionTypeTitle;
                                          }
                                        }(),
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
                                            color: Color(0xFF5EAF73),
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
                                    ),
                                  ),
                                  if (responsiveVisibility(
                                    context: context,
                                    phone: false,
                                    tablet: false,
                                    tabletLandscape: false,
                                    desktop: false,
                                  ))
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 24.0, 0.0, 0.0),
                                      child: FFButtonWidget(
                                        onPressed: () async {
                                          context.goNamed(HomeWidget.routeName);
                                        },
                                        text:
                                            FFLocalizations.of(context).getText(
                                          'k8sjcpnz' /* Back to home */,
                                        ),
                                        options: FFButtonOptions(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          height: 50.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 0.0, 16.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          color: Color(0xFFEDEDF4),
                                          textStyle: FlutterFlowTheme.of(
                                                  context)
                                              .titleSmall
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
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
                                            color: Color(0xFFC5C5EF),
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ));
      },
    );
  }
}
