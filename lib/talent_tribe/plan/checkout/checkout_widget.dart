import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/random_data_util.dart' as random_data;
import '/flutter_flow/revenue_cat_util.dart' as revenue_cat;
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'checkout_model.dart';
export 'checkout_model.dart';

class CheckoutWidget extends StatefulWidget {
  const CheckoutWidget({super.key});

  static String routeName = 'Checkout';
  static String routePath = '/Checkout';

  @override
  State<CheckoutWidget> createState() => _CheckoutWidgetState();
}

class _CheckoutWidgetState extends State<CheckoutWidget> {
  late CheckoutModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CheckoutModel());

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
          isEqualTo: 'checkout',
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
        List<TranslationRecord> checkoutTranslationRecordList = snapshot.data!;

        return Title(
            title: 'Checkout',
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
                    mainAxisAlignment: MainAxisAlignment.center,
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
                              context
                                  .goNamed(MembershipPurchaseWidget.routeName);
                            },
                          ),
                          Expanded(
                            child: Text(
                              valueOrDefault<String>(
                                FFLocalizations.of(context).getVariableText(
                                  enText: () {
                                    if (checkoutTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageTitle
                                            .en !=
                                        '') {
                                      return checkoutTranslationRecordList
                                          .where((e) => e.type == 'Header')
                                          .toList()
                                          .firstOrNull
                                          ?.translateContentCustom
                                          .pageTitle
                                          .en;
                                    } else if (checkoutTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageTitle
                                            .en !=
                                        '') {
                                      return checkoutTranslationRecordList
                                          .where((e) => e.type == 'Header')
                                          .toList()
                                          .firstOrNull
                                          ?.translateContentAuto
                                          .pageTitle
                                          .en;
                                    } else {
                                      return checkoutTranslationRecordList
                                          .where((e) => e.type == 'Header')
                                          .toList()
                                          .firstOrNull
                                          ?.translateContent
                                          .pageTitle;
                                    }
                                  }(),
                                  arText: () {
                                    if (checkoutTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageTitle
                                            .ar !=
                                        '') {
                                      return checkoutTranslationRecordList
                                          .where((e) => e.type == 'Header')
                                          .toList()
                                          .firstOrNull
                                          ?.translateContentCustom
                                          .pageTitle
                                          .ar;
                                    } else if (checkoutTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageTitle
                                            .ar !=
                                        '') {
                                      return checkoutTranslationRecordList
                                          .where((e) => e.type == 'Header')
                                          .toList()
                                          .firstOrNull
                                          ?.translateContentAuto
                                          .pageTitle
                                          .ar;
                                    } else {
                                      return checkoutTranslationRecordList
                                          .where((e) => e.type == 'Header')
                                          .toList()
                                          .firstOrNull
                                          ?.translateContent
                                          .pageTitle;
                                    }
                                  }(),
                                ),
                                'Checkout',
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
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                          Container(
                            width: 40.0,
                            height: 40.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                            ),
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
                      Padding(
                        padding: EdgeInsets.all(valueOrDefault<double>(
                          MediaQuery.sizeOf(context).width < kBreakpointMedium
                              ? 24.0
                              : 48.0,
                          0.0,
                        )),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Align(
                              alignment: AlignmentDirectional(0.0, 1.0),
                              child: Container(
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                height: 100.0,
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
                                    color:
                                        FlutterFlowTheme.of(context).primary,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Expanded(
                                        child: RichText(
                                          textScaler: MediaQuery.of(context)
                                              .textScaler,
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: FFAppState()
                                                    .userCartPlan
                                                    .name,
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .headlineSmall
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineSmall
                                                                .fontStyle,
                                                      ),
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .headlineSmall
                                                              .fontStyle,
                                                    ),
                                              )
                                            ],
                                            style:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                          ),
                                        ),
                                      ),
                                      RichText(
                                        textScaler:
                                            MediaQuery.of(context).textScaler,
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: FFAppState()
                                                  .userCartPlan
                                                  .price
                                                  .toString(),
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineSmall
                                                      .override(
                                                        font:
                                                            GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineSmall
                                                                  .fontStyle,
                                                        ),
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineSmall
                                                                .fontStyle,
                                                      ),
                                            ),
                                            TextSpan(
                                              text:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'gryey4d0' /*  KD */,
                                              ),
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .headlineSmall
                                                  .override(
                                                    font: GoogleFonts.inter(
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .headlineSmall
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme
                                                            .of(context)
                                                        .secondaryBackground,
                                                    letterSpacing: 0.0,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .headlineSmall
                                                            .fontStyle,
                                                  ),
                                            )
                                          ],
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: FlutterFlowTheme.of(
                                                        context)
                                                    .secondaryBackground,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(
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
                            FutureBuilder<List<MembersRecord>>(
                              future: queryMembersRecordOnce(
                                queryBuilder: (membersRecord) => membersRecord
                                    .where(
                                      'UserRef',
                                      isEqualTo: currentUserReference,
                                    )
                                    .where(
                                      'EndDate',
                                      isLessThanOrEqualTo: getCurrentTimestamp,
                                    ),
                                singleRecord: true,
                              ),
                              builder: (context, snapshot) {
                                // Customize what your widget looks like when it's loading.
                                if (!snapshot.hasData) {
                                  return Center(
                                    child: SizedBox(
                                      width: 20.0,
                                      height: 20.0,
                                      child: CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          FlutterFlowTheme.of(context).primary,
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                List<MembersRecord> containerMembersRecordList =
                                    snapshot.data!;
                                // Return an empty Container when the item does not exist.
                                if (snapshot.data!.isEmpty) {
                                  return Container();
                                }
                                final containerMembersRecord =
                                    containerMembersRecordList.isNotEmpty
                                        ? containerMembersRecordList.first
                                        : null;

                                return Container(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(12.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                containerMembersRecord!
                                                    .presentPlanInfo
                                                    .lastOrNull!
                                                    .name,
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                              ),
                                              Text(
                                                '${containerMembersRecord.presentPlanInfo.lastOrNull?.duration.toString()} Days | ${containerMembersRecord.presentPlanInfo.lastOrNull?.tagName}',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                      lineHeight: 1.2,
                                                    ),
                                              ),
                                            ].divide(SizedBox(height: 8.0)),
                                          ),
                                        ),
                                        if (responsiveVisibility(
                                          context: context,
                                          phone: false,
                                          tablet: false,
                                          tabletLandscape: false,
                                          desktop: false,
                                        ))
                                          Icon(
                                            Icons.navigate_next_rounded,
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            size: 28.0,
                                          ),
                                      ].divide(SizedBox(width: 8.0)),
                                    ),
                                  ),
                                );
                              },
                            ),
                            Expanded(
                              flex: 5,
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 0.0, 8.0, 0.0),
                                      child: Text(
                                        FFAppState().userCartPlan.description,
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
                                                      .primaryText,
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
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          valueOrDefault<String>(
                                            FFLocalizations.of(context)
                                                .getVariableText(
                                              enText: () {
                                                if (checkoutTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageDescription
                                                        .en !=
                                                    '') {
                                                  return checkoutTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageDescription
                                                      .en;
                                                } else if (checkoutTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageDescription
                                                        .en !=
                                                    '') {
                                                  return checkoutTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageDescription
                                                      .en;
                                                } else {
                                                  return checkoutTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageDescription;
                                                }
                                              }(),
                                              arText: () {
                                                if (checkoutTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageDescription
                                                        .ar !=
                                                    '') {
                                                  return checkoutTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageDescription
                                                      .ar;
                                                } else if (checkoutTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageDescription
                                                        .ar !=
                                                    '') {
                                                  return checkoutTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageDescription
                                                      .ar;
                                                } else {
                                                  return checkoutTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageDescription;
                                                }
                                              }(),
                                            ),
                                            'Duration',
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
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                fontSize: 16.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                        RichText(
                                          textScaler:
                                              MediaQuery.of(context).textScaler,
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: FFAppState()
                                                    .userCartPlan
                                                    .duration
                                                    .toString(),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .headlineSmall
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .headlineSmall
                                                                    .fontStyle,
                                                          ),
                                                          fontSize: 16.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineSmall
                                                                  .fontStyle,
                                                        ),
                                              ),
                                              TextSpan(
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  'jvhmgvbx' /*  Days */,
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .headlineSmall
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .headlineSmall
                                                                    .fontStyle,
                                                          ),
                                                          fontSize: 16.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .headlineSmall
                                                                  .fontStyle,
                                                        ),
                                              )
                                            ],
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ].divide(SizedBox(height: 8.0)),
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
                                alignment: AlignmentDirectional(-1.0, 0.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Align(
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Theme(
                                        data: ThemeData(
                                          checkboxTheme: CheckboxThemeData(
                                            visualDensity:
                                                VisualDensity.compact,
                                            materialTapTargetSize:
                                                MaterialTapTargetSize
                                                    .shrinkWrap,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(4.0),
                                            ),
                                          ),
                                          unselectedWidgetColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryText,
                                        ),
                                        child: Checkbox(
                                          value: _model.checkboxValue ??= true,
                                          onChanged: (newValue) async {
                                            safeSetState(() => _model
                                                .checkboxValue = newValue!);
                                          },
                                          side: (FlutterFlowTheme.of(context)
                                                      .secondaryText !=
                                                  null)
                                              ? BorderSide(
                                                  width: 2,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryText,
                                                )
                                              : null,
                                          activeColor:
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                          checkColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: RichText(
                                        textScaler:
                                            MediaQuery.of(context).textScaler,
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: FFLocalizations.of(context)
                                                  .getText(
                                                'b6wlu1ew' /* I have read & agreed to the  */,
                                              ),
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: 12.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                            ),
                                            TextSpan(
                                              text: FFLocalizations.of(context)
                                                  .getText(
                                                'xigf307g' /* Terms & Conditions */,
                                              ),
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .bodyMedium
                                                  .override(
                                                    font: GoogleFonts.inter(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                    fontSize: 12.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                    decoration: TextDecoration
                                                        .underline,
                                                  ),
                                              mouseCursor:
                                                  SystemMouseCursors.click,
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () async {
                                                  context.pushNamed(
                                                      TermsWidget.routeName);
                                                },
                                            )
                                          ],
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                fontSize: 12.0,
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
                                        textAlign: TextAlign.start,
                                        maxLines: 2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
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
                              child: FFButtonWidget(
                                onPressed: () async {
                                  var _shouldSetState = false;
                                  if (loggedIn == true) {
                                    if (_model.checkboxValue == true) {
                                      _model.settingsResult1 =
                                          await querySettingRecordOnce(
                                        queryBuilder: (settingRecord) =>
                                            settingRecord.where(
                                          'Type',
                                          isEqualTo: 'Company',
                                        ),
                                        singleRecord: true,
                                      ).then((s) => s.firstOrNull);
                                      _shouldSetState = true;
                                      if ((_model.settingsResult1
                                                  ?.inAppPurchaseStatus ==
                                              true) &&
                                          (isiOS == true)) {
                                        final isEntitled = await revenue_cat
                                                .isEntitled('Mini Package') ??
                                            false;
                                        if (!isEntitled) {
                                          await revenue_cat.loadOfferings();
                                        }

                                        _model.mainOrderIdIosResult1 =
                                            await queryIDMapRecordOnce(
                                          queryBuilder: (iDMapRecord) =>
                                              iDMapRecord.where(
                                            'Type',
                                            isEqualTo: 'Main',
                                          ),
                                          singleRecord: true,
                                        ).then((s) => s.firstOrNull);
                                        _shouldSetState = true;

                                        var ordersRecordReference1 =
                                            OrdersRecord.collection.doc();
                                        await ordersRecordReference1
                                            .set(createOrdersRecordData(
                                          status: 'Pending',
                                          createdAt: getCurrentTimestamp,
                                          orderID:
                                              'TTORD${_model.mainOrderIdIosResult1?.orderID.toString()}',
                                          paymentID:
                                              'iOS${_model.mainOrderIdIosResult1?.orderID.toString()}${random_data.randomString(
                                            4,
                                            4,
                                            false,
                                            true,
                                            false,
                                          )}',
                                          userRef: currentUserReference,
                                          selectedPlan: updatePlanStruct(
                                            FFAppState().userCartPlan,
                                            clearUnsetFields: false,
                                            create: true,
                                          ),
                                          startDate: getCurrentTimestamp,
                                          endDate:
                                              functions.getDateForSubscription(
                                                  getCurrentTimestamp,
                                                  FFAppState()
                                                      .userCartPlan
                                                      .duration),
                                        ));
                                        _model.orderNewIos1 =
                                            OrdersRecord.getDocumentFromData(
                                                createOrdersRecordData(
                                                  status: 'Pending',
                                                  createdAt:
                                                      getCurrentTimestamp,
                                                  orderID:
                                                      'TTORD${_model.mainOrderIdIosResult1?.orderID.toString()}',
                                                  paymentID:
                                                      'iOS${_model.mainOrderIdIosResult1?.orderID.toString()}${random_data.randomString(
                                                    4,
                                                    4,
                                                    false,
                                                    true,
                                                    false,
                                                  )}',
                                                  userRef: currentUserReference,
                                                  selectedPlan:
                                                      updatePlanStruct(
                                                    FFAppState().userCartPlan,
                                                    clearUnsetFields: false,
                                                    create: true,
                                                  ),
                                                  startDate:
                                                      getCurrentTimestamp,
                                                  endDate: functions
                                                      .getDateForSubscription(
                                                          getCurrentTimestamp,
                                                          FFAppState()
                                                              .userCartPlan
                                                              .duration),
                                                ),
                                                ordersRecordReference1);
                                        _shouldSetState = true;

                                        await _model
                                            .mainOrderIdIosResult1!.reference
                                            .update({
                                          ...mapToFirestore(
                                            {
                                              'OrderID':
                                                  FieldValue.increment(1),
                                            },
                                          ),
                                        });
                                        _model.didPurchasedTab2 =
                                            await revenue_cat.purchasePackage(
                                                revenue_cat.offerings!.current!
                                                    .weekly!.identifier);
                                        _shouldSetState = true;
                                        if (_model.didPurchasedTab2!) {
                                          _model.memberCurrentDoc1 =
                                              await queryMembersRecordOnce(
                                            queryBuilder: (membersRecord) =>
                                                membersRecord.where(
                                              'UserRef',
                                              isEqualTo: currentUserReference,
                                            ),
                                            singleRecord: true,
                                          ).then((s) => s.firstOrNull);
                                          _shouldSetState = true;
                                          if ((_model.memberCurrentDoc1 !=
                                                  null) ==
                                              true) {
                                            await currentUserReference!
                                                .update(createUsersRecordData(
                                              memberStatus: true,
                                            ));
                                            if (_model.memberCurrentDoc1!
                                                    .startDate! >
                                                getCurrentTimestamp) {
                                              FFAppState()
                                                  .updateUserCartPlanStruct(
                                                (e) => e
                                                  ..startDate =
                                                      getCurrentTimestamp
                                                  ..endDate = functions
                                                      .getDateForSubscription(
                                                          getCurrentTimestamp,
                                                          FFAppState()
                                                              .userCartPlan
                                                              .duration)
                                                  ..orderRef = _model
                                                      .orderNewIos1?.reference,
                                              );

                                              await _model
                                                  .memberCurrentDoc1!.reference
                                                  .update({
                                                ...createMembersRecordData(
                                                  status: 'Publish',
                                                  startDate:
                                                      getCurrentTimestamp,
                                                  endDate: functions
                                                      .getDateForSubscription(
                                                          getCurrentTimestamp,
                                                          FFAppState()
                                                              .userCartPlan
                                                              .duration),
                                                ),
                                                ...mapToFirestore(
                                                  {
                                                    'PresentPlanInfo':
                                                        FieldValue.arrayUnion([
                                                      getPlanFirestoreData(
                                                        updatePlanStruct(
                                                          FFAppState()
                                                              .userCartPlan,
                                                          clearUnsetFields:
                                                              false,
                                                        ),
                                                        true,
                                                      )
                                                    ]),
                                                  },
                                                ),
                                              });
                                            } else {
                                              FFAppState()
                                                  .updateUserCartPlanStruct(
                                                (e) => e
                                                  ..startDate =
                                                      getCurrentTimestamp
                                                  ..endDate = functions
                                                      .getDateForSubscription(
                                                          getCurrentTimestamp,
                                                          FFAppState()
                                                              .userCartPlan
                                                              .duration)
                                                  ..orderRef = _model
                                                      .orderNewIos1?.reference,
                                              );

                                              await _model
                                                  .memberCurrentDoc1!.reference
                                                  .update({
                                                ...createMembersRecordData(
                                                  status: 'Publish',
                                                  startDate:
                                                      getCurrentTimestamp,
                                                  endDate: functions
                                                      .getDateForSubscription(
                                                          getCurrentTimestamp,
                                                          FFAppState()
                                                              .userCartPlan
                                                              .duration),
                                                ),
                                                ...mapToFirestore(
                                                  {
                                                    'PresentPlanInfo':
                                                        FieldValue.arrayUnion([
                                                      getPlanFirestoreData(
                                                        updatePlanStruct(
                                                          FFAppState()
                                                              .userCartPlan,
                                                          clearUnsetFields:
                                                              false,
                                                        ),
                                                        true,
                                                      )
                                                    ]),
                                                  },
                                                ),
                                              });
                                            }
                                          } else {
                                            FFAppState()
                                                .updateUserCartPlanStruct(
                                              (e) => e
                                                ..startDate =
                                                    getCurrentTimestamp
                                                ..endDate = functions
                                                    .getDateForSubscription(
                                                        getCurrentTimestamp,
                                                        FFAppState()
                                                            .userCartPlan
                                                            .duration)
                                                ..orderRef = _model
                                                    .orderNewIos1?.reference,
                                            );
                                            _model.idMapResul1 =
                                                await queryIDMapRecordOnce(
                                              queryBuilder: (iDMapRecord) =>
                                                  iDMapRecord.where(
                                                'Type',
                                                isEqualTo: 'Main',
                                              ),
                                              singleRecord: true,
                                            ).then((s) => s.firstOrNull);
                                            _shouldSetState = true;

                                            await currentUserReference!
                                                .update(createUsersRecordData(
                                              memberStatus: true,
                                              userMembershipId:
                                                  'TTMEM${_model.idMapResul1?.memberID.toString()}',
                                            ));

                                            await MembersRecord.collection
                                                .doc()
                                                .set({
                                              ...createMembersRecordData(
                                                status: 'Publish',
                                                createdAt: getCurrentTimestamp,
                                                userRef: currentUserReference,
                                                memberID:
                                                    'TTMEM${_model.idMapResul1?.memberID.toString()}',
                                                userInfo:
                                                    updateMemberDetailsStruct(
                                                  MemberDetailsStruct(
                                                    uid: currentUserUid,
                                                    name:
                                                        currentUserDisplayName,
                                                    email: currentUserEmail,
                                                    phone: currentPhoneNumber,
                                                  ),
                                                  clearUnsetFields: false,
                                                  create: true,
                                                ),
                                                startDate: getCurrentTimestamp,
                                                endDate: functions
                                                    .getDateForSubscription(
                                                        getCurrentTimestamp,
                                                        FFAppState()
                                                            .userCartPlan
                                                            .duration),
                                              ),
                                              ...mapToFirestore(
                                                {
                                                  'PresentPlanInfo': [
                                                    getPlanFirestoreData(
                                                      updatePlanStruct(
                                                        FFAppState()
                                                            .userCartPlan,
                                                        clearUnsetFields: false,
                                                        create: true,
                                                      ),
                                                      true,
                                                    )
                                                  ],
                                                },
                                              ),
                                            });

                                            await _model.idMapResul1!.reference
                                                .update({
                                              ...mapToFirestore(
                                                {
                                                  'MemberID':
                                                      FieldValue.increment(1),
                                                },
                                              ),
                                            });
                                          }

                                          await _model.orderNewIos1!.reference
                                              .update(createOrdersRecordData(
                                            status: 'CAPTURED',
                                            paymentType: 'RevenueCat',
                                            paymentMethod: 'iOS',
                                          ));

                                          context.goNamed(
                                            SuccessWidget.routeName,
                                            queryParameters: {
                                              'dateExp': serializeParam(
                                                functions
                                                    .getDateForSubscription(
                                                        getCurrentTimestamp,
                                                        FFAppState()
                                                            .userCartPlan
                                                            .duration),
                                                ParamType.DateTime,
                                              ),
                                            }.withoutNulls,
                                          );

                                          if (_shouldSetState)
                                            safeSetState(() {});
                                          return;
                                        } else {
                                          await _model.orderNewIos1!.reference
                                              .update(createOrdersRecordData(
                                            status: 'FAILED',
                                            paymentType: 'RevenueCat',
                                            paymentMethod: 'iOS',
                                          ));
                                          var confirmDialogResponse =
                                              await showDialog<bool>(
                                                    context: context,
                                                    builder:
                                                        (alertDialogContext) {
                                                      return WebViewAware(
                                                        child: AlertDialog(
                                                          content: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getVariableText(
                                                            enText: 'Failed',
                                                            arText: 'فشل',
                                                          )),
                                                          actions: [
                                                            TextButton(
                                                              onPressed: () =>
                                                                  Navigator.pop(
                                                                      alertDialogContext,
                                                                      false),
                                                              child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getVariableText(
                                                                enText:
                                                                    'Cancel',
                                                                arText: 'يلغي',
                                                              )),
                                                            ),
                                                            TextButton(
                                                              onPressed: () =>
                                                                  Navigator.pop(
                                                                      alertDialogContext,
                                                                      true),
                                                              child: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getVariableText(
                                                                enText:
                                                                    'Confirm',
                                                                arText: 'يتأكد',
                                                              )),
                                                            ),
                                                          ],
                                                        ),
                                                      );
                                                    },
                                                  ) ??
                                                  false;

                                          context.goNamed(
                                            FailedWidget.routeName,
                                            queryParameters: {
                                              'status': serializeParam(
                                                'FAILED',
                                                ParamType.String,
                                              ),
                                            }.withoutNulls,
                                          );

                                          if (_shouldSetState)
                                            safeSetState(() {});
                                          return;
                                        }
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              FFLocalizations.of(context)
                                                  .getVariableText(
                                                enText: 'Payment processing..',
                                                arText: 'معالجة الدفع..',
                                              ),
                                              style: TextStyle(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                              ),
                                            ),
                                            duration:
                                                Duration(milliseconds: 2000),
                                            backgroundColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                          ),
                                        );
                                        _model.forPaymentResult1 =
                                            await querySettingRecordOnce(
                                          queryBuilder: (settingRecord) =>
                                              settingRecord.where(
                                            'Type',
                                            isEqualTo: 'Company',
                                          ),
                                          singleRecord: true,
                                        ).then((s) => s.firstOrNull);
                                        _shouldSetState = true;
                                        _model.paymentApiReponse1 =
                                            await POSTMainTAPChargeAPICall.call(
                                          amount:
                                              FFAppState().userCartPlan.price,
                                          secreatKey: _model
                                                      .forPaymentResult1
                                                      ?.paymentInfo
                                                      .paymentPresentStatus ==
                                                  true
                                              ? _model
                                                  .forPaymentResult1
                                                  ?.paymentInfo
                                                  .productionSecreatKey
                                              : _model.forPaymentResult1
                                                  ?.paymentInfo.testSecreatKey,
                                          merchantid: _model.forPaymentResult1
                                              ?.paymentInfo.merchentId,
                                          clientname: valueOrDefault<String>(
                                            currentUserDisplayName,
                                            'TT',
                                          ),
                                          clientphone: valueOrDefault<String>(
                                            currentPhoneNumber,
                                            '9876543',
                                          ),
                                          clientemail: valueOrDefault<String>(
                                            currentUserEmail,
                                            'TT@mail.com',
                                          ),
                                          postURL:
                                              'https://hook.eu1.make.com/itu1xgqzwyazyczu01xdblf2o3xbzjdo',
                                          redirectURL:
                                              'https://salspace.flutterflow.app/verifypayment',
                                          url: isWeb
                                              ? 'https://proxy.vizsoft.in/https://api.tap.company/'
                                              : 'https://api.tap.company/',
                                        );

                                        _shouldSetState = true;
                                        if ((_model.paymentApiReponse1
                                                ?.succeeded ??
                                            true)) {
                                          FFAppState().TAPsecretKey = _model
                                                      .forPaymentResult1
                                                      ?.paymentInfo
                                                      .paymentPresentStatus ==
                                                  true
                                              ? _model
                                                  .forPaymentResult1!
                                                  .paymentInfo
                                                  .productionSecreatKey
                                              : _model.forPaymentResult1!
                                                  .paymentInfo.testSecreatKey;
                                          FFAppState().ChargeID =
                                              POSTMainTAPChargeAPICall.chargeId(
                                            (_model.paymentApiReponse1
                                                    ?.jsonBody ??
                                                ''),
                                          )!;
                                          FFAppState().ChargeURL =
                                              POSTMainTAPChargeAPICall
                                                  .chargeUrl(
                                            (_model.paymentApiReponse1
                                                    ?.jsonBody ??
                                                ''),
                                          )!;
                                          FFAppState().PaymentURL =
                                              POSTMainTAPChargeAPICall
                                                  .chargeUrl(
                                            (_model.paymentApiReponse1
                                                    ?.jsonBody ??
                                                ''),
                                          )!;
                                          _model.mainOrderIdResult1 =
                                              await queryIDMapRecordOnce(
                                            queryBuilder: (iDMapRecord) =>
                                                iDMapRecord.where(
                                              'Type',
                                              isEqualTo: 'Main',
                                            ),
                                            singleRecord: true,
                                          ).then((s) => s.firstOrNull);
                                          _shouldSetState = true;

                                          var ordersRecordReference2 =
                                              OrdersRecord.collection.doc();
                                          await ordersRecordReference2
                                              .set(createOrdersRecordData(
                                            status: 'Pending',
                                            createdAt: getCurrentTimestamp,
                                            orderID:
                                                'TTORD${_model.mainOrderIdResult1?.orderID.toString()}',
                                            paymentID: POSTMainTAPChargeAPICall
                                                .chargeId(
                                              (_model.paymentApiReponse1
                                                      ?.jsonBody ??
                                                  ''),
                                            ),
                                            userRef: currentUserReference,
                                            selectedPlan: updatePlanStruct(
                                              FFAppState().userCartPlan,
                                              clearUnsetFields: false,
                                              create: true,
                                            ),
                                            startDate: getCurrentTimestamp,
                                            endDate: functions
                                                .getDateForSubscription(
                                                    getCurrentTimestamp,
                                                    FFAppState()
                                                        .userCartPlan
                                                        .duration),
                                          ));
                                          _model.orderNew1 =
                                              OrdersRecord.getDocumentFromData(
                                                  createOrdersRecordData(
                                                    status: 'Pending',
                                                    createdAt:
                                                        getCurrentTimestamp,
                                                    orderID:
                                                        'TTORD${_model.mainOrderIdResult1?.orderID.toString()}',
                                                    paymentID:
                                                        POSTMainTAPChargeAPICall
                                                            .chargeId(
                                                      (_model.paymentApiReponse1
                                                              ?.jsonBody ??
                                                          ''),
                                                    ),
                                                    userRef:
                                                        currentUserReference,
                                                    selectedPlan:
                                                        updatePlanStruct(
                                                      FFAppState().userCartPlan,
                                                      clearUnsetFields: false,
                                                      create: true,
                                                    ),
                                                    startDate:
                                                        getCurrentTimestamp,
                                                    endDate: functions
                                                        .getDateForSubscription(
                                                            getCurrentTimestamp,
                                                            FFAppState()
                                                                .userCartPlan
                                                                .duration),
                                                  ),
                                                  ordersRecordReference2);
                                          _shouldSetState = true;

                                          await _model
                                              .mainOrderIdResult1!.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'OrderID':
                                                    FieldValue.increment(1),
                                              },
                                            ),
                                          });

                                          context.goNamed(
                                              VerifyPaymentWidget.routeName);

                                          if (_shouldSetState)
                                            safeSetState(() {});
                                          return;
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                FFLocalizations.of(context)
                                                    .getVariableText(
                                                  enText:
                                                      'Payment processing failed...',
                                                  arText: 'فشل معالجة الدفع...',
                                                ),
                                                style: TextStyle(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                ),
                                              ),
                                              duration:
                                                  Duration(milliseconds: 4000),
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondary,
                                            ),
                                          );
                                          if (_shouldSetState)
                                            safeSetState(() {});
                                          return;
                                        }
                                      }
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            FFLocalizations.of(context)
                                                .getVariableText(
                                              enText:
                                                  'Please accept terms and conditions',
                                              arText:
                                                  'يرجى قبول الشروط والأحكام',
                                            ),
                                            style: TextStyle(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                            ),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondary,
                                        ),
                                      );
                                      if (_shouldSetState) safeSetState(() {});
                                      return;
                                    }
                                  } else {
                                    context.goNamed(
                                      SigninWidget.routeName,
                                      extra: <String, dynamic>{
                                        '__transition_info__': TransitionInfo(
                                          hasTransition: true,
                                          transitionType:
                                              PageTransitionType.fade,
                                          duration: Duration(milliseconds: 0),
                                        ),
                                      },
                                    );

                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  }

                                  if (_shouldSetState) safeSetState(() {});
                                },
                                text: valueOrDefault<String>(
                                  FFLocalizations.of(context).getVariableText(
                                    enText: () {
                                      if (checkoutTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .sectionTypeTitle
                                              .en !=
                                          '') {
                                        return checkoutTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .sectionTypeTitle
                                            .en;
                                      } else if (checkoutTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .sectionTypeTitle
                                              .en !=
                                          '') {
                                        return checkoutTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .sectionTypeTitle
                                            .en;
                                      } else {
                                        return checkoutTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContent
                                            .sectionTypeTitle;
                                      }
                                    }(),
                                    arText: () {
                                      if (checkoutTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .sectionTypeTitle
                                              .ar !=
                                          '') {
                                        return checkoutTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .sectionTypeTitle
                                            .ar;
                                      } else if (checkoutTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .sectionTypeTitle
                                              .ar !=
                                          '') {
                                        return checkoutTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .sectionTypeTitle
                                            .ar;
                                      } else {
                                        return checkoutTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContent
                                            .sectionTypeTitle;
                                      }
                                    }(),
                                  ),
                                  'Place Order',
                                ),
                                options: FFButtonOptions(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  height: 65.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      24.0, 0.0, 24.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: Color(0x00202178),
                                  textStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                        color: Colors.white,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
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
                          ].divide(SizedBox(height: 16.0)),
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
