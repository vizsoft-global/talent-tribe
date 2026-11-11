import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/components/blank_loading/blank_loading_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'success_model.dart';
export 'success_model.dart';

class SuccessWidget extends StatefulWidget {
  const SuccessWidget({
    super.key,
    required this.dateExp,
  });

  final DateTime? dateExp;

  static String routeName = 'Success';
  static String routePath = '/Success';

  @override
  State<SuccessWidget> createState() => _SuccessWidgetState();
}

class _SuccessWidgetState extends State<SuccessWidget> {
  late SuccessModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SuccessModel());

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
          isEqualTo: 'success',
        ),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            body: Container(
              width: 0.0,
              height: 0.0,
              child: BlankLoadingWidget(),
            ),
          );
        }
        List<TranslationRecord> successTranslationRecordList = snapshot.data!;

        return Title(
            title: 'Success',
            color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
            child: GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
                FocusManager.instance.primaryFocus?.unfocus();
              },
              child: PopScope(
                canPop: false,
                child: Scaffold(
                  key: scaffoldKey,
                  backgroundColor:
                      FlutterFlowTheme.of(context).secondaryBackground,
                  appBar: AppBar(
                    backgroundColor: FlutterFlowTheme.of(context).tertiary,
                    automaticallyImplyLeading: false,
                    title: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text(
                            valueOrDefault<String>(
                              FFLocalizations.of(context).getVariableText(
                                enText: () {
                                  if (successTranslationRecordList
                                          .where((e) => e.type == 'Header')
                                          .toList()
                                          .firstOrNull
                                          ?.translateContentCustom
                                          .pageTitle
                                          .en !=
                                      '') {
                                    return successTranslationRecordList
                                        .where((e) => e.type == 'Header')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContentCustom
                                        .pageTitle
                                        .en;
                                  } else if (successTranslationRecordList
                                          .where((e) => e.type == 'Header')
                                          .toList()
                                          .firstOrNull
                                          ?.translateContentAuto
                                          .pageTitle
                                          .en !=
                                      '') {
                                    return successTranslationRecordList
                                        .where((e) => e.type == 'Header')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContentAuto
                                        .pageTitle
                                        .en;
                                  } else {
                                    return successTranslationRecordList
                                        .where((e) => e.type == 'Header')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContent
                                        .pageTitle;
                                  }
                                }(),
                                arText: () {
                                  if (successTranslationRecordList
                                          .where((e) => e.type == 'Header')
                                          .toList()
                                          .firstOrNull
                                          ?.translateContentCustom
                                          .pageTitle
                                          .ar !=
                                      '') {
                                    return successTranslationRecordList
                                        .where((e) => e.type == 'Header')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContentCustom
                                        .pageTitle
                                        .ar;
                                  } else if (successTranslationRecordList
                                          .where((e) => e.type == 'Header')
                                          .toList()
                                          .firstOrNull
                                          ?.translateContentAuto
                                          .pageTitle
                                          .ar !=
                                      '') {
                                    return successTranslationRecordList
                                        .where((e) => e.type == 'Header')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContentAuto
                                        .pageTitle
                                        .ar;
                                  } else {
                                    return successTranslationRecordList
                                        .where((e) => e.type == 'Header')
                                        .toList()
                                        .firstOrNull
                                        ?.translateContent
                                        .pageTitle;
                                  }
                                }(),
                              ),
                              'Success',
                            ),
                            textAlign: TextAlign.center,
                            style: FlutterFlowTheme.of(context)
                                .titleMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontStyle,
                                ),
                          ),
                        ),
                      ].divide(SizedBox(width: 16.0)),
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
                        Padding(
                          padding: EdgeInsets.all(valueOrDefault<double>(
                            MediaQuery.sizeOf(context).width < kBreakpointMedium
                                ? 24.0
                                : 48.0,
                            0.0,
                          )),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding:
                                      EdgeInsets.all(valueOrDefault<double>(
                                    MediaQuery.sizeOf(context).width <
                                            kBreakpointMedium
                                        ? 24.0
                                        : 48.0,
                                    0.0,
                                  )),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 42.0),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          child: Image.asset(
                                            'assets/images/right_frame.png',
                                            width: 160.0,
                                            height: 160.0,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(0.0, 1.0),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 34.0),
                                          child: Container(
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                0.5,
                                            height: 100.0,
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [
                                                  Color(0x80202178),
                                                  Color(0xC22426A3)
                                                ],
                                                stops: [0.3, 0.7],
                                                begin: AlignmentDirectional(
                                                    0.28, -1.0),
                                                end: AlignmentDirectional(
                                                    -0.28, 1.0),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                              ),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.all(16.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  RichText(
                                                    textScaler:
                                                        MediaQuery.of(context)
                                                            .textScaler,
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: FFAppState()
                                                              .userCartPlan
                                                              .name,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .headlineSmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .headlineSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .headlineSmall
                                                                    .fontStyle,
                                                              ),
                                                        )
                                                      ],
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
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
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 16.0)),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 16.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              valueOrDefault<String>(
                                                FFLocalizations.of(context)
                                                    .getVariableText(
                                                  enText: () {
                                                    if (successTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageTitle
                                                            .en !=
                                                        '') {
                                                      return successTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageTitle
                                                          .en;
                                                    } else if (successTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageTitle
                                                            .en !=
                                                        '') {
                                                      return successTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageTitle
                                                          .en;
                                                    } else {
                                                      return successTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContent
                                                          .pageTitle;
                                                    }
                                                  }(),
                                                  arText: () {
                                                    if (successTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageTitle
                                                            .ar !=
                                                        '') {
                                                      return successTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageTitle
                                                          .ar;
                                                    } else if (successTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageTitle
                                                            .ar !=
                                                        '') {
                                                      return successTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageTitle
                                                          .ar;
                                                    } else {
                                                      return successTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContent
                                                          .pageTitle;
                                                    }
                                                  }(),
                                                ),
                                                'Payment Successful',
                                              ),
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: 18.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                            ),
                                            Icon(
                                              Icons.check,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 24.0,
                                            ),
                                          ].divide(SizedBox(width: 8.0)),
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
                                                if (successTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageDescription
                                                        .en !=
                                                    '') {
                                                  return successTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageDescription
                                                      .en;
                                                } else if (successTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageDescription
                                                        .en !=
                                                    '') {
                                                  return successTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageDescription
                                                      .en;
                                                } else {
                                                  return successTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageDescription;
                                                }
                                              }(),
                                              arText: () {
                                                if (successTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageDescription
                                                        .ar !=
                                                    '') {
                                                  return successTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageDescription
                                                      .ar;
                                                } else if (successTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageDescription
                                                        .ar !=
                                                    '') {
                                                  return successTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageDescription
                                                      .ar;
                                                } else {
                                                  return successTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageDescription;
                                                }
                                              }(),
                                            ),
                                            'Your plan is activated from now',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                fontSize: 16.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                      Text(
                                        '${FFLocalizations.of(context).getVariableText(
                                          enText: 'Your plan validity is ',
                                          arText: ' صلاحية خطتك هي ',
                                        )}${FFAppState().userCartPlan.duration.toString()}${FFLocalizations.of(context).getVariableText(
                                          enText: ' Days  & it will expire on ',
                                          arText: ' أيام وسوف تنتهي في ',
                                        )}${dateTimeFormat(
                                          "yMMMd",
                                          widget.dateExp,
                                          locale: FFLocalizations.of(context)
                                              .languageCode,
                                        )}',
                                        textAlign: TextAlign.center,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                              lineHeight: 1.5,
                                            ),
                                      ),
                                    ],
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
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      FFAppState().TAPsecretKey = '';
                                      FFAppState().ChargeID = '';
                                      FFAppState().ChargeURL = '';
                                      FFAppState().PaymentURL = '';

                                      context.goNamed(
                                          MyMembershipWidget.routeName);
                                    },
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      height: 70.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Text(
                                        FFLocalizations.of(context).getText(
                                          'ubx3ndmg' /* Continue */,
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
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              fontSize: 18.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              Align(
                                alignment: AlignmentDirectional(0.0, 1.0),
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    FFAppState().TAPsecretKey = '';
                                    FFAppState().ChargeID = '';
                                    FFAppState().ChargeURL = '';
                                    FFAppState().PaymentURL = '';

                                    context
                                        .goNamed(MyMembershipWidget.routeName);
                                  },
                                  child: Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    height: 50.0,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Color(0xFF202178),
                                          Color(0xFF2426A3)
                                        ],
                                        stops: [0.3, 0.7],
                                        begin: AlignmentDirectional(0.34, -1.0),
                                        end: AlignmentDirectional(-0.34, 1.0),
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                      border: Border.all(
                                        color: Color(0xFF375DFB),
                                      ),
                                    ),
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Text(
                                      valueOrDefault<String>(
                                        FFLocalizations.of(context)
                                            .getVariableText(
                                          enText: () {
                                            if (successTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .sectionTypeTitle
                                                    .en !=
                                                '') {
                                              return successTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionTypeTitle
                                                  .en;
                                            } else if (successTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .sectionTypeTitle
                                                    .en !=
                                                '') {
                                              return successTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionTypeTitle
                                                  .en;
                                            } else {
                                              return successTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContent
                                                  .sectionTypeTitle;
                                            }
                                          }(),
                                          arText: () {
                                            if (successTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .sectionTypeTitle
                                                    .ar !=
                                                '') {
                                              return successTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionTypeTitle
                                                  .ar;
                                            } else if (successTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .sectionTypeTitle
                                                    .ar !=
                                                '') {
                                              return successTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionTypeTitle
                                                  .ar;
                                            } else {
                                              return successTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContent
                                                  .sectionTypeTitle;
                                            }
                                          }(),
                                        ),
                                        'Next',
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
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ));
      },
    );
  }
}
