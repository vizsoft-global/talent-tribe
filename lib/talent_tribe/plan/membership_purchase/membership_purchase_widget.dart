import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/components/blank_loading/blank_loading_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'membership_purchase_model.dart';
export 'membership_purchase_model.dart';

class MembershipPurchaseWidget extends StatefulWidget {
  const MembershipPurchaseWidget({super.key});

  static String routeName = 'MembershipPurchase';
  static String routePath = '/membershipPurchase';

  @override
  State<MembershipPurchaseWidget> createState() =>
      _MembershipPurchaseWidgetState();
}

class _MembershipPurchaseWidgetState extends State<MembershipPurchaseWidget> {
  late MembershipPurchaseModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MembershipPurchaseModel());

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
          isEqualTo: 'membershippurchase',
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
        List<TranslationRecord> membershipPurchaseTranslationRecordList =
            snapshot.data!;

        return Title(
            title: 'MembershipPurchase',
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
                  title: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      FlutterFlowIconButton(
                        borderColor: FlutterFlowTheme.of(context).alternate,
                        borderRadius: 100.0,
                        borderWidth: 1.0,
                        buttonSize: 40.0,
                        fillColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                        icon: Icon(
                          Icons.arrow_back_rounded,
                          color: FlutterFlowTheme.of(context).primaryText,
                          size: 24.0,
                        ),
                        onPressed: () async {
                          context.pushNamed(HomeWidget.routeName);
                        },
                      ),
                      Text(
                        valueOrDefault<String>(
                          FFLocalizations.of(context).getVariableText(
                            enText: () {
                              if (membershipPurchaseTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentCustom
                                      .pageTitle
                                      .en !=
                                  '') {
                                return membershipPurchaseTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentCustom
                                    .pageTitle
                                    .en;
                              } else if (membershipPurchaseTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentAuto
                                      .pageTitle
                                      .en !=
                                  '') {
                                return membershipPurchaseTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentAuto
                                    .pageTitle
                                    .en;
                              } else {
                                return membershipPurchaseTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContent
                                    .pageTitle;
                              }
                            }(),
                            arText: () {
                              if (membershipPurchaseTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentCustom
                                      .pageTitle
                                      .ar !=
                                  '') {
                                return membershipPurchaseTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentCustom
                                    .pageTitle
                                    .ar;
                              } else if (membershipPurchaseTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentAuto
                                      .pageTitle
                                      .ar !=
                                  '') {
                                return membershipPurchaseTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentAuto
                                    .pageTitle
                                    .ar;
                              } else {
                                return membershipPurchaseTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContent
                                    .pageTitle;
                              }
                            }(),
                          ),
                          'Talent Tribe Plus',
                        ),
                        style: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .override(
                              font: GoogleFonts.inter(
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).primaryText,
                              fontSize: 16.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .headlineMedium
                                  .fontStyle,
                            ),
                      ),
                      FlutterFlowIconButton(
                        borderColor: FlutterFlowTheme.of(context).alternate,
                        borderRadius: 100.0,
                        buttonSize: 40.0,
                        fillColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.all(24.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color(0xFF2426A3),
                                  borderRadius: BorderRadius.circular(24.0),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          24.0, 24.0, 4.0, 0.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(0.0),
                                              child: SvgPicture.asset(
                                                'assets/images/membership.svg',
                                                width: 140.0,
                                                height: 80.0,
                                                fit: BoxFit.contain,
                                                alignment: Alignment(-1.0, 0.0),
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 20.0, 0.0),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(0.0),
                                              child: SvgPicture.asset(
                                                'assets/images/membershipLogo.svg',
                                                width: 120.0,
                                                height: 30.0,
                                                fit: BoxFit.contain,
                                                alignment: Alignment(1.0, 0.0),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 0.0, 16.0, 16.0),
                                      child: FutureBuilder<List<PlanRecord>>(
                                        future: queryPlanRecordOnce(
                                          queryBuilder: (planRecord) =>
                                              planRecord.where(
                                            'Status',
                                            isEqualTo: 'Publish',
                                          ),
                                        ),
                                        builder: (context, snapshot) {
                                          // Customize what your widget looks like when it's loading.
                                          if (!snapshot.hasData) {
                                            return Center(
                                              child: SizedBox(
                                                width: 20.0,
                                                height: 20.0,
                                                child:
                                                    CircularProgressIndicator(
                                                  valueColor:
                                                      AlwaysStoppedAnimation<
                                                          Color>(
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                  ),
                                                ),
                                              ),
                                            );
                                          }
                                          List<PlanRecord>
                                              listViewPlanRecordList =
                                              snapshot.data!;

                                          return ListView.builder(
                                            padding: EdgeInsets.zero,
                                            primary: false,
                                            shrinkWrap: true,
                                            scrollDirection: Axis.vertical,
                                            itemCount:
                                                listViewPlanRecordList.length,
                                            itemBuilder:
                                                (context, listViewIndex) {
                                              final listViewPlanRecord =
                                                  listViewPlanRecordList[
                                                      listViewIndex];
                                              return Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        8.0, 0.0, 0.0, 0.0),
                                                child: InkWell(
                                                  splashColor:
                                                      Colors.transparent,
                                                  focusColor:
                                                      Colors.transparent,
                                                  hoverColor:
                                                      Colors.transparent,
                                                  highlightColor:
                                                      Colors.transparent,
                                                  onTap: () async {
                                                    FFAppState().userCartPlan =
                                                        PlanStruct();
                                                    _model.membershipResult1 =
                                                        await queryMembersRecordOnce(
                                                      queryBuilder:
                                                          (membersRecord) =>
                                                              membersRecord
                                                                  .where(
                                                                    'Status',
                                                                    isEqualTo:
                                                                        'Publish',
                                                                  )
                                                                  .where(
                                                                    'UserRef',
                                                                    isEqualTo:
                                                                        currentUserReference,
                                                                  )
                                                                  .where(
                                                                    'EndDate',
                                                                    isLessThanOrEqualTo:
                                                                        getCurrentTimestamp,
                                                                  ),
                                                      singleRecord: true,
                                                    ).then((s) =>
                                                            s.firstOrNull);
                                                    if ((_model.membershipResult1 !=
                                                            null) ==
                                                        true) {
                                                      await showDialog(
                                                        context: context,
                                                        builder:
                                                            (alertDialogContext) {
                                                          return WebViewAware(
                                                            child: AlertDialog(
                                                              title: Text(
                                                                  '${FFLocalizations.of(context).getVariableText(
                                                                enText:
                                                                    'You have a Active Membership plan (',
                                                                arText:
                                                                    'لديك خطة عضوية نشطة (',
                                                              )}${_model.membershipResult1?.presentPlanInfo.lastOrNull?.name}${FFLocalizations.of(context).getVariableText(
                                                                enText: ' )',
                                                                arText: ')',
                                                              )}'),
                                                              content: Text(
                                                                  '${FFLocalizations.of(context).getVariableText(
                                                                enText: '( ',
                                                                arText: '(',
                                                              )}${_model.membershipResult1?.memberID}${FFLocalizations.of(context).getVariableText(
                                                                enText:
                                                                    ' ), Plan ends on : ',
                                                                arText:
                                                                    ')، تنتهي الخطة في:',
                                                              )}${dateTimeFormat(
                                                                "yMMMd",
                                                                _model
                                                                    .membershipResult1
                                                                    ?.endDate,
                                                                locale: FFLocalizations.of(
                                                                        context)
                                                                    .languageCode,
                                                              )}'),
                                                              actions: [
                                                                TextButton(
                                                                  onPressed: () =>
                                                                      Navigator.pop(
                                                                          alertDialogContext),
                                                                  child: Text(FFLocalizations.of(
                                                                          context)
                                                                      .getVariableText(
                                                                    enText:
                                                                        'Ok',
                                                                    arText:
                                                                        'نعم',
                                                                  )),
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        },
                                                      );
                                                      FFAppState()
                                                              .userCartPlan =
                                                          PlanStruct(
                                                        name: listViewPlanRecord
                                                            .name,
                                                        id: listViewPlanRecord
                                                            .id,
                                                        price:
                                                            listViewPlanRecord
                                                                .price,
                                                        salesPrice:
                                                            listViewPlanRecord
                                                                .salesPrice,
                                                        salesType:
                                                            listViewPlanRecord
                                                                .salesType,
                                                        duration:
                                                            listViewPlanRecord
                                                                .duration,
                                                        tagName:
                                                            listViewPlanRecord
                                                                .tagName,
                                                        description:
                                                            listViewPlanRecord
                                                                .description,
                                                        planRef:
                                                            listViewPlanRecord
                                                                .reference,
                                                        nameAutoTranslate:
                                                            listViewPlanRecord
                                                                .nameAutoTranslate,
                                                        nameCustomTranslate:
                                                            listViewPlanRecord
                                                                .nameCustomTranslate,
                                                        descriptionAutoTranslate:
                                                            listViewPlanRecord
                                                                .descriptionAutoTranslate,
                                                        descriptionCustomTranslate:
                                                            listViewPlanRecord
                                                                .descriptionCustomTranslate,
                                                        salesTypeAutoTranslate:
                                                            listViewPlanRecord
                                                                .salesTypeAutoTranslate,
                                                        salesTypeCustomTranslate:
                                                            listViewPlanRecord
                                                                .salesTypeCustomTranslate,
                                                        tagNameAutoTranslate:
                                                            listViewPlanRecord
                                                                .tagNameAutoTranslate,
                                                        tagNameCustomTranslate:
                                                            listViewPlanRecord
                                                                .tagNameCustomTranslate,
                                                      );
                                                    } else {
                                                      FFAppState()
                                                              .userCartPlan =
                                                          PlanStruct(
                                                        name: listViewPlanRecord
                                                            .name,
                                                        id: listViewPlanRecord
                                                            .id,
                                                        price:
                                                            listViewPlanRecord
                                                                .price,
                                                        salesPrice:
                                                            listViewPlanRecord
                                                                .salesPrice,
                                                        salesType:
                                                            listViewPlanRecord
                                                                .salesType,
                                                        duration:
                                                            listViewPlanRecord
                                                                .duration,
                                                        tagName:
                                                            listViewPlanRecord
                                                                .tagName,
                                                        description:
                                                            listViewPlanRecord
                                                                .description,
                                                        planRef:
                                                            listViewPlanRecord
                                                                .reference,
                                                        nameAutoTranslate:
                                                            listViewPlanRecord
                                                                .nameAutoTranslate,
                                                        descriptionAutoTranslate:
                                                            listViewPlanRecord
                                                                .descriptionAutoTranslate,
                                                        salesTypeAutoTranslate:
                                                            listViewPlanRecord
                                                                .salesTypeAutoTranslate,
                                                        tagNameAutoTranslate:
                                                            listViewPlanRecord
                                                                .tagNameAutoTranslate,
                                                        nameCustomTranslate:
                                                            listViewPlanRecord
                                                                .nameCustomTranslate,
                                                        descriptionCustomTranslate:
                                                            listViewPlanRecord
                                                                .descriptionCustomTranslate,
                                                        salesTypeCustomTranslate:
                                                            listViewPlanRecord
                                                                .salesTypeCustomTranslate,
                                                        tagNameCustomTranslate:
                                                            listViewPlanRecord
                                                                .tagNameCustomTranslate,
                                                      );
                                                    }

                                                    context.pushNamed(
                                                        CheckoutWidget
                                                            .routeName);

                                                    safeSetState(() {});
                                                  },
                                                  child: Container(
                                                    height: 105.0,
                                                    child: Stack(
                                                      children: [
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 1.0),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        0.0,
                                                                        24.0,
                                                                        0.0),
                                                            child: Container(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              height: 80.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color:
                                                                    valueOrDefault<
                                                                        Color>(
                                                                  FFAppState()
                                                                              .userCartPlan
                                                                              .id ==
                                                                          listViewPlanRecord
                                                                              .id
                                                                      ? FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground
                                                                      : FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                                border:
                                                                    Border.all(
                                                                  color: FFAppState()
                                                                              .userCartPlan
                                                                              .id ==
                                                                          listViewPlanRecord
                                                                              .id
                                                                      ? Color(
                                                                          0xFFFCBD48)
                                                                      : Color(
                                                                          0xFFFCBD48),
                                                                ),
                                                              ),
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsets
                                                                        .all(
                                                                            16.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: [
                                                                    Expanded(
                                                                      child:
                                                                          RichText(
                                                                        textScaler:
                                                                            MediaQuery.of(context).textScaler,
                                                                        text:
                                                                            TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                              text: FFLocalizations.of(context).getVariableText(
                                                                                enText: () {
                                                                                  if (listViewPlanRecord.nameCustomTranslate.en != '') {
                                                                                    return listViewPlanRecord.nameCustomTranslate.en;
                                                                                  } else if (listViewPlanRecord.nameAutoTranslate.en != '') {
                                                                                    return listViewPlanRecord.nameAutoTranslate.en;
                                                                                  } else {
                                                                                    return listViewPlanRecord.name;
                                                                                  }
                                                                                }(),
                                                                                arText: () {
                                                                                  if (listViewPlanRecord.nameCustomTranslate.ar != '') {
                                                                                    return listViewPlanRecord.nameCustomTranslate.ar;
                                                                                  } else if (listViewPlanRecord.nameAutoTranslate.ar != '') {
                                                                                    return listViewPlanRecord.nameAutoTranslate.ar;
                                                                                  } else {
                                                                                    return listViewPlanRecord.name;
                                                                                  }
                                                                                }(),
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).headlineSmall.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FontWeight.bold,
                                                                                      fontStyle: FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                                                                                    ),
                                                                                    color: Color(0xFF21237E),
                                                                                    fontSize: 18.0,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.bold,
                                                                                    fontStyle: FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                                                                                  ),
                                                                            )
                                                                          ],
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                fontSize: 14.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                        maxLines:
                                                                            1,
                                                                      ),
                                                                    ),
                                                                    Column(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .center,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children:
                                                                          [
                                                                        RichText(
                                                                          textScaler:
                                                                              MediaQuery.of(context).textScaler,
                                                                          text:
                                                                              TextSpan(
                                                                            children: [
                                                                              TextSpan(
                                                                                text: listViewPlanRecord.price.toString(),
                                                                                style: FlutterFlowTheme.of(context).headlineSmall.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FontWeight.bold,
                                                                                        fontStyle: FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                                                                                      ),
                                                                                      color: Color(0xFF21237E),
                                                                                      fontSize: 20.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.bold,
                                                                                      fontStyle: FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                                                                                    ),
                                                                              ),
                                                                              TextSpan(
                                                                                text: FFLocalizations.of(context).getText(
                                                                                  'l3nepfau' /* KD */,
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).headlineSmall.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FontWeight.normal,
                                                                                        fontStyle: FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                                                                                      ),
                                                                                      color: Color(0xFF21237E),
                                                                                      fontSize: 20.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.normal,
                                                                                      fontStyle: FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                                                                                    ),
                                                                              )
                                                                            ],
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: Color(0xFF21237E),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                        RichText(
                                                                          textScaler:
                                                                              MediaQuery.of(context).textScaler,
                                                                          text:
                                                                              TextSpan(
                                                                            children: [
                                                                              TextSpan(
                                                                                text: listViewPlanRecord.duration.toString(),
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FontWeight.bold,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      color: Color(0xFF21237E),
                                                                                      fontSize: 12.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.bold,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                              TextSpan(
                                                                                text: FFLocalizations.of(context).getText(
                                                                                  '925fhly8' /*  Days */,
                                                                                ),
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      color: Color(0xFF21237E),
                                                                                      fontSize: 12.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              )
                                                                            ],
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: Color(0xFF21237E),
                                                                                  fontSize: 12.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                      ].divide(SizedBox(
                                                                              height: 4.0)),
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      width:
                                                                          16.0)),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Container(
                                                          height: 50.0,
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .center,
                                                            children: [
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            16.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                child:
                                                                    Container(
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: FFAppState().userCartPlan.id ==
                                                                            listViewPlanRecord
                                                                                .id
                                                                        ? Color(
                                                                            0xFFEFA871)
                                                                        : Color(
                                                                            0xFFE07C5E),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            4.0),
                                                                  ),
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            8.0,
                                                                            4.0,
                                                                            8.0,
                                                                            4.0),
                                                                    child: Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getVariableText(
                                                                        enText:
                                                                            () {
                                                                          if (listViewPlanRecord.tagNameCustomTranslate.en !=
                                                                              '') {
                                                                            return listViewPlanRecord.tagNameCustomTranslate.en;
                                                                          } else if (listViewPlanRecord.tagNameAutoTranslate.en !=
                                                                              '') {
                                                                            return listViewPlanRecord.tagNameAutoTranslate.en;
                                                                          } else {
                                                                            return listViewPlanRecord.name;
                                                                          }
                                                                        }(),
                                                                        arText:
                                                                            () {
                                                                          if (listViewPlanRecord.tagNameCustomTranslate.ar !=
                                                                              '') {
                                                                            return listViewPlanRecord.tagNameCustomTranslate.ar;
                                                                          } else if (listViewPlanRecord.tagNameAutoTranslate.ar !=
                                                                              '') {
                                                                            return listViewPlanRecord.tagNameAutoTranslate.ar;
                                                                          } else {
                                                                            return listViewPlanRecord.name;
                                                                          }
                                                                        }(),
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondaryBackground,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              if (listViewPlanRecord
                                                                      .salesType !=
                                                                  'None')
                                                                ClipOval(
                                                                  child:
                                                                      Container(
                                                                    width: 50.0,
                                                                    height:
                                                                        50.0,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: FFAppState().userCartPlan.id ==
                                                                              listViewPlanRecord
                                                                                  .id
                                                                          ? Color(
                                                                              0xFFEFA871)
                                                                          : Color(
                                                                              0xFFE07C5E),
                                                                      shape: BoxShape
                                                                          .circle,
                                                                    ),
                                                                    child:
                                                                        Align(
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                      child:
                                                                          Text(
                                                                        listViewPlanRecord.salesType ==
                                                                                'Discount'
                                                                            ? '${listViewPlanRecord.salesPrice.toString()}%'
                                                                            : '${listViewPlanRecord.salesPrice.toString()} KD',
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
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
                                              );
                                            },
                                          );
                                        },
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 16.0, 16.0, 24.0),
                                      child: Text(
                                        valueOrDefault<String>(
                                          FFLocalizations.of(context)
                                              .getVariableText(
                                            enText: () {
                                              if (membershipPurchaseTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageDescription
                                                      .en !=
                                                  '') {
                                                return membershipPurchaseTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageDescription
                                                    .en;
                                              } else if (membershipPurchaseTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageDescription
                                                      .en !=
                                                  '') {
                                                return membershipPurchaseTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageDescription
                                                    .en;
                                              } else {
                                                return membershipPurchaseTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContent
                                                    .pageDescription;
                                              }
                                            }(),
                                            arText: () {
                                              if (membershipPurchaseTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageDescription
                                                      .ar !=
                                                  '') {
                                                return membershipPurchaseTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageDescription
                                                    .ar;
                                              } else if (membershipPurchaseTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageDescription
                                                      .ar !=
                                                  '') {
                                                return membershipPurchaseTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageDescription
                                                    .ar;
                                              } else {
                                                return membershipPurchaseTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContent
                                                    .pageDescription;
                                              }
                                            }(),
                                          ),
                                          'We push the plus members to employers on priority to get a good job at the earliest!',
                                        ),
                                        textAlign: TextAlign.center,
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
                                              color: Color(0x4CFFFFFF),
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
                                    ),
                                  ],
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
            ));
      },
    );
  }
}
