import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_language_selector.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/components/logout/logout_widget.dart';
import '/talent_tribe/components/navbar/navbar_widget.dart';
import '/talent_tribe/users/profile_edit/edit_education_comp/edit_education_comp_widget.dart';
import '/talent_tribe/users/profile_edit/edit_work_comp/edit_work_comp_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'profile_model.dart';
export 'profile_model.dart';

class ProfileWidget extends StatefulWidget {
  const ProfileWidget({super.key});

  static String routeName = 'Profile';
  static String routePath = '/profile';

  @override
  State<ProfileWidget> createState() => _ProfileWidgetState();
}

class _ProfileWidgetState extends State<ProfileWidget> {
  late ProfileModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfileModel());

    _model.expandableExpandableController1 =
        ExpandableController(initialExpanded: false)
          ..addListener(() => safeSetState(() {}));
    _model.expandableExpandableController2 =
        ExpandableController(initialExpanded: false)
          ..addListener(() => safeSetState(() {}));
    _model.expandableExpandableController3 =
        ExpandableController(initialExpanded: false)
          ..addListener(() => safeSetState(() {}));
    _model.expandableExpandableController4 =
        ExpandableController(initialExpanded: false)
          ..addListener(() => safeSetState(() {}));
    _model.expandableExpandableController5 =
        ExpandableController(initialExpanded: false)
          ..addListener(() => safeSetState(() {}));
    _model.expandableExpandableController6 =
        ExpandableController(initialExpanded: false)
          ..addListener(() => safeSetState(() {}));
    _model.expandableExpandableController7 =
        ExpandableController(initialExpanded: false)
          ..addListener(() => safeSetState(() {}));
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
          isEqualTo: 'profile',
        ),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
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
        List<TranslationRecord> profileTranslationRecordList = snapshot.data!;

        return Title(
            title: 'Profile',
            color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
            child: GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
                FocusManager.instance.primaryFocus?.unfocus();
              },
              child: Scaffold(
                key: scaffoldKey,
                backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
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
                        buttonSize: 40.0,
                        fillColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                        icon: Icon(
                          Icons.arrow_back,
                          color: FlutterFlowTheme.of(context).primaryText,
                          size: 24.0,
                        ),
                        onPressed: () async {
                          context.safePop();
                        },
                      ),
                      Expanded(
                        child: Text(
                          FFLocalizations.of(context).getVariableText(
                            enText: () {
                              if (profileTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentCustom
                                      .pageTitle
                                      .en !=
                                  '') {
                                return profileTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentCustom
                                    .pageTitle
                                    .en;
                              } else if (profileTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentAuto
                                      .pageTitle
                                      .en !=
                                  '') {
                                return profileTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentAuto
                                    .pageTitle
                                    .en;
                              } else {
                                return profileTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContent
                                    .pageTitle;
                              }
                            }(),
                            arText: () {
                              if (profileTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentCustom
                                      .pageTitle
                                      .ar !=
                                  '') {
                                return profileTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentCustom
                                    .pageTitle
                                    .ar;
                              } else if (profileTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentAuto
                                      .pageTitle
                                      .ar !=
                                  '') {
                                return profileTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentAuto
                                    .pageTitle
                                    .ar;
                              } else {
                                return profileTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContent
                                    .pageTitle;
                              }
                            }(),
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
                                color: FlutterFlowTheme.of(context).primaryText,
                                fontSize: 16.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontStyle,
                              ),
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
                        'assets/images/Appbar-Bg.jpg',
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
                        padding: EdgeInsetsDirectional.fromSTEB(
                            0.0, 0.0, 0.0, 100.0),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Padding(
                                padding: EdgeInsets.all(valueOrDefault<double>(
                                  MediaQuery.sizeOf(context).width <
                                          kBreakpointMedium
                                      ? 16.0
                                      : 24.0,
                                  0.0,
                                )),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 16.0),
                                      child: Stack(
                                        children: [
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(3.0, 0.0, 0.0, 0.0),
                                              child: Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        1.0,
                                                height: 120.0,
                                                decoration: BoxDecoration(
                                                  image: DecorationImage(
                                                    fit: BoxFit.cover,
                                                    image: Image.asset(
                                                      'assets/images/Mask_group.jpg',
                                                    ).image,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.only(
                                                    topLeft:
                                                        Radius.circular(24.0),
                                                    topRight:
                                                        Radius.circular(24.0),
                                                  ),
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
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  1.0, -1.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 24.0, 24.0, 0.0),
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
                                                    await showModalBottomSheet(
                                                      isScrollControlled: true,
                                                      backgroundColor:
                                                          Colors.transparent,
                                                      enableDrag: false,
                                                      context: context,
                                                      builder: (context) {
                                                        return WebViewAware(
                                                          child:
                                                              GestureDetector(
                                                            onTap: () {
                                                              FocusScope.of(
                                                                      context)
                                                                  .unfocus();
                                                              FocusManager
                                                                  .instance
                                                                  .primaryFocus
                                                                  ?.unfocus();
                                                            },
                                                            child: Padding(
                                                              padding: MediaQuery
                                                                  .viewInsetsOf(
                                                                      context),
                                                              child:
                                                                  LogoutWidget(),
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    ).then((value) =>
                                                        safeSetState(() {}));
                                                  },
                                                  child: Icon(
                                                    Icons.logout,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryBackground,
                                                    size: 20.0,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          Align(
                                            alignment:
                                                AlignmentDirectional(1.0, -1.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 16.0, 16.0, 0.0),
                                              child: FFButtonWidget(
                                                onPressed: () async {
                                                  var _shouldSetState = false;
                                                  FFAppState().UserCreation =
                                                      UsercreationStruct();
                                                  _model.countryRslt1 =
                                                      await CountryListCall
                                                          .call(
                                                    url: isWeb
                                                        ? 'https://proxy.vizsoft.in/https://api.countrystatecity.in/'
                                                        : 'https://api.countrystatecity.in/',
                                                  );

                                                  _shouldSetState = true;
                                                  if ((_model.countryRslt1
                                                          ?.succeeded ??
                                                      true)) {
                                                    _model.isoInitialRslt1 =
                                                        await actions.isoRetrun(
                                                      CountryListCall.name(
                                                        (_model.countryRslt1
                                                                ?.jsonBody ??
                                                            ''),
                                                      )?.toList(),
                                                      CountryListCall.iso(
                                                        (_model.countryRslt1
                                                                ?.jsonBody ??
                                                            ''),
                                                      )?.toList(),
                                                      valueOrDefault<String>(
                                                        currentUserDocument
                                                            ?.userCurrentInfo
                                                            .countryName,
                                                        'Kuwait',
                                                      ),
                                                    );
                                                    _shouldSetState = true;
                                                    FFAppState()
                                                        .updateUserCreationStruct(
                                                      (e) => e
                                                        ..updateUserLocation(
                                                          (e) => e
                                                            ..updateLocationList(
                                                              (e) => e
                                                                ..countryList =
                                                                    CountryListCall
                                                                            .name(
                                                                  (_model.countryRslt1
                                                                          ?.jsonBody ??
                                                                      ''),
                                                                )!
                                                                        .toList()
                                                                ..countryISOList =
                                                                    CountryListCall
                                                                            .iso(
                                                                  (_model.countryRslt1
                                                                          ?.jsonBody ??
                                                                      ''),
                                                                )!
                                                                        .toList(),
                                                            )
                                                            ..countryName =
                                                                valueOrDefault<
                                                                    String>(
                                                              currentUserDocument
                                                                  ?.userCurrentInfo
                                                                  .countryName,
                                                              'Kuwait',
                                                            )
                                                            ..countryISO = _model
                                                                .isoInitialRslt1,
                                                        ),
                                                    );
                                                    _model.sateResult1 =
                                                        await StateListCall
                                                            .call(
                                                      countryISO: _model
                                                          .isoInitialRslt1,
                                                      url: isWeb
                                                          ? 'https://proxy.vizsoft.in/https://api.countrystatecity.in/'
                                                          : 'https://api.countrystatecity.in/',
                                                    );

                                                    _shouldSetState = true;
                                                    if ((_model.sateResult1
                                                            ?.succeeded ??
                                                        true)) {
                                                      FFAppState()
                                                          .updateUserCreationStruct(
                                                        (e) => e
                                                          ..updateUserLocation(
                                                            (e) => e
                                                              ..updateLocationList(
                                                                (e) => e
                                                                  ..stateList =
                                                                      StateListCall
                                                                              .name(
                                                                    (_model.sateResult1
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  )!
                                                                          .toList()
                                                                  ..stateISOList =
                                                                      StateListCall
                                                                              .iso(
                                                                    (_model.sateResult1
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  )!
                                                                          .toList(),
                                                              ),
                                                          )
                                                          ..userLocationPreferenceList =
                                                              LocationListStruct(
                                                            stateList:
                                                                StateListCall
                                                                    .name(
                                                              (_model.sateResult1
                                                                      ?.jsonBody ??
                                                                  ''),
                                                            ),
                                                            stateISOList:
                                                                StateListCall
                                                                    .iso(
                                                              (_model.sateResult1
                                                                      ?.jsonBody ??
                                                                  ''),
                                                            ),
                                                            countryList:
                                                                CountryListCall
                                                                    .name(
                                                              (_model.countryRslt1
                                                                      ?.jsonBody ??
                                                                  ''),
                                                            ),
                                                            countryISOList:
                                                                CountryListCall
                                                                    .iso(
                                                              (_model.countryRslt1
                                                                      ?.jsonBody ??
                                                                  ''),
                                                            ),
                                                          ),
                                                      );

                                                      context.pushNamed(
                                                          ProfileEditWidget
                                                              .routeName);

                                                      if (_shouldSetState)
                                                        safeSetState(() {});
                                                      return;
                                                    } else {
                                                      await showDialog(
                                                        context: context,
                                                        builder:
                                                            (alertDialogContext) {
                                                          return WebViewAware(
                                                            child: AlertDialog(
                                                              content: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getVariableText(
                                                                enText:
                                                                    'State api error..',
                                                                arText:
                                                                    'خطأ في واجهة برمجة التطبيقات الخاصة بالولاية..',
                                                              )),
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
                                                      if (_shouldSetState)
                                                        safeSetState(() {});
                                                      return;
                                                    }
                                                  } else {
                                                    await showDialog(
                                                      context: context,
                                                      builder:
                                                          (alertDialogContext) {
                                                        return WebViewAware(
                                                          child: AlertDialog(
                                                            content: Text(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                              enText:
                                                                  'country api error',
                                                              arText:
                                                                  'خطأ في واجهة برمجة التطبيقات الخاصة بالبلد',
                                                            )),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext),
                                                                child: Text(FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                                  enText: 'Ok',
                                                                  arText: 'نعم',
                                                                )),
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      },
                                                    );
                                                    if (_shouldSetState)
                                                      safeSetState(() {});
                                                    return;
                                                  }

                                                  if (_shouldSetState)
                                                    safeSetState(() {});
                                                },
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getVariableText(
                                                  enText: () {
                                                    if (profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageSubtitle
                                                            .en !=
                                                        '') {
                                                      return profileTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageSubtitle
                                                          .en;
                                                    } else if (profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageSubtitle
                                                            .en !=
                                                        '') {
                                                      return profileTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageSubtitle
                                                          .en;
                                                    } else {
                                                      return profileTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContent
                                                          .pageSubtitle;
                                                    }
                                                  }(),
                                                  arText: () {
                                                    if (profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageSubtitle
                                                            .ar !=
                                                        '') {
                                                      return profileTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageSubtitle
                                                          .ar;
                                                    } else if (profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageSubtitle
                                                            .ar !=
                                                        '') {
                                                      return profileTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageSubtitle
                                                          .ar;
                                                    } else {
                                                      return profileTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContent
                                                          .pageSubtitle;
                                                    }
                                                  }(),
                                                ),
                                                icon: FaIcon(
                                                  FaIconData(const IconData(
                                                      /* edit */ 0xf044,
                                                      fontFamily:
                                                          'FontAwesomeRegular',
                                                      fontPackage:
                                                          'font_awesome_flutter')),
                                                  size: 18.0,
                                                ),
                                                options: FFButtonOptions(
                                                  height: 35.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          24.0, 0.0, 24.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  iconColor: Color(0xFF222381),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .titleSmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF222381),
                                                        fontSize: 12.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontStyle,
                                                      ),
                                                  elevation: 0.0,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          24.0),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 90.0, 0.0, 0.0),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryBackground,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            100.0),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.all(6.0),
                                                    child: AuthUserStreamWidget(
                                                      builder: (context) =>
                                                          Container(
                                                        width: 80.0,
                                                        height: 80.0,
                                                        clipBehavior:
                                                            Clip.antiAlias,
                                                        decoration:
                                                            BoxDecoration(
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        child:
                                                            CachedNetworkImage(
                                                          fadeInDuration:
                                                              Duration(
                                                                  milliseconds:
                                                                      200),
                                                          fadeOutDuration:
                                                              Duration(
                                                                  milliseconds:
                                                                      200),
                                                          imageUrl:
                                                              valueOrDefault<
                                                                  String>(
                                                            () {
                                                              if (currentUserPhoto !=
                                                                  '') {
                                                                return currentUserPhoto;
                                                              } else if (currentUserDocument
                                                                      ?.personal
                                                                      .gender ==
                                                                  'Male') {
                                                                return 'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/talent-tribe-bmgk15/assets/xjhyg3zy1ojt/Male_Icon.jpg';
                                                              } else if (currentUserDocument
                                                                      ?.personal
                                                                      .gender ==
                                                                  'Female') {
                                                                return 'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/talent-tribe-bmgk15/assets/eg4m6v7y2iis/image_(7).png';
                                                              } else {
                                                                return 'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/talent-tribe-bmgk15/assets/s07rng71up5e/default.png';
                                                              }
                                                            }(),
                                                            'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/talent-tribe-bmgk15/assets/s07rng71up5e/default.png',
                                                          ),
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    if (responsiveVisibility(
                                                      context: context,
                                                      phone: false,
                                                      tablet: false,
                                                      tabletLandscape: false,
                                                      desktop: false,
                                                    ))
                                                      AuthUserStreamWidget(
                                                        builder: (context) =>
                                                            Text(
                                                          '${currentUserDocument?.userCurrentInfo.cityName}, ${currentUserDocument?.userCurrentInfo.stateName}',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                                fontSize: 14.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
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
                                                      AuthUserStreamWidget(
                                                        builder: (context) =>
                                                            Text(
                                                          currentPhoneNumber,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                                fontSize: 14.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    AuthUserStreamWidget(
                                                      builder: (context) =>
                                                          RichText(
                                                        textScaler:
                                                            MediaQuery.of(
                                                                    context)
                                                                .textScaler,
                                                        text: TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text: currentUserDocument!
                                                                  .personal
                                                                  .namePrefix,
                                                              style:
                                                                  TextStyle(),
                                                            ),
                                                            TextSpan(
                                                              text: FFLocalizations
                                                                      .of(context)
                                                                  .getText(
                                                                'glbelmf4' /*   */,
                                                              ),
                                                              style:
                                                                  TextStyle(),
                                                            ),
                                                            TextSpan(
                                                              text:
                                                                  currentUserDisplayName,
                                                              style:
                                                                  TextStyle(),
                                                            )
                                                          ],
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                                fontSize: 16.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ].divide(SizedBox(width: 8.0)),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (profileTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionType
                                                  .en !=
                                              '') {
                                            return profileTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .sectionType
                                                .en;
                                          } else if (profileTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionType
                                                  .en !=
                                              '') {
                                            return profileTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .sectionType
                                                .en;
                                          } else {
                                            return profileTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .sectionType;
                                          }
                                        }(),
                                        arText: () {
                                          if (profileTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionType
                                                  .ar !=
                                              '') {
                                            return profileTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .sectionType
                                                .ar;
                                          } else if (profileTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionType
                                                  .ar !=
                                              '') {
                                            return profileTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .sectionType
                                                .ar;
                                          } else {
                                            return profileTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .sectionType;
                                          }
                                        }(),
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                    AuthUserStreamWidget(
                                      builder: (context) => Text(
                                        currentUserDocument!.personal.bio,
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
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              fontSize: 12.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                              lineHeight: 1.5,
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
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              context.pushNamed(
                                                  MyOrdersWidget.routeName);
                                            },
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.4,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                borderRadius:
                                                    BorderRadius.circular(16.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.all(16.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'fvi7oq1g' /* Profile
completion */
                                                          ,
                                                        ),
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              font: GoogleFonts
                                                                  .inter(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              fontSize: 16.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                      ),
                                                    ),
                                                    RichText(
                                                      textScaler:
                                                          MediaQuery.of(context)
                                                              .textScaler,
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text: FFLocalizations
                                                                    .of(context)
                                                                .getText(
                                                              '791zphu4' /* 8/10 */,
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  fontSize:
                                                                      20.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                          TextSpan(
                                                            text: FFLocalizations
                                                                    .of(context)
                                                                .getText(
                                                              '1g8h9kbg' /*  Completed */,
                                                            ),
                                                            style: TextStyle(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryText,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontSize: 12.0,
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
                                                  ].divide(
                                                      SizedBox(height: 24.0)),
                                                ),
                                              ),
                                            ),
                                          ),
                                          InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              context.pushNamed(
                                                  MyOrdersWidget.routeName);
                                            },
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.4,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                borderRadius:
                                                    BorderRadius.circular(16.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.all(16.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'tr67iy62' /* Jobs
Selected */
                                                          ,
                                                        ),
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              font: GoogleFonts
                                                                  .inter(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              fontSize: 16.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                      ),
                                                    ),
                                                    RichText(
                                                      textScaler:
                                                          MediaQuery.of(context)
                                                              .textScaler,
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text: FFLocalizations
                                                                    .of(context)
                                                                .getText(
                                                              'l440bihk' /* 6 Jobs */,
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  fontSize:
                                                                      20.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                          TextSpan(
                                                            text: FFLocalizations
                                                                    .of(context)
                                                                .getText(
                                                              '6307yx3p' /*  So far */,
                                                            ),
                                                            style: TextStyle(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryText,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontSize: 12.0,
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
                                                  ].divide(
                                                      SizedBox(height: 24.0)),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    FutureBuilder<int>(
                                      future: queryMembersRecordCount(
                                        queryBuilder: (membersRecord) =>
                                            membersRecord
                                                .where(
                                                  'UserRef',
                                                  isEqualTo:
                                                      currentUserReference,
                                                )
                                                .where(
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
                                              child: CircularProgressIndicator(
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
                                        int wrapCount = snapshot.data!;

                                        return Wrap(
                                          spacing: 0.0,
                                          runSpacing: 0.0,
                                          alignment: WrapAlignment.start,
                                          crossAxisAlignment:
                                              WrapCrossAlignment.start,
                                          direction: Axis.horizontal,
                                          runAlignment: WrapAlignment.start,
                                          verticalDirection:
                                              VerticalDirection.down,
                                          clipBehavior: Clip.none,
                                          children: [
                                            if (wrapCount > 0)
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 10.0),
                                                child: Text(
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (profileTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionTypeTitle
                                                              .en !=
                                                          '') {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .en;
                                                      } else if (profileTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionTypeTitle
                                                              .en !=
                                                          '') {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .en;
                                                      } else {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContent
                                                            .sectionTypeTitle;
                                                      }
                                                    }(),
                                                    arText: () {
                                                      if (profileTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionTypeTitle
                                                              .ar !=
                                                          '') {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .ar;
                                                      } else if (profileTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionTypeTitle
                                                              .ar !=
                                                          '') {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .ar;
                                                      } else {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContent
                                                            .sectionTypeTitle;
                                                      }
                                                    }(),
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
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                            if (wrapCount > 0)
                                              InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  context.pushNamed(
                                                      MyMembershipWidget
                                                          .routeName);
                                                },
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryBackground,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16.0),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.all(16.0),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        FlutterFlowIconButton(
                                                          borderColor: Colors
                                                              .transparent,
                                                          borderRadius: 100.0,
                                                          buttonSize: 50.0,
                                                          fillColor:
                                                              Color(0xFFF8F8F8),
                                                          icon: Icon(
                                                            Icons.group,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                            size: 24.0,
                                                          ),
                                                          onPressed: () {
                                                            print(
                                                                'IconButton pressed ...');
                                                          },
                                                        ),
                                                        Expanded(
                                                          child: Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getVariableText(
                                                              enText: () {
                                                                if (profileTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionSubType
                                                                        .en !=
                                                                    '') {
                                                                  return profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Header')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .sectionSubType
                                                                      .en;
                                                                } else if (profileTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionSubType
                                                                        .en !=
                                                                    '') {
                                                                  return profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Header')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .sectionSubType
                                                                      .en;
                                                                } else {
                                                                  return profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Header')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContent
                                                                      .sectionSubType;
                                                                }
                                                              }(),
                                                              arText: () {
                                                                if (profileTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionSubType
                                                                        .ar !=
                                                                    '') {
                                                                  return profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Header')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .sectionSubType
                                                                      .ar;
                                                                } else if (profileTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionSubType
                                                                        .ar !=
                                                                    '') {
                                                                  return profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Header')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .sectionSubType
                                                                      .ar;
                                                                } else {
                                                                  return profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Header')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContent
                                                                      .sectionSubType;
                                                                }
                                                              }(),
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          width: 16.0)),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                          ],
                                        );
                                      },
                                    ),
                                    InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        context.pushNamed(
                                            MyOrdersWidget.routeName);
                                      },
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(16.0),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(16.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              FlutterFlowIconButton(
                                                borderColor: Colors.transparent,
                                                borderRadius: 100.0,
                                                buttonSize: 50.0,
                                                fillColor: Color(0xFFF8F8F8),
                                                icon: Icon(
                                                  Icons
                                                      .format_list_bulleted_sharp,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  size: 24.0,
                                                ),
                                                onPressed: () {
                                                  print(
                                                      'IconButton pressed ...');
                                                },
                                              ),
                                              Expanded(
                                                child: Text(
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (profileTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageDescription
                                                              .en !=
                                                          '') {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageDescription
                                                            .en;
                                                      } else if (profileTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageDescription
                                                              .en !=
                                                          '') {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageDescription
                                                            .en;
                                                      } else {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContent
                                                            .pageDescription;
                                                      }
                                                    }(),
                                                    arText: () {
                                                      if (profileTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageDescription
                                                              .ar !=
                                                          '') {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageDescription
                                                            .ar;
                                                      } else if (profileTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageDescription
                                                              .ar !=
                                                          '') {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageDescription
                                                            .ar;
                                                      } else {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContent
                                                            .pageDescription;
                                                      }
                                                    }(),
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
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w600,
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
                                    Text(
                                      FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (profileTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageTitle
                                                  .en !=
                                              '') {
                                            return profileTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageTitle
                                                .en;
                                          } else if (profileTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageTitle
                                                  .en !=
                                              '') {
                                            return profileTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageTitle
                                                .en;
                                          } else {
                                            return profileTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageTitle;
                                          }
                                        }(),
                                        arText: () {
                                          if (profileTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageTitle
                                                  .ar !=
                                              '') {
                                            return profileTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageTitle
                                                .ar;
                                          } else if (profileTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageTitle
                                                  .ar !=
                                              '') {
                                            return profileTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageTitle
                                                .ar;
                                          } else {
                                            return profileTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageTitle;
                                          }
                                        }(),
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                    Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(16.0),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(16.0),
                                        child: Container(
                                          width: double.infinity,
                                          color: Color(0x00000000),
                                          child: ExpandableNotifier(
                                            controller: _model
                                                .expandableExpandableController1,
                                            child: ExpandablePanel(
                                              header: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  FlutterFlowIconButton(
                                                    borderRadius: 100.0,
                                                    buttonSize: 50.0,
                                                    fillColor:
                                                        Color(0xFFF8F8F8),
                                                    icon: Icon(
                                                      FFIcons.kvector19,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      size: 24.0,
                                                    ),
                                                    onPressed: () {
                                                      print(
                                                          'IconButton pressed ...');
                                                    },
                                                  ),
                                                  Expanded(
                                                    child: Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        enText: () {
                                                          if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageSubtitle
                                                                  .en !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageSubtitle
                                                                .en;
                                                          } else if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageSubtitle
                                                                  .en !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageSubtitle
                                                                .en;
                                                          } else {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContent
                                                                .pageSubtitle;
                                                          }
                                                        }(),
                                                        arText: () {
                                                          if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageSubtitle
                                                                  .ar !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageSubtitle
                                                                .ar;
                                                          } else if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageSubtitle
                                                                  .ar !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageSubtitle
                                                                .ar;
                                                          } else {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContent
                                                                .pageSubtitle;
                                                          }
                                                        }(),
                                                      ),
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ),
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      FFAppState()
                                                          .updateUserCreationStruct(
                                                        (e) => e
                                                          ..personal =
                                                              currentUserDocument
                                                                  ?.personal,
                                                      );

                                                      context.pushNamed(
                                                          EditBioWidget
                                                              .routeName);
                                                    },
                                                    child: FaIcon(
                                                      FaIconData(const IconData(
                                                          /* edit */ 0xf044,
                                                          fontFamily:
                                                              'FontAwesomeRegular',
                                                          fontPackage:
                                                              'font_awesome_flutter')),
                                                      color: Color(0xFF2526A4),
                                                      size: 18.0,
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 16.0)),
                                              ),
                                              collapsed: Container(),
                                              expanded: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Divider(
                                                    thickness: 1.0,
                                                    color: Color(0xFFDEE1E7),
                                                  ),
                                                  AuthUserStreamWidget(
                                                    builder: (context) => Text(
                                                      currentUserDocument!
                                                          .personal.bio,
                                                      textAlign:
                                                          TextAlign.start,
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
                                                                    .secondaryText,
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
                                                                lineHeight: 1.5,
                                                              ),
                                                    ),
                                                  ),
                                                ]
                                                    .divide(
                                                        SizedBox(height: 12.0))
                                                    .addToStart(
                                                        SizedBox(height: 12.0)),
                                              ),
                                              theme: ExpandableThemeData(
                                                tapHeaderToExpand: true,
                                                tapBodyToExpand: false,
                                                tapBodyToCollapse: false,
                                                headerAlignment:
                                                    ExpandablePanelHeaderAlignment
                                                        .center,
                                                hasIcon: true,
                                                expandIcon: Icons
                                                    .keyboard_arrow_down_sharp,
                                                collapseIcon: Icons
                                                    .keyboard_arrow_up_sharp,
                                                iconSize: 24.0,
                                                iconColor: Color(0xFF2526A4),
                                                iconPadding:
                                                    EdgeInsets.all(4.0),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(16.0),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(16.0),
                                        child: Container(
                                          width: double.infinity,
                                          color: Color(0x00000000),
                                          child: ExpandableNotifier(
                                            controller: _model
                                                .expandableExpandableController2,
                                            child: ExpandablePanel(
                                              header: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  FlutterFlowIconButton(
                                                    borderColor:
                                                        Colors.transparent,
                                                    borderRadius: 100.0,
                                                    buttonSize: 50.0,
                                                    fillColor:
                                                        Color(0xFFF8F8F8),
                                                    icon: Icon(
                                                      Icons.insert_emoticon,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      size: 24.0,
                                                    ),
                                                    onPressed: () {
                                                      print(
                                                          'IconButton pressed ...');
                                                    },
                                                  ),
                                                  Expanded(
                                                    child: Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        enText: () {
                                                          if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageDescription
                                                                  .en !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageDescription
                                                                .en;
                                                          } else if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageDescription
                                                                  .en !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageDescription
                                                                .en;
                                                          } else {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContent
                                                                .pageDescription;
                                                          }
                                                        }(),
                                                        arText: () {
                                                          if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageDescription
                                                                  .ar !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageDescription
                                                                .ar;
                                                          } else if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageDescription
                                                                  .ar !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageDescription
                                                                .ar;
                                                          } else {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContent
                                                                .pageDescription;
                                                          }
                                                        }(),
                                                      ),
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ),
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      context.pushNamed(
                                                          ProfileEditWidget
                                                              .routeName);
                                                    },
                                                    child: FaIcon(
                                                      FaIconData(const IconData(
                                                          /* edit */ 0xf044,
                                                          fontFamily:
                                                              'FontAwesomeRegular',
                                                          fontPackage:
                                                              'font_awesome_flutter')),
                                                      color: Color(0xFF2526A4),
                                                      size: 18.0,
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 16.0)),
                                              ),
                                              collapsed: Container(),
                                              expanded: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Divider(
                                                    thickness: 1.0,
                                                    color: Color(0xFFDEE1E7),
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getVariableText(
                                                              enText: () {
                                                                if (profileTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Content')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionType
                                                                        .en !=
                                                                    '') {
                                                                  return profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Content')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .sectionType
                                                                      .en;
                                                                } else if (profileTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Content')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionType
                                                                        .en !=
                                                                    '') {
                                                                  return profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Content')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .sectionType
                                                                      .en;
                                                                } else {
                                                                  return profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Content')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContent
                                                                      .sectionType;
                                                                }
                                                              }(),
                                                              arText: () {
                                                                if (profileTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Content')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionType
                                                                        .ar !=
                                                                    '') {
                                                                  return profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Content')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .sectionType
                                                                      .ar;
                                                                } else if (profileTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Content')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionType
                                                                        .ar !=
                                                                    '') {
                                                                  return profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Content')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .sectionType
                                                                      .ar;
                                                                } else {
                                                                  return profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Content')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContent
                                                                      .sectionType;
                                                                }
                                                              }(),
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                  lineHeight:
                                                                      1.5,
                                                                ),
                                                          ),
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    -1.0, -1.0),
                                                            child:
                                                                AuthUserStreamWidget(
                                                              builder:
                                                                  (context) =>
                                                                      Text(
                                                                currentUserDocument!
                                                                    .personal
                                                                    .fullName,
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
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
                                                                      lineHeight:
                                                                          1.5,
                                                                    ),
                                                              ),
                                                            ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            height: 8.0)),
                                                      ),
                                                      Expanded(
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      -1.0,
                                                                      -1.0),
                                                              child: Text(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                                  enText: () {
                                                                    if (profileTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .sectionTypeTitle
                                                                            .en !=
                                                                        '') {
                                                                      return profileTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionTypeTitle
                                                                          .en;
                                                                    } else if (profileTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .sectionTypeTitle
                                                                            .en !=
                                                                        '') {
                                                                      return profileTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionTypeTitle
                                                                          .en;
                                                                    } else {
                                                                      return profileTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContent
                                                                          .sectionTypeTitle;
                                                                    }
                                                                  }(),
                                                                  arText: () {
                                                                    if (profileTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .sectionTypeTitle
                                                                            .ar !=
                                                                        '') {
                                                                      return profileTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionTypeTitle
                                                                          .ar;
                                                                    } else if (profileTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .sectionTypeTitle
                                                                            .ar !=
                                                                        '') {
                                                                      return profileTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionTypeTitle
                                                                          .ar;
                                                                    } else {
                                                                      return profileTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContent
                                                                          .sectionTypeTitle;
                                                                    }
                                                                  }(),
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryText,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                      lineHeight:
                                                                          1.5,
                                                                    ),
                                                              ),
                                                            ),
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      -1.0,
                                                                      -1.0),
                                                              child:
                                                                  AuthUserStreamWidget(
                                                                builder:
                                                                    (context) =>
                                                                        Text(
                                                                  currentUserDocument!
                                                                      .personal
                                                                      .email,
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryText,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                        lineHeight:
                                                                            1.5,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          ].divide(SizedBox(
                                                              height: 8.0)),
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    0.0,
                                                                    8.0),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Expanded(
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .start,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getVariableText(
                                                                      enText:
                                                                          () {
                                                                        if (profileTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionSubType.en !=
                                                                            '') {
                                                                          return profileTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentCustom
                                                                              .sectionSubType
                                                                              .en;
                                                                        } else if (profileTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionSubType.en !=
                                                                            '') {
                                                                          return profileTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentAuto
                                                                              .sectionSubType
                                                                              .en;
                                                                        } else {
                                                                          return profileTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContent
                                                                              .sectionSubType;
                                                                        }
                                                                      }(),
                                                                      arText:
                                                                          () {
                                                                        if (profileTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionSubType.ar !=
                                                                            '') {
                                                                          return profileTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentCustom
                                                                              .sectionSubType
                                                                              .ar;
                                                                        } else if (profileTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionSubType.ar !=
                                                                            '') {
                                                                          return profileTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentAuto
                                                                              .sectionSubType
                                                                              .ar;
                                                                        } else {
                                                                          return profileTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContent
                                                                              .sectionSubType;
                                                                        }
                                                                      }(),
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primaryText,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                          lineHeight:
                                                                              1.5,
                                                                        ),
                                                                  ),
                                                                  Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                    child:
                                                                        AuthUserStreamWidget(
                                                                      builder:
                                                                          (context) =>
                                                                              Text(
                                                                        currentUserDocument!
                                                                            .personal
                                                                            .gender,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).secondaryText,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              lineHeight: 1.5,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    height:
                                                                        8.0)),
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                    child: Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getVariableText(
                                                                        enText:
                                                                            () {
                                                                          if (profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en !=
                                                                              '') {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en;
                                                                          } else if (profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en !=
                                                                              '') {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en;
                                                                          } else {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                          }
                                                                        }(),
                                                                        arText:
                                                                            () {
                                                                          if (profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar !=
                                                                              '') {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar;
                                                                          } else if (profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar !=
                                                                              '') {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar;
                                                                          } else {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                          }
                                                                        }(),
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.bold,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).primaryText,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            lineHeight:
                                                                                1.5,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                    child:
                                                                        AuthUserStreamWidget(
                                                                      builder:
                                                                          (context) =>
                                                                              Text(
                                                                        dateTimeFormat(
                                                                          "d/M/y",
                                                                          currentUserDocument!
                                                                              .personal
                                                                              .dateofBirth!,
                                                                          locale:
                                                                              FFLocalizations.of(context).languageCode,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).secondaryText,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              lineHeight: 1.5,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    height:
                                                                        8.0)),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    0.0,
                                                                    8.0),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Expanded(
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                    child: Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getVariableText(
                                                                        enText:
                                                                            () {
                                                                          if (profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en !=
                                                                              '') {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en;
                                                                          } else if (profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en !=
                                                                              '') {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en;
                                                                          } else {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                          }
                                                                        }(),
                                                                        arText:
                                                                            () {
                                                                          if (profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar !=
                                                                              '') {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar;
                                                                          } else if (profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar !=
                                                                              '') {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar;
                                                                          } else {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                          }
                                                                        }(),
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.bold,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).primaryText,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            lineHeight:
                                                                                1.5,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                    child:
                                                                        AuthUserStreamWidget(
                                                                      builder:
                                                                          (context) =>
                                                                              Text(
                                                                        currentPhoneNumber,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).secondaryText,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              lineHeight: 1.5,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    height:
                                                                        8.0)),
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                    child: Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getVariableText(
                                                                        enText:
                                                                            () {
                                                                          if (profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.sectionType.en !=
                                                                              '') {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.sectionType.en;
                                                                          } else if (profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.sectionType.en !=
                                                                              '') {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.sectionType.en;
                                                                          } else {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContent.sectionType;
                                                                          }
                                                                        }(),
                                                                        arText:
                                                                            () {
                                                                          if (profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.sectionType.ar !=
                                                                              '') {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.sectionType.ar;
                                                                          } else if (profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.sectionType.ar !=
                                                                              '') {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.sectionType.ar;
                                                                          } else {
                                                                            return profileTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContent.sectionType;
                                                                          }
                                                                        }(),
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.bold,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).primaryText,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            lineHeight:
                                                                                1.5,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                    child:
                                                                        AuthUserStreamWidget(
                                                                      builder:
                                                                          (context) =>
                                                                              Text(
                                                                        currentUserDocument!
                                                                            .personal
                                                                            .nationality,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).secondaryText,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              lineHeight: 1.5,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    height:
                                                                        8.0)),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 8.0)),
                                                  ),
                                                ]
                                                    .divide(
                                                        SizedBox(height: 12.0))
                                                    .addToStart(
                                                        SizedBox(height: 14.0)),
                                              ),
                                              theme: ExpandableThemeData(
                                                tapHeaderToExpand: true,
                                                tapBodyToExpand: false,
                                                tapBodyToCollapse: false,
                                                headerAlignment:
                                                    ExpandablePanelHeaderAlignment
                                                        .center,
                                                hasIcon: true,
                                                expandIcon: Icons
                                                    .keyboard_arrow_down_sharp,
                                                collapseIcon: Icons
                                                    .keyboard_arrow_up_sharp,
                                                iconSize: 24.0,
                                                iconColor: Color(0xFF2526A4),
                                                iconPadding:
                                                    EdgeInsets.all(4.0),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(16.0),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(16.0),
                                        child: Container(
                                          width: double.infinity,
                                          color: Color(0x00000000),
                                          child: ExpandableNotifier(
                                            controller: _model
                                                .expandableExpandableController3,
                                            child: ExpandablePanel(
                                              header: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  FlutterFlowIconButton(
                                                    borderColor:
                                                        Colors.transparent,
                                                    borderRadius: 100.0,
                                                    buttonSize: 50.0,
                                                    fillColor:
                                                        Color(0xFFF8F8F8),
                                                    icon: Icon(
                                                      FFIcons.kvector21,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      size: 20.0,
                                                    ),
                                                    onPressed: () {
                                                      print(
                                                          'IconButton pressed ...');
                                                    },
                                                  ),
                                                  Expanded(
                                                    child: Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        enText: () {
                                                          if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageTitle
                                                                  .en !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageTitle
                                                                .en;
                                                          } else if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageTitle
                                                                  .en !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageTitle
                                                                .en;
                                                          } else {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContent
                                                                .pageTitle;
                                                          }
                                                        }(),
                                                        arText: () {
                                                          if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageTitle
                                                                  .ar !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageTitle
                                                                .ar;
                                                          } else if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageTitle
                                                                  .ar !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageTitle
                                                                .ar;
                                                          } else {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContent
                                                                .pageTitle;
                                                          }
                                                        }(),
                                                      ),
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ),
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      FFAppState()
                                                          .updateUserCreationStruct(
                                                        (e) => e
                                                          ..skills =
                                                              (currentUserDocument
                                                                          ?.skills
                                                                          .toList() ??
                                                                      [])
                                                                  .toList(),
                                                      );

                                                      context.pushNamed(
                                                          EditSkillsWidget
                                                              .routeName);
                                                    },
                                                    child: FaIcon(
                                                      FaIconData(const IconData(
                                                          /* edit */ 0xf044,
                                                          fontFamily:
                                                              'FontAwesomeRegular',
                                                          fontPackage:
                                                              'font_awesome_flutter')),
                                                      color: Color(0xFF2526A4),
                                                      size: 18.0,
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 16.0)),
                                              ),
                                              collapsed: Container(),
                                              expanded: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Divider(
                                                    thickness: 1.0,
                                                    color: Color(0xFFDEE1E7),
                                                  ),
                                                  AuthUserStreamWidget(
                                                    builder: (context) =>
                                                        Builder(
                                                      builder: (context) {
                                                        final skillList =
                                                            (currentUserDocument
                                                                        ?.skills
                                                                        .toList() ??
                                                                    [])
                                                                .toList()
                                                                .take(8)
                                                                .toList();

                                                        return Wrap(
                                                          spacing: 8.0,
                                                          runSpacing: 8.0,
                                                          alignment:
                                                              WrapAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              WrapCrossAlignment
                                                                  .start,
                                                          direction:
                                                              Axis.horizontal,
                                                          runAlignment:
                                                              WrapAlignment
                                                                  .start,
                                                          verticalDirection:
                                                              VerticalDirection
                                                                  .down,
                                                          clipBehavior:
                                                              Clip.none,
                                                          children: List.generate(
                                                              skillList.length,
                                                              (skillListIndex) {
                                                            final skillListItem =
                                                                skillList[
                                                                    skillListIndex];
                                                            return FFButtonWidget(
                                                              onPressed: () {
                                                                print(
                                                                    'Button pressed ...');
                                                              },
                                                              text:
                                                                  skillListItem
                                                                      .name,
                                                              options:
                                                                  FFButtonOptions(
                                                                height: 45.0,
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        24.0,
                                                                        0.0,
                                                                        24.0,
                                                                        0.0),
                                                                iconPadding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                                textStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleSmall
                                                                          .fontStyle,
                                                                    ),
                                                                elevation: 3.0,
                                                                borderSide:
                                                                    BorderSide(
                                                                  color: Colors
                                                                      .transparent,
                                                                  width: 1.0,
                                                                ),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                            );
                                                          }),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                  if ((currentUserDocument
                                                                  ?.skills
                                                                  .toList() ??
                                                              [])
                                                          .length ==
                                                      0)
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.0, 0.0),
                                                      child:
                                                          AuthUserStreamWidget(
                                                        builder: (context) =>
                                                            Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            '2ngs5wsi' /* N/A */,
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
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
                                                    ),
                                                ]
                                                    .divide(
                                                        SizedBox(height: 12.0))
                                                    .addToStart(
                                                        SizedBox(height: 14.0)),
                                              ),
                                              theme: ExpandableThemeData(
                                                tapHeaderToExpand: false,
                                                tapBodyToExpand: false,
                                                tapBodyToCollapse: false,
                                                headerAlignment:
                                                    ExpandablePanelHeaderAlignment
                                                        .center,
                                                hasIcon: true,
                                                expandIcon: Icons
                                                    .keyboard_arrow_down_sharp,
                                                collapseIcon: Icons
                                                    .keyboard_arrow_up_sharp,
                                                iconSize: 24.0,
                                                iconColor: Color(0xFF2526A4),
                                                iconPadding:
                                                    EdgeInsets.all(4.0),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(16.0),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(16.0),
                                        child: Container(
                                          width: double.infinity,
                                          color: Color(0x00000000),
                                          child: ExpandableNotifier(
                                            controller: _model
                                                .expandableExpandableController4,
                                            child: ExpandablePanel(
                                              header: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  FlutterFlowIconButton(
                                                    borderColor:
                                                        Colors.transparent,
                                                    borderRadius: 100.0,
                                                    buttonSize: 50.0,
                                                    fillColor:
                                                        Color(0xFFF8F8F8),
                                                    icon: Icon(
                                                      FFIcons.kvector18,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      size: 20.0,
                                                    ),
                                                    onPressed: () {
                                                      print(
                                                          'IconButton pressed ...');
                                                    },
                                                  ),
                                                  Expanded(
                                                    child: Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        enText: () {
                                                          if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageSubtitle
                                                                  .en !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageSubtitle
                                                                .en;
                                                          } else if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageSubtitle
                                                                  .en !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageSubtitle
                                                                .en;
                                                          } else {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContent
                                                                .pageSubtitle;
                                                          }
                                                        }(),
                                                        arText: () {
                                                          if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageSubtitle
                                                                  .ar !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageSubtitle
                                                                .ar;
                                                          } else if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageSubtitle
                                                                  .ar !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageSubtitle
                                                                .ar;
                                                          } else {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContent
                                                                .pageSubtitle;
                                                          }
                                                        }(),
                                                      ),
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ),
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      FFAppState()
                                                          .updateUserCreationStruct(
                                                        (e) => e
                                                          ..experinces =
                                                              (currentUserDocument
                                                                          ?.experince
                                                                          .toList() ??
                                                                      [])
                                                                  .toList(),
                                                      );

                                                      context.pushNamed(
                                                        EditWorkWidget
                                                            .routeName,
                                                        extra: <String,
                                                            dynamic>{
                                                          '__transition_info__':
                                                              TransitionInfo(
                                                            hasTransition: true,
                                                            transitionType:
                                                                PageTransitionType
                                                                    .fade,
                                                            duration: Duration(
                                                                milliseconds:
                                                                    0),
                                                          ),
                                                        },
                                                      );
                                                    },
                                                    child: Icon(
                                                      Icons.add_circle_outline,
                                                      color: Color(0xFF2526A4),
                                                      size: 20.0,
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 16.0)),
                                              ),
                                              collapsed: Container(),
                                              expanded: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Divider(
                                                    thickness: 1.0,
                                                    color: Color(0xFFDEE1E7),
                                                  ),
                                                  if (currentUserDocument
                                                          ?.workingStatus
                                                          .status ==
                                                      'active')
                                                    AuthUserStreamWidget(
                                                      builder: (context) =>
                                                          Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        0.0,
                                                                        0.0,
                                                                        8.0),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Expanded(
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .start,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Text(
                                                                        FFLocalizations.of(context)
                                                                            .getVariableText(
                                                                          enText:
                                                                              () {
                                                                            if (profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContentCustom.pageDescription.en !=
                                                                                '') {
                                                                              return profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContentCustom.pageDescription.en;
                                                                            } else if (profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContentAuto.pageDescription.en !=
                                                                                '') {
                                                                              return profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContentAuto.pageDescription.en;
                                                                            } else {
                                                                              return profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContent.pageDescription;
                                                                            }
                                                                          }(),
                                                                          arText:
                                                                              () {
                                                                            if (profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContentCustom.pageDescription.ar !=
                                                                                '') {
                                                                              return profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContentCustom.pageDescription.ar;
                                                                            } else if (profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContentAuto.pageDescription.ar !=
                                                                                '') {
                                                                              return profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContentAuto.pageDescription.ar;
                                                                            } else {
                                                                              return profileTranslationRecordList.where((e) => e.type == 'Footer').toList().firstOrNull?.translateContent.pageDescription;
                                                                            }
                                                                          }(),
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.bold,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).primaryText,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.bold,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              lineHeight: 1.5,
                                                                            ),
                                                                      ),
                                                                      Align(
                                                                        alignment: AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                        child:
                                                                            Text(
                                                                          '${currentUserDocument?.workingStatus.totalExperience.toString()} years',
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).secondaryText,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                lineHeight: 1.5,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        height:
                                                                            8.0)),
                                                                  ),
                                                                ),
                                                                Expanded(
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .start,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Text(
                                                                        valueOrDefault<
                                                                            String>(
                                                                          FFLocalizations.of(context)
                                                                              .getVariableText(
                                                                            enText:
                                                                                () {
                                                                              if (profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentCustom.sectionType.en == '') {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentCustom.sectionType.en;
                                                                              } else if (profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentAuto.sectionType.en == '') {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentAuto.sectionType.en;
                                                                              } else {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContent.sectionType;
                                                                              }
                                                                            }(),
                                                                            arText:
                                                                                () {
                                                                              if (profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentCustom.sectionType.ar != '') {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentCustom.sectionType.ar;
                                                                              } else if (profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentAuto.sectionType.ar != '') {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentAuto.sectionType.ar;
                                                                              } else {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContent.sectionType;
                                                                              }
                                                                            }(),
                                                                          ),
                                                                          'Current CTC',
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.bold,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).primaryText,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.bold,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              lineHeight: 1.5,
                                                                            ),
                                                                      ),
                                                                      Align(
                                                                        alignment: AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                        child:
                                                                            Text(
                                                                          '${currentUserDocument?.workingStatus.currency} ${currentUserDocument?.workingStatus.ctc.toString()}',
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).secondaryText,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                lineHeight: 1.5,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        height:
                                                                            8.0)),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        0.0,
                                                                        0.0,
                                                                        8.0),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                if ((currentUserDocument
                                                                            ?.workingStatus
                                                                            .status ==
                                                                        'active') &&
                                                                    (currentUserDocument
                                                                            ?.workingStatus
                                                                            .noticeStatus ==
                                                                        true))
                                                                  Expanded(
                                                                    child:
                                                                        Column(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children:
                                                                          [
                                                                        Align(
                                                                          alignment: AlignmentDirectional(
                                                                              -1.0,
                                                                              -1.0),
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getVariableText(
                                                                              enText: () {
                                                                                if (profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en != '') {
                                                                                  return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en;
                                                                                } else if (profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en != '') {
                                                                                  return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en;
                                                                                } else {
                                                                                  return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                                }
                                                                              }(),
                                                                              arText: () {
                                                                                if (profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar != '') {
                                                                                  return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar;
                                                                                } else if (profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar != '') {
                                                                                  return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar;
                                                                                } else {
                                                                                  return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                                }
                                                                              }(),
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.bold,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: FlutterFlowTheme.of(context).primaryText,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.bold,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  lineHeight: 1.5,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                        Align(
                                                                          alignment: AlignmentDirectional(
                                                                              -1.0,
                                                                              -1.0),
                                                                          child:
                                                                              Text(
                                                                            valueOrDefault<String>(
                                                                              '${currentUserDocument?.workingStatus.noticePeriod.toString()} Days',
                                                                              '-',
                                                                            ),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  color: FlutterFlowTheme.of(context).secondaryText,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  lineHeight: 1.5,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                      ].divide(SizedBox(
                                                                              height: 8.0)),
                                                                    ),
                                                                  ),
                                                                Expanded(
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Align(
                                                                        alignment: AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getVariableText(
                                                                            enText:
                                                                                () {
                                                                              if (profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentCustom.sectionSubType.en != '') {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentCustom.sectionSubType.en;
                                                                              } else if (profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentAuto.sectionSubType.en != '') {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentAuto.sectionSubType.en;
                                                                              } else {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContent.sectionSubType;
                                                                              }
                                                                            }(),
                                                                            arText:
                                                                                () {
                                                                              if (profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentCustom.sectionSubType.ar != '') {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentCustom.sectionSubType.ar;
                                                                              } else if (profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentAuto.sectionSubType.ar != '') {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentAuto.sectionSubType.ar;
                                                                              } else {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContent.sectionSubType;
                                                                              }
                                                                            }(),
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.bold,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).primaryText,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.bold,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                lineHeight: 1.5,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      Align(
                                                                        alignment: AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                        child:
                                                                            Text(
                                                                          valueOrDefault<
                                                                              String>(
                                                                            currentUserDocument?.workingStatus.employmentType,
                                                                            '-',
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).secondaryText,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                lineHeight: 1.5,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        height:
                                                                            8.0)),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        0.0,
                                                                        0.0,
                                                                        8.0),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Expanded(
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Align(
                                                                        alignment: AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getVariableText(
                                                                            enText:
                                                                                () {
                                                                              if (profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentCustom.pageTitle.en != '') {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentCustom.pageTitle.en;
                                                                              } else if (profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentAuto.pageTitle.en != '') {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentAuto.pageTitle.en;
                                                                              } else {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContent.pageTitle;
                                                                              }
                                                                            }(),
                                                                            arText:
                                                                                () {
                                                                              if (profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentCustom.pageTitle.ar != '') {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentCustom.pageTitle.ar;
                                                                              } else if (profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentAuto.pageTitle.ar != '') {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContentAuto.pageTitle.ar;
                                                                              } else {
                                                                                return profileTranslationRecordList.where((e) => e.type == 'Personal_info_one').toList().firstOrNull?.translateContent.pageTitle;
                                                                              }
                                                                            }(),
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.bold,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).primaryText,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.bold,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                lineHeight: 1.5,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      Align(
                                                                        alignment: AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                        child:
                                                                            Text(
                                                                          valueOrDefault<
                                                                              String>(
                                                                            currentUserDocument?.workingStatus.careerDomains,
                                                                            '-',
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).secondaryText,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                lineHeight: 1.5,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        height:
                                                                            8.0)),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            height: 8.0)),
                                                      ),
                                                    ),
                                                  if (currentUserDocument
                                                          ?.workingStatus
                                                          .status ==
                                                      'active')
                                                    AuthUserStreamWidget(
                                                      builder: (context) =>
                                                          Divider(
                                                        thickness: 1.0,
                                                        color:
                                                            Color(0xFFDEE1E7),
                                                      ),
                                                    ),
                                                  AuthUserStreamWidget(
                                                    builder: (context) =>
                                                        Builder(
                                                      builder: (context) {
                                                        final experenceList =
                                                            (currentUserDocument
                                                                        ?.experince
                                                                        .toList() ??
                                                                    [])
                                                                .toList();

                                                        return ListView
                                                            .separated(
                                                          padding:
                                                              EdgeInsets.zero,
                                                          primary: false,
                                                          shrinkWrap: true,
                                                          scrollDirection:
                                                              Axis.vertical,
                                                          itemCount:
                                                              experenceList
                                                                  .length,
                                                          separatorBuilder: (_,
                                                                  __) =>
                                                              SizedBox(
                                                                  height: 16.0),
                                                          itemBuilder: (context,
                                                              experenceListIndex) {
                                                            final experenceListItem =
                                                                experenceList[
                                                                    experenceListIndex];
                                                            return Stack(
                                                              children: [
                                                                Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          10.0),
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      Align(
                                                                        alignment: AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                        child:
                                                                            Text(
                                                                          experenceListItem
                                                                              .designation,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.bold,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).primaryText,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.bold,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                lineHeight: 1.5,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      Align(
                                                                        alignment: AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                        child:
                                                                            Text(
                                                                          experenceListItem
                                                                              .company,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).secondaryText,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                lineHeight: 1.5,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      Align(
                                                                        alignment: AlignmentDirectional(
                                                                            -1.0,
                                                                            -1.0),
                                                                        child:
                                                                            RichText(
                                                                          textScaler:
                                                                              MediaQuery.of(context).textScaler,
                                                                          text:
                                                                              TextSpan(
                                                                            children: [
                                                                              TextSpan(
                                                                                text: '${dateTimeFormat(
                                                                                      "M/y",
                                                                                      experenceListItem.startDate,
                                                                                      locale: FFLocalizations.of(context).languageCode,
                                                                                    ) == '1/1800' ? '-' : dateTimeFormat(
                                                                                    "M/y",
                                                                                    experenceListItem.startDate,
                                                                                    locale: FFLocalizations.of(context).languageCode,
                                                                                  )} - ${experenceListItem.workingStatus == true ? 'Till Date' : (dateTimeFormat(
                                                                                      "M/y",
                                                                                      experenceListItem.endDate,
                                                                                      locale: FFLocalizations.of(context).languageCode,
                                                                                    ) == '1/1800' ? '-' : dateTimeFormat(
                                                                                    "M/y",
                                                                                    experenceListItem.endDate,
                                                                                    locale: FFLocalizations.of(context).languageCode,
                                                                                  ))}',
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FontWeight.normal,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      color: FlutterFlowTheme.of(context).secondaryText,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.normal,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              )
                                                                            ],
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        height:
                                                                            12.0)),
                                                                  ),
                                                                ),
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          1.0,
                                                                          -1.0),
                                                                  child:
                                                                      Builder(
                                                                    builder:
                                                                        (context) =>
                                                                            Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          8.0,
                                                                          8.0,
                                                                          0.0),
                                                                      child:
                                                                          InkWell(
                                                                        splashColor:
                                                                            Colors.transparent,
                                                                        focusColor:
                                                                            Colors.transparent,
                                                                        hoverColor:
                                                                            Colors.transparent,
                                                                        highlightColor:
                                                                            Colors.transparent,
                                                                        onTap:
                                                                            () async {
                                                                          FFAppState()
                                                                              .updateUserCreationStruct(
                                                                            (e) => e
                                                                              ..experinces = (currentUserDocument?.experince.toList() ?? []).toList(),
                                                                          );
                                                                          safeSetState(
                                                                              () {});
                                                                          await showDialog(
                                                                            context:
                                                                                context,
                                                                            builder:
                                                                                (dialogContext) {
                                                                              return Dialog(
                                                                                elevation: 0,
                                                                                insetPadding: EdgeInsets.zero,
                                                                                backgroundColor: Colors.transparent,
                                                                                alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                                child: WebViewAware(
                                                                                  child: GestureDetector(
                                                                                    onTap: () {
                                                                                      FocusScope.of(dialogContext).unfocus();
                                                                                      FocusManager.instance.primaryFocus?.unfocus();
                                                                                    },
                                                                                    child: Container(
                                                                                      width: MediaQuery.sizeOf(context).width * 0.8,
                                                                                      child: EditWorkCompWidget(
                                                                                        index: experenceListIndex,
                                                                                        singleExperience: experenceListItem,
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            },
                                                                          );
                                                                        },
                                                                        child:
                                                                            FaIcon(
                                                                          FaIconData(const IconData(
                                                                              /* edit */ 0xf044,
                                                                              fontFamily: 'FontAwesomeRegular',
                                                                              fontPackage: 'font_awesome_flutter')),
                                                                          color:
                                                                              Color(0xFF222381),
                                                                          size:
                                                                              18.0,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            );
                                                          },
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                  if ((currentUserDocument
                                                                  ?.experince
                                                                  .toList() ??
                                                              [])
                                                          .length ==
                                                      0)
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.0, 0.0),
                                                      child:
                                                          AuthUserStreamWidget(
                                                        builder: (context) =>
                                                            Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            't8uxdgnp' /* N/A */,
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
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
                                                    ),
                                                ]
                                                    .divide(
                                                        SizedBox(height: 12.0))
                                                    .addToStart(
                                                        SizedBox(height: 14.0)),
                                              ),
                                              theme: ExpandableThemeData(
                                                tapHeaderToExpand: false,
                                                tapBodyToExpand: false,
                                                tapBodyToCollapse: false,
                                                headerAlignment:
                                                    ExpandablePanelHeaderAlignment
                                                        .center,
                                                hasIcon: true,
                                                expandIcon: Icons
                                                    .keyboard_arrow_down_sharp,
                                                collapseIcon: Icons
                                                    .keyboard_arrow_up_sharp,
                                                iconSize: 24.0,
                                                iconColor: Color(0xFF2526A4),
                                                iconPadding:
                                                    EdgeInsets.all(4.0),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(16.0),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(16.0),
                                        child: Container(
                                          width: double.infinity,
                                          color: Color(0x00000000),
                                          child: ExpandableNotifier(
                                            controller: _model
                                                .expandableExpandableController5,
                                            child: ExpandablePanel(
                                              header: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  FlutterFlowIconButton(
                                                    borderColor:
                                                        Colors.transparent,
                                                    borderRadius: 100.0,
                                                    buttonSize: 50.0,
                                                    fillColor:
                                                        Color(0xFFF8F8F8),
                                                    icon: Icon(
                                                      FFIcons.kvector20,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      size: 20.0,
                                                    ),
                                                    onPressed: () {
                                                      print(
                                                          'IconButton pressed ...');
                                                    },
                                                  ),
                                                  Expanded(
                                                    child: Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        enText: () {
                                                          if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Personal_info_one')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageSubtitle
                                                                  .en !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Personal_info_one')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageSubtitle
                                                                .en;
                                                          } else if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Personal_info_one')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageSubtitle
                                                                  .en !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Personal_info_one')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageSubtitle
                                                                .en;
                                                          } else {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Personal_info_one')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContent
                                                                .pageSubtitle;
                                                          }
                                                        }(),
                                                        arText: () {
                                                          if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Personal_info_one')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageSubtitle
                                                                  .ar !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Personal_info_one')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageSubtitle
                                                                .ar;
                                                          } else if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Personal_info_one')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageSubtitle
                                                                  .ar !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Personal_info_one')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageSubtitle
                                                                .ar;
                                                          } else {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Personal_info_one')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContent
                                                                .pageSubtitle;
                                                          }
                                                        }(),
                                                      ),
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ),
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      FFAppState()
                                                          .updateUserCreationStruct(
                                                        (e) => e
                                                          ..education =
                                                              (currentUserDocument
                                                                          ?.education
                                                                          .toList() ??
                                                                      [])
                                                                  .toList(),
                                                      );

                                                      context.pushNamed(
                                                          EditEducationWidget
                                                              .routeName);
                                                    },
                                                    child: Icon(
                                                      Icons.add_circle_outline,
                                                      color: Color(0xFF2526A4),
                                                      size: 20.0,
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 16.0)),
                                              ),
                                              collapsed: Container(),
                                              expanded: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Divider(
                                                    thickness: 1.0,
                                                    color: Color(0xFFDEE1E7),
                                                  ),
                                                  AuthUserStreamWidget(
                                                    builder: (context) =>
                                                        Builder(
                                                      builder: (context) {
                                                        final educationList =
                                                            (currentUserDocument
                                                                        ?.education
                                                                        .toList() ??
                                                                    [])
                                                                .toList();

                                                        return ListView
                                                            .separated(
                                                          padding:
                                                              EdgeInsets.zero,
                                                          primary: false,
                                                          shrinkWrap: true,
                                                          scrollDirection:
                                                              Axis.vertical,
                                                          itemCount:
                                                              educationList
                                                                  .length,
                                                          separatorBuilder: (_,
                                                                  __) =>
                                                              SizedBox(
                                                                  height: 16.0),
                                                          itemBuilder: (context,
                                                              educationListIndex) {
                                                            final educationListItem =
                                                                educationList[
                                                                    educationListIndex];
                                                            return Stack(
                                                              children: [
                                                                Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: [
                                                                    Align(
                                                                      alignment: AlignmentDirectional(
                                                                          -1.0,
                                                                          -1.0),
                                                                      child:
                                                                          Text(
                                                                        educationListItem
                                                                            .course,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.bold,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).primaryText,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.bold,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              lineHeight: 1.5,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                    Align(
                                                                      alignment: AlignmentDirectional(
                                                                          -1.0,
                                                                          -1.0),
                                                                      child:
                                                                          Text(
                                                                        educationListItem
                                                                            .instituteName,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).secondaryText,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              lineHeight: 1.5,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                    Align(
                                                                      alignment: AlignmentDirectional(
                                                                          -1.0,
                                                                          -1.0),
                                                                      child:
                                                                          RichText(
                                                                        textScaler:
                                                                            MediaQuery.of(context).textScaler,
                                                                        text:
                                                                            TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                              text: '${dateTimeFormat(
                                                                                    "M/y",
                                                                                    educationListItem.startDate,
                                                                                    locale: FFLocalizations.of(context).languageCode,
                                                                                  ) == '1/1800' ? '-' : dateTimeFormat(
                                                                                  "M/y",
                                                                                  educationListItem.startDate,
                                                                                  locale: FFLocalizations.of(context).languageCode,
                                                                                )} - ${dateTimeFormat(
                                                                                    "M/y",
                                                                                    educationListItem.endDate,
                                                                                    locale: FFLocalizations.of(context).languageCode,
                                                                                  ) == '1/1800' ? '-' : dateTimeFormat(
                                                                                  "M/y",
                                                                                  educationListItem.endDate,
                                                                                  locale: FFLocalizations.of(context).languageCode,
                                                                                )}',
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FontWeight.normal,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    color: FlutterFlowTheme.of(context).secondaryText,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.normal,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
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
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Align(
                                                                      alignment: AlignmentDirectional(
                                                                          -1.0,
                                                                          -1.0),
                                                                      child:
                                                                          Text(
                                                                        'Percentage/CGPA : ${educationListItem.cGPAPercentage.toString()}',
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).secondaryText,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              lineHeight: 1.5,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      height:
                                                                          12.0)),
                                                                ),
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          1.0,
                                                                          -1.0),
                                                                  child:
                                                                      Builder(
                                                                    builder:
                                                                        (context) =>
                                                                            Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          8.0,
                                                                          8.0,
                                                                          0.0),
                                                                      child:
                                                                          InkWell(
                                                                        splashColor:
                                                                            Colors.transparent,
                                                                        focusColor:
                                                                            Colors.transparent,
                                                                        hoverColor:
                                                                            Colors.transparent,
                                                                        highlightColor:
                                                                            Colors.transparent,
                                                                        onTap:
                                                                            () async {
                                                                          FFAppState()
                                                                              .updateUserCreationStruct(
                                                                            (e) => e
                                                                              ..education = (currentUserDocument?.education.toList() ?? []).toList(),
                                                                          );
                                                                          safeSetState(
                                                                              () {});
                                                                          await showDialog(
                                                                            context:
                                                                                context,
                                                                            builder:
                                                                                (dialogContext) {
                                                                              return Dialog(
                                                                                elevation: 0,
                                                                                insetPadding: EdgeInsets.zero,
                                                                                backgroundColor: Colors.transparent,
                                                                                alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                                child: WebViewAware(
                                                                                  child: GestureDetector(
                                                                                    onTap: () {
                                                                                      FocusScope.of(dialogContext).unfocus();
                                                                                      FocusManager.instance.primaryFocus?.unfocus();
                                                                                    },
                                                                                    child: Container(
                                                                                      width: MediaQuery.sizeOf(context).width * 0.9,
                                                                                      child: EditEducationCompWidget(
                                                                                        index: educationListIndex,
                                                                                        particulrEducation: educationListItem,
                                                                                        educationList: (currentUserDocument?.education.toList() ?? []),
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            },
                                                                          );
                                                                        },
                                                                        child:
                                                                            FaIcon(
                                                                          FaIconData(const IconData(
                                                                              /* edit */ 0xf044,
                                                                              fontFamily: 'FontAwesomeRegular',
                                                                              fontPackage: 'font_awesome_flutter')),
                                                                          color:
                                                                              Color(0xFF222381),
                                                                          size:
                                                                              18.0,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            );
                                                          },
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                  if ((currentUserDocument
                                                                  ?.education
                                                                  .toList() ??
                                                              [])
                                                          .length ==
                                                      0)
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.0, 0.0),
                                                      child:
                                                          AuthUserStreamWidget(
                                                        builder: (context) =>
                                                            Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            'qzt5rsxh' /* N/A */,
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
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
                                                    ),
                                                ]
                                                    .divide(
                                                        SizedBox(height: 12.0))
                                                    .addToStart(
                                                        SizedBox(height: 14.0)),
                                              ),
                                              theme: ExpandableThemeData(
                                                tapHeaderToExpand: false,
                                                tapBodyToExpand: false,
                                                tapBodyToCollapse: false,
                                                headerAlignment:
                                                    ExpandablePanelHeaderAlignment
                                                        .center,
                                                hasIcon: true,
                                                expandIcon: Icons
                                                    .keyboard_arrow_down_sharp,
                                                collapseIcon: Icons
                                                    .keyboard_arrow_up_sharp,
                                                iconSize: 24.0,
                                                iconColor: Color(0xFF2526A4),
                                                iconPadding:
                                                    EdgeInsets.all(4.0),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(16.0),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(16.0),
                                        child: Container(
                                          width: double.infinity,
                                          color: Color(0x00000000),
                                          child: ExpandableNotifier(
                                            controller: _model
                                                .expandableExpandableController6,
                                            child: ExpandablePanel(
                                              header: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  FlutterFlowIconButton(
                                                    borderColor:
                                                        Colors.transparent,
                                                    borderRadius: 100.0,
                                                    buttonSize: 50.0,
                                                    fillColor:
                                                        Color(0xFFF8F8F8),
                                                    icon: Icon(
                                                      FFIcons.kvector21,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      size: 20.0,
                                                    ),
                                                    onPressed: () {
                                                      print(
                                                          'IconButton pressed ...');
                                                    },
                                                  ),
                                                  Expanded(
                                                    child: Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        enText: () {
                                                          if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Personal_info_one')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageDescription
                                                                  .en !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Personal_info_one')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageDescription
                                                                .en;
                                                          } else if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Personal_info_one')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageDescription
                                                                  .en !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Personal_info_one')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageDescription
                                                                .en;
                                                          } else {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Personal_info_one')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContent
                                                                .pageDescription;
                                                          }
                                                        }(),
                                                        arText: () {
                                                          if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Personal_info_one')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageDescription
                                                                  .ar !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Personal_info_one')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageDescription
                                                                .ar;
                                                          } else if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Personal_info_one')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageDescription
                                                                  .ar !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Personal_info_one')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageDescription
                                                                .ar;
                                                          } else {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Personal_info_one')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContent
                                                                .pageDescription;
                                                          }
                                                        }(),
                                                      ),
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ),
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      FFAppState()
                                                          .updateUserCreationStruct(
                                                        (e) => e
                                                          ..langauges =
                                                              (currentUserDocument
                                                                          ?.langauge
                                                                          .toList() ??
                                                                      [])
                                                                  .toList(),
                                                      );

                                                      context.pushNamed(
                                                          EditLanguagesWidget
                                                              .routeName);
                                                    },
                                                    child: FaIcon(
                                                      FaIconData(const IconData(
                                                          /* edit */ 0xf044,
                                                          fontFamily:
                                                              'FontAwesomeRegular',
                                                          fontPackage:
                                                              'font_awesome_flutter')),
                                                      color: Color(0xFF2526A4),
                                                      size: 18.0,
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 16.0)),
                                              ),
                                              collapsed: Container(),
                                              expanded: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Divider(
                                                    thickness: 1.0,
                                                    color: Color(0xFFDEE1E7),
                                                  ),
                                                  AuthUserStreamWidget(
                                                    builder: (context) =>
                                                        Builder(
                                                      builder: (context) {
                                                        final languageList =
                                                            (currentUserDocument
                                                                        ?.langauge
                                                                        .toList() ??
                                                                    [])
                                                                .toList()
                                                                .take(6)
                                                                .toList();

                                                        return Wrap(
                                                          spacing: 16.0,
                                                          runSpacing: 16.0,
                                                          alignment:
                                                              WrapAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              WrapCrossAlignment
                                                                  .start,
                                                          direction:
                                                              Axis.horizontal,
                                                          runAlignment:
                                                              WrapAlignment
                                                                  .start,
                                                          verticalDirection:
                                                              VerticalDirection
                                                                  .down,
                                                          clipBehavior:
                                                              Clip.none,
                                                          children: List.generate(
                                                              languageList
                                                                  .length,
                                                              (languageListIndex) {
                                                            final languageListItem =
                                                                languageList[
                                                                    languageListIndex];
                                                            return Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                  languageListItem
                                                                      .name,
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                                Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: [
                                                                    FFButtonWidget(
                                                                      onPressed:
                                                                          () {
                                                                        print(
                                                                            'Button pressed ...');
                                                                      },
                                                                      text: FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        '77q4yf7r' /* Read */,
                                                                      ),
                                                                      options:
                                                                          FFButtonOptions(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            10.0,
                                                                            0.0,
                                                                            10.0,
                                                                            0.0),
                                                                        iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                        color: languageListItem.read ==
                                                                                true
                                                                            ? FlutterFlowTheme.of(context).primary
                                                                            : FlutterFlowTheme.of(context).alternate,
                                                                        textStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                              ),
                                                                              color: valueOrDefault<Color>(
                                                                                languageListItem.read == true ? FlutterFlowTheme.of(context).secondaryBackground : FlutterFlowTheme.of(context).primaryText,
                                                                                FlutterFlowTheme.of(context).secondaryBackground,
                                                                              ),
                                                                              fontSize: 10.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                            ),
                                                                        elevation:
                                                                            0.0,
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              Colors.transparent,
                                                                          width:
                                                                              1.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(100.0),
                                                                      ),
                                                                    ),
                                                                    FFButtonWidget(
                                                                      onPressed:
                                                                          () {
                                                                        print(
                                                                            'Button pressed ...');
                                                                      },
                                                                      text: FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        '1uck27s5' /* Write */,
                                                                      ),
                                                                      options:
                                                                          FFButtonOptions(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            10.0,
                                                                            0.0,
                                                                            10.0,
                                                                            0.0),
                                                                        iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                        color: languageListItem.write ==
                                                                                true
                                                                            ? FlutterFlowTheme.of(context).primary
                                                                            : FlutterFlowTheme.of(context).alternate,
                                                                        textStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                              ),
                                                                              color: languageListItem.write == true ? FlutterFlowTheme.of(context).secondaryBackground : FlutterFlowTheme.of(context).primaryText,
                                                                              fontSize: 10.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                            ),
                                                                        elevation:
                                                                            0.0,
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              Colors.transparent,
                                                                          width:
                                                                              1.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(100.0),
                                                                      ),
                                                                    ),
                                                                    FFButtonWidget(
                                                                      onPressed:
                                                                          () {
                                                                        print(
                                                                            'Button pressed ...');
                                                                      },
                                                                      text: FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'gnowv6wr' /* Speak */,
                                                                      ),
                                                                      options:
                                                                          FFButtonOptions(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            10.0,
                                                                            0.0,
                                                                            10.0,
                                                                            0.0),
                                                                        iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                        color: languageListItem.speak ==
                                                                                true
                                                                            ? FlutterFlowTheme.of(context).primary
                                                                            : FlutterFlowTheme.of(context).alternate,
                                                                        textStyle: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                              ),
                                                                              color: languageListItem.speak == true ? FlutterFlowTheme.of(context).secondaryBackground : FlutterFlowTheme.of(context).primaryText,
                                                                              fontSize: 10.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                            ),
                                                                        elevation:
                                                                            0.0,
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              Colors.transparent,
                                                                          width:
                                                                              1.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(100.0),
                                                                      ),
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      width:
                                                                          8.0)),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  height: 8.0)),
                                                            );
                                                          }),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                  if ((currentUserDocument
                                                                  ?.langauge
                                                                  .toList() ??
                                                              [])
                                                          .length ==
                                                      0)
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.0, 0.0),
                                                      child:
                                                          AuthUserStreamWidget(
                                                        builder: (context) =>
                                                            Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            '5qqft5hp' /* N/A */,
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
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
                                                    ),
                                                ]
                                                    .divide(
                                                        SizedBox(height: 12.0))
                                                    .addToStart(
                                                        SizedBox(height: 14.0)),
                                              ),
                                              theme: ExpandableThemeData(
                                                tapHeaderToExpand: false,
                                                tapBodyToExpand: false,
                                                tapBodyToCollapse: false,
                                                headerAlignment:
                                                    ExpandablePanelHeaderAlignment
                                                        .center,
                                                hasIcon: true,
                                                expandIcon: Icons
                                                    .keyboard_arrow_down_sharp,
                                                collapseIcon: Icons
                                                    .keyboard_arrow_up_sharp,
                                                iconSize: 24.0,
                                                iconColor: Color(0xFF2526A4),
                                                iconPadding:
                                                    EdgeInsets.all(4.0),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(16.0),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(16.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                if (FFAppState()
                                                            .UserCreation
                                                            .uploadResumeOriginalUrl !=
                                                        '') {
                                                  context.pushNamed(
                                                    UserPDFWidget.routeName,
                                                    queryParameters: {
                                                      'pdfURL': serializeParam(
                                                        (currentUserDocument
                                                                    ?.documents
                                                                    .toList() ??
                                                                [])
                                                            .firstOrNull
                                                            ?.originalFileURL,
                                                        ParamType.String,
                                                      ),
                                                    }.withoutNulls,
                                                  );
                                                } else {
                                                  await launchURL(
                                                      (currentUserDocument
                                                                  ?.documents
                                                                  .toList() ??
                                                              [])
                                                          .lastOrNull!
                                                          .fileURL);
                                                }
                                              },
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                    child: Image.network(
                                                      'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/talent-tribe-bmgk15/assets/hduk24aecvcy/pdf.png',
                                                      width: 50.0,
                                                      height: 50.0,
                                                      fit: BoxFit.contain,
                                                      alignment:
                                                          Alignment(0.0, 0.0),
                                                    ),
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      AuthUserStreamWidget(
                                                        builder: (context) =>
                                                            Text(
                                                          functions.filename(
                                                              valueOrDefault<
                                                                  String>(
                                                            (currentUserDocument
                                                                        ?.documents
                                                                        .toList() ??
                                                                    [])
                                                                .lastOrNull
                                                                ?.name,
                                                            'Resume',
                                                          )),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                      RichText(
                                                        textScaler:
                                                            MediaQuery.of(
                                                                    context)
                                                                .textScaler,
                                                        text: TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text:
                                                                  dateTimeFormat(
                                                                "yMMMd",
                                                                (currentUserDocument
                                                                            ?.documents
                                                                            .toList() ??
                                                                        [])
                                                                    .lastOrNull!
                                                                    .createdAt!,
                                                                locale: FFLocalizations.of(
                                                                        context)
                                                                    .languageCode,
                                                              ),
                                                              style: TextStyle(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                fontSize: 14.0,
                                                              ),
                                                            ),
                                                            TextSpan(
                                                              text: FFLocalizations
                                                                      .of(context)
                                                                  .getText(
                                                                'lzsmia9p' /*  at  */,
                                                              ),
                                                              style: TextStyle(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                fontSize: 14.0,
                                                              ),
                                                            ),
                                                            TextSpan(
                                                              text:
                                                                  dateTimeFormat(
                                                                "jm",
                                                                (currentUserDocument
                                                                            ?.documents
                                                                            .toList() ??
                                                                        [])
                                                                    .lastOrNull!
                                                                    .createdAt!,
                                                                locale: FFLocalizations.of(
                                                                        context)
                                                                    .languageCode,
                                                              ),
                                                              style: TextStyle(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                fontSize: 14.0,
                                                              ),
                                                            )
                                                          ],
                                                          style: FlutterFlowTheme
                                                                  .of(context)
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
                                                    ].divide(
                                                        SizedBox(height: 6.0)),
                                                  ),
                                                  if (responsiveVisibility(
                                                    context: context,
                                                    phone: false,
                                                    tablet: false,
                                                    tabletLandscape: false,
                                                    desktop: false,
                                                  ))
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        var confirmDialogResponse =
                                                            await showDialog<
                                                                    bool>(
                                                                  context:
                                                                      context,
                                                                  builder:
                                                                      (alertDialogContext) {
                                                                    return WebViewAware(
                                                                      child:
                                                                          AlertDialog(
                                                                        content:
                                                                            Text('Do you want to delete uploaded file?'),
                                                                        actions: [
                                                                          TextButton(
                                                                            onPressed: () =>
                                                                                Navigator.pop(alertDialogContext, false),
                                                                            child:
                                                                                Text('Cancel'),
                                                                          ),
                                                                          TextButton(
                                                                            onPressed: () =>
                                                                                Navigator.pop(alertDialogContext, true),
                                                                            child:
                                                                                Text('Confirm'),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    );
                                                                  },
                                                                ) ??
                                                                false;
                                                        if (confirmDialogResponse) {
                                                          FFAppState()
                                                              .updateUserCreationStruct(
                                                            (e) => e
                                                              ..document =
                                                                  (currentUserDocument
                                                                              ?.documents
                                                                              .toList() ??
                                                                          [])
                                                                      .toList(),
                                                          );
                                                          _model.count =
                                                              (currentUserDocument
                                                                          ?.documents
                                                                          .toList() ??
                                                                      [])
                                                                  .length;
                                                          while (_model.count! >
                                                              0) {
                                                            if (FFAppState()
                                                                    .UserCreation
                                                                    .document
                                                                    .elementAtOrNull(
                                                                        (_model.count!) -
                                                                            1)
                                                                    ?.name ==
                                                                'resume') {
                                                              FFAppState()
                                                                  .updateUserCreationStruct(
                                                                (e) => e
                                                                  ..updateDocument(
                                                                    (e) => e[(_model.count!) -
                                                                            1] =
                                                                        DocumentsStruct(),
                                                                  ),
                                                              );
                                                              FFAppState()
                                                                  .update(
                                                                      () {});

                                                              await currentUserReference!
                                                                  .update({
                                                                ...mapToFirestore(
                                                                  {
                                                                    'Documents':
                                                                        getDocumentsListFirestoreData(
                                                                      FFAppState()
                                                                          .UserCreation
                                                                          .document,
                                                                    ),
                                                                  },
                                                                ),
                                                              });
                                                              return;
                                                            }
                                                            _model
                                                                .count = (_model
                                                                    .count!) -
                                                                1;
                                                          }

                                                          await currentUserReference!
                                                              .update({
                                                            ...mapToFirestore(
                                                              {
                                                                'Documents':
                                                                    getDocumentsListFirestoreData(
                                                                  FFAppState()
                                                                      .UserCreation
                                                                      .document,
                                                                ),
                                                              },
                                                            ),
                                                          });
                                                        }
                                                      },
                                                      child: Icon(
                                                        FFIcons.kvector15,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        size: 24.0,
                                                      ),
                                                    ),
                                                ].divide(SizedBox(width: 16.0)),
                                              ),
                                            ),
                                            Divider(
                                              thickness: 1.0,
                                              color: Color(0xFFDEE1E7),
                                            ),
                                            InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                FFAppState()
                                                        .backupUserCreation =
                                                    FFAppState().UserCreation;
                                                FFAppState()
                                                    .updateBackupUserCreationStruct(
                                                  (e) => e
                                                    ..personal =
                                                        currentUserDocument
                                                            ?.personal
                                                    ..education =
                                                        (currentUserDocument
                                                                    ?.education
                                                                    .toList() ??
                                                                [])
                                                            .toList()
                                                    ..experinces =
                                                        (currentUserDocument
                                                                    ?.experince
                                                                    .toList() ??
                                                                [])
                                                            .toList()
                                                    ..langauges =
                                                        (currentUserDocument
                                                                    ?.langauge
                                                                    .toList() ??
                                                                [])
                                                            .toList()
                                                    ..skills =
                                                        (currentUserDocument
                                                                    ?.skills
                                                                    .toList() ??
                                                                [])
                                                            .toList()
                                                    ..document =
                                                        (currentUserDocument
                                                                    ?.documents
                                                                    .toList() ??
                                                                [])
                                                            .toList()
                                                    ..userPreferenceList =
                                                        (currentUserDocument
                                                                    ?.userPreferLocationList
                                                                    .toList() ??
                                                                [])
                                                            .toList()
                                                    ..workingStatus =
                                                        currentUserDocument
                                                            ?.workingStatus
                                                    ..highestEducation =
                                                        currentUserDocument
                                                            ?.higherEducation,
                                                );

                                                context.goNamed(
                                                  OnboardMain1UploadWidget
                                                      .routeName,
                                                  queryParameters: {
                                                    'navigation':
                                                        serializeParam(
                                                      'profile',
                                                      ParamType.String,
                                                    ),
                                                  }.withoutNulls,
                                                  extra: <String, dynamic>{
                                                    '__transition_info__':
                                                        TransitionInfo(
                                                      hasTransition: true,
                                                      transitionType:
                                                          PageTransitionType
                                                              .fade,
                                                      duration: Duration(
                                                          milliseconds: 0),
                                                    ),
                                                  },
                                                );
                                              },
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  FlutterFlowIconButton(
                                                    borderColor:
                                                        Colors.transparent,
                                                    borderRadius: 100.0,
                                                    buttonSize: 50.0,
                                                    fillColor:
                                                        Color(0xFFF8F8F8),
                                                    icon: Icon(
                                                      FFIcons.kvector22,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      size: 20.0,
                                                    ),
                                                    onPressed: () {
                                                      print(
                                                          'IconButton pressed ...');
                                                    },
                                                  ),
                                                  Expanded(
                                                    child: Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        enText: () {
                                                          if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Extra')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageTitle
                                                                  .en !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Extra')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageTitle
                                                                .en;
                                                          } else if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Extra')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageTitle
                                                                  .en !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Extra')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageTitle
                                                                .en;
                                                          } else {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Extra')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContent
                                                                .pageTitle;
                                                          }
                                                        }(),
                                                        arText: () {
                                                          if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Extra')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageTitle
                                                                  .ar !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Extra')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageTitle
                                                                .ar;
                                                          } else if (profileTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Extra')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageTitle
                                                                  .ar !=
                                                              '') {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Extra')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageTitle
                                                                .ar;
                                                          } else {
                                                            return profileTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Extra')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContent
                                                                .pageTitle;
                                                          }
                                                        }(),
                                                      ),
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            fontSize: 12.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ),
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      FFAppState()
                                                              .backupUserCreation =
                                                          FFAppState()
                                                              .UserCreation;
                                                      FFAppState()
                                                          .updateBackupUserCreationStruct(
                                                        (e) => e
                                                          ..personal =
                                                              currentUserDocument
                                                                  ?.personal
                                                          ..education =
                                                              (currentUserDocument
                                                                          ?.education
                                                                          .toList() ??
                                                                      [])
                                                                  .toList()
                                                          ..experinces =
                                                              (currentUserDocument
                                                                          ?.experince
                                                                          .toList() ??
                                                                      [])
                                                                  .toList()
                                                          ..langauges =
                                                              (currentUserDocument
                                                                          ?.langauge
                                                                          .toList() ??
                                                                      [])
                                                                  .toList()
                                                          ..skills =
                                                              (currentUserDocument
                                                                          ?.skills
                                                                          .toList() ??
                                                                      [])
                                                                  .toList()
                                                          ..document =
                                                              (currentUserDocument
                                                                          ?.documents
                                                                          .toList() ??
                                                                      [])
                                                                  .toList()
                                                          ..userPreferenceList =
                                                              (currentUserDocument
                                                                          ?.userPreferLocationList
                                                                          .toList() ??
                                                                      [])
                                                                  .toList()
                                                          ..workingStatus =
                                                              currentUserDocument
                                                                  ?.workingStatus
                                                          ..highestEducation =
                                                              currentUserDocument
                                                                  ?.higherEducation,
                                                      );

                                                      context.goNamed(
                                                        OnboardMain1UploadWidget
                                                            .routeName,
                                                        queryParameters: {
                                                          'navigation':
                                                              serializeParam(
                                                            'profile',
                                                            ParamType.String,
                                                          ),
                                                        }.withoutNulls,
                                                      );
                                                    },
                                                    child: Icon(
                                                      Icons.upload_file,
                                                      color: Color(0xFF2526A4),
                                                      size: 20.0,
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 16.0)),
                                              ),
                                            ),
                                          ]
                                              .divide(SizedBox(height: 12.0))
                                              .addToEnd(SizedBox(height: 14.0)),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(16.0),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(16.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                setAppLanguage(context, 'en');
                                              },
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.all(8.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        child: Image.asset(
                                                          'assets/images/united-kingdom_(3).png',
                                                          width: 32.0,
                                                          height: 32.0,
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getVariableText(
                                                            enText: () {
                                                              if (profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Personal_info_two')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .sectionSubType
                                                                      .en !=
                                                                  '') {
                                                                return profileTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Personal_info_two')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .sectionSubType
                                                                    .en;
                                                              } else if (profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Personal_info_two')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .sectionSubType
                                                                      .en !=
                                                                  '') {
                                                                return profileTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Personal_info_two')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .sectionSubType
                                                                    .en;
                                                              } else {
                                                                return profileTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Personal_info_two')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContent
                                                                    .sectionSubType;
                                                              }
                                                            }(),
                                                            arText: () {
                                                              if (profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Personal_info_two')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .sectionSubType
                                                                      .ar !=
                                                                  '') {
                                                                return profileTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Personal_info_two')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .sectionSubType
                                                                    .ar;
                                                              } else if (profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Personal_info_two')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .sectionSubType
                                                                      .ar !=
                                                                  '') {
                                                                return profileTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Personal_info_two')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .sectionSubType
                                                                    .ar;
                                                              } else {
                                                                return profileTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Personal_info_two')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContent
                                                                    .sectionSubType;
                                                              }
                                                            }(),
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(width: 16.0)),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                setAppLanguage(context, 'ar');
                                              },
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.all(8.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        child: Image.asset(
                                                          'assets/images/kuwait_(3).png',
                                                          width: 32.0,
                                                          height: 32.0,
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getVariableText(
                                                            enText: () {
                                                              if (profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Personal_info_two')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .pageTitle
                                                                      .en !=
                                                                  '') {
                                                                return profileTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Personal_info_two')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageTitle
                                                                    .en;
                                                              } else if (profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Personal_info_two')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .pageTitle
                                                                      .en !=
                                                                  '') {
                                                                return profileTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Personal_info_two')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageTitle
                                                                    .en;
                                                              } else {
                                                                return profileTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Personal_info_two')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContent
                                                                    .pageTitle;
                                                              }
                                                            }(),
                                                            arText: () {
                                                              if (profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Personal_info_two')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .pageTitle
                                                                      .ar !=
                                                                  '') {
                                                                return profileTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Personal_info_two')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageTitle
                                                                    .ar;
                                                              } else if (profileTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Personal_info_two')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .pageTitle
                                                                      .ar !=
                                                                  '') {
                                                                return profileTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Personal_info_two')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageTitle
                                                                    .ar;
                                                              } else {
                                                                return profileTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Personal_info_two')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContent
                                                                    .pageTitle;
                                                              }
                                                            }(),
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(width: 16.0)),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 12.0)),
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        await showModalBottomSheet(
                                          isScrollControlled: true,
                                          backgroundColor: Colors.transparent,
                                          enableDrag: false,
                                          context: context,
                                          builder: (context) {
                                            return WebViewAware(
                                              child: GestureDetector(
                                                onTap: () {
                                                  FocusScope.of(context)
                                                      .unfocus();
                                                  FocusManager
                                                      .instance.primaryFocus
                                                      ?.unfocus();
                                                },
                                                child: Padding(
                                                  padding:
                                                      MediaQuery.viewInsetsOf(
                                                          context),
                                                  child: LogoutWidget(),
                                                ),
                                              ),
                                            );
                                          },
                                        ).then((value) => safeSetState(() {}));
                                      },
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(16.0),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(16.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FlutterFlowIconButton(
                                                borderColor: Colors.transparent,
                                                borderRadius: 100.0,
                                                buttonSize: 50.0,
                                                fillColor: Color(0xFFF8F8F8),
                                                icon: Icon(
                                                  FFIcons.kvector13,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  size: 20.0,
                                                ),
                                                onPressed: () {
                                                  print(
                                                      'IconButton pressed ...');
                                                },
                                              ),
                                              Expanded(
                                                child: Text(
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (profileTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Extra')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageSubtitle
                                                              .en !=
                                                          '') {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Extra')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageSubtitle
                                                            .en;
                                                      } else if (profileTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Extra')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageSubtitle
                                                              .en !=
                                                          '') {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Extra')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageSubtitle
                                                            .en;
                                                      } else {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Extra')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContent
                                                            .pageSubtitle;
                                                      }
                                                    }(),
                                                    arText: () {
                                                      if (profileTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Extra')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageSubtitle
                                                              .ar !=
                                                          '') {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Extra')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageSubtitle
                                                            .ar;
                                                      } else if (profileTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Extra')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageSubtitle
                                                              .ar !=
                                                          '') {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Extra')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageSubtitle
                                                            .ar;
                                                      } else {
                                                        return profileTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Extra')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContent
                                                            .pageSubtitle;
                                                      }
                                                    }(),
                                                  ),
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
                                                      ),
                                                ),
                                              ),
                                              Icon(
                                                Icons.navigate_next_rounded,
                                                color: Color(0xFF2526A4),
                                                size: 24.0,
                                              ),
                                            ].divide(SizedBox(width: 16.0)),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      height: 40.0,
                                      child: custom_widgets.VersionBuild(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        height: 40.0,
                                      ),
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(0.0, -1.0),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(100.0),
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  24.0, 8.0, 24.0, 8.0),
                                          child: RichText(
                                            textScaler: MediaQuery.of(context)
                                                .textScaler,
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: FFLocalizations.of(
                                                          context)
                                                      .getText(
                                                    'd2pzzwri' /* Built with  */,
                                                  ),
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
                                                        fontSize: 12.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                                TextSpan(
                                                  text: FFLocalizations.of(
                                                          context)
                                                      .getText(
                                                    'xbrn8yne' /* ❤️  */,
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
                                                        color:
                                                            Color(0xFFFF0000),
                                                        fontSize: 13.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                                TextSpan(
                                                  text: FFLocalizations.of(
                                                          context)
                                                      .getText(
                                                    'b2fhuitp' /* by  */,
                                                  ),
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
                                                        fontSize: 12.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                                TextSpan(
                                                  text: FFLocalizations.of(
                                                          context)
                                                      .getText(
                                                    'jel0ccog' /* websiteK */,
                                                  ),
                                                  style: TextStyle(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 12.0,
                                                    decoration: TextDecoration
                                                        .underline,
                                                  ),
                                                  mouseCursor:
                                                      SystemMouseCursors.click,
                                                  recognizer:
                                                      TapGestureRecognizer()
                                                        ..onTap = () async {
                                                          await launchURL(
                                                              'https://websitek.in/');
                                                        },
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
                                      ),
                                    ),
                                    if (responsiveVisibility(
                                      context: context,
                                      phone: false,
                                      tablet: false,
                                      tabletLandscape: false,
                                      desktop: false,
                                    ))
                                      Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(16.0),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(16.0),
                                          child: Container(
                                            width: double.infinity,
                                            color: Color(0x00000000),
                                            child: ExpandableNotifier(
                                              controller: _model
                                                  .expandableExpandableController7,
                                              child: ExpandablePanel(
                                                header: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    FlutterFlowIconButton(
                                                      borderColor:
                                                          Colors.transparent,
                                                      borderRadius: 100.0,
                                                      buttonSize: 50.0,
                                                      fillColor:
                                                          Color(0xFFF8F8F8),
                                                      icon: Icon(
                                                        FFIcons.kvector22,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        size: 20.0,
                                                      ),
                                                      onPressed: () {
                                                        print(
                                                            'IconButton pressed ...');
                                                      },
                                                    ),
                                                    Expanded(
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'pkngrdyd' /* Resume */,
                                                        ),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        FFAppState()
                                                                .backupUserCreation =
                                                            FFAppState()
                                                                .UserCreation;
                                                        FFAppState()
                                                            .updateBackupUserCreationStruct(
                                                          (e) => e
                                                            ..personal =
                                                                currentUserDocument
                                                                    ?.personal
                                                            ..education =
                                                                (currentUserDocument
                                                                            ?.education
                                                                            .toList() ??
                                                                        [])
                                                                    .toList()
                                                            ..experinces =
                                                                (currentUserDocument
                                                                            ?.experince
                                                                            .toList() ??
                                                                        [])
                                                                    .toList()
                                                            ..langauges =
                                                                (currentUserDocument
                                                                            ?.langauge
                                                                            .toList() ??
                                                                        [])
                                                                    .toList()
                                                            ..skills = (currentUserDocument
                                                                        ?.skills
                                                                        .toList() ??
                                                                    [])
                                                                .toList()
                                                            ..document =
                                                                (currentUserDocument
                                                                            ?.documents
                                                                            .toList() ??
                                                                        [])
                                                                    .toList()
                                                            ..userPreferenceList =
                                                                (currentUserDocument
                                                                            ?.userPreferLocationList
                                                                            .toList() ??
                                                                        [])
                                                                    .toList()
                                                            ..workingStatus =
                                                                currentUserDocument
                                                                    ?.workingStatus
                                                            ..highestEducation =
                                                                currentUserDocument
                                                                    ?.higherEducation,
                                                        );

                                                        context.goNamed(
                                                          OnboardMain1UploadWidget
                                                              .routeName,
                                                          queryParameters: {
                                                            'navigation':
                                                                serializeParam(
                                                              'profile',
                                                              ParamType.String,
                                                            ),
                                                          }.withoutNulls,
                                                        );
                                                      },
                                                      child: Icon(
                                                        Icons.upload_file,
                                                        color:
                                                            Color(0xFF2526A4),
                                                        size: 20.0,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 16.0)),
                                                ),
                                                collapsed: Container(),
                                                expanded: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Divider(
                                                      thickness: 1.0,
                                                      color: Color(0xFFDEE1E7),
                                                    ),
                                                    if (responsiveVisibility(
                                                      context: context,
                                                      phone: false,
                                                      tablet: false,
                                                      tabletLandscape: false,
                                                      desktop: false,
                                                    ))
                                                      AuthUserStreamWidget(
                                                        builder: (context) =>
                                                            Builder(
                                                          builder: (context) {
                                                            final resumeList = (currentUserDocument
                                                                        ?.documents
                                                                        .toList() ??
                                                                    [])
                                                                .sortedList(
                                                                    keyOf: (e) =>
                                                                        e.createdAt!,
                                                                    desc: true)
                                                                .toList();

                                                            return ListView
                                                                .separated(
                                                              padding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              primary: false,
                                                              shrinkWrap: true,
                                                              scrollDirection:
                                                                  Axis.vertical,
                                                              itemCount:
                                                                  resumeList
                                                                      .length,
                                                              separatorBuilder: (_,
                                                                      __) =>
                                                                  SizedBox(
                                                                      height:
                                                                          14.0),
                                                              itemBuilder: (context,
                                                                  resumeListIndex) {
                                                                final resumeListItem =
                                                                    resumeList[
                                                                        resumeListIndex];
                                                                return Row(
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
                                                                    InkWell(
                                                                      splashColor:
                                                                          Colors
                                                                              .transparent,
                                                                      focusColor:
                                                                          Colors
                                                                              .transparent,
                                                                      hoverColor:
                                                                          Colors
                                                                              .transparent,
                                                                      highlightColor:
                                                                          Colors
                                                                              .transparent,
                                                                      onTap:
                                                                          () async {
                                                                        await launchURL(
                                                                            resumeListItem.fileURL);
                                                                      },
                                                                      child:
                                                                          ClipRRect(
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                        child: Image
                                                                            .asset(
                                                                          'assets/images/PDF.png',
                                                                          width:
                                                                              50.0,
                                                                          height:
                                                                              50.0,
                                                                          fit: BoxFit
                                                                              .contain,
                                                                          alignment: Alignment(
                                                                              0.0,
                                                                              0.0),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Expanded(
                                                                      child:
                                                                          Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children:
                                                                            [
                                                                          Text(
                                                                            functions.filename(resumeListItem.fileName),
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                          RichText(
                                                                            textScaler:
                                                                                MediaQuery.of(context).textScaler,
                                                                            text:
                                                                                TextSpan(
                                                                              children: [
                                                                                TextSpan(
                                                                                  text: dateTimeFormat(
                                                                                    "yMMMd",
                                                                                    resumeListItem.createdAt!,
                                                                                    locale: FFLocalizations.of(context).languageCode,
                                                                                  ),
                                                                                  style: TextStyle(
                                                                                    color: FlutterFlowTheme.of(context).secondaryText,
                                                                                    fontSize: 14.0,
                                                                                  ),
                                                                                ),
                                                                                TextSpan(
                                                                                  text: FFLocalizations.of(context).getText(
                                                                                    'k1mikp38' /*  at  */,
                                                                                  ),
                                                                                  style: TextStyle(
                                                                                    color: FlutterFlowTheme.of(context).secondaryText,
                                                                                    fontSize: 14.0,
                                                                                  ),
                                                                                ),
                                                                                TextSpan(
                                                                                  text: dateTimeFormat(
                                                                                    "jm",
                                                                                    resumeListItem.createdAt!,
                                                                                    locale: FFLocalizations.of(context).languageCode,
                                                                                  ),
                                                                                  style: TextStyle(
                                                                                    color: FlutterFlowTheme.of(context).secondaryText,
                                                                                    fontSize: 14.0,
                                                                                  ),
                                                                                )
                                                                              ],
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ].divide(SizedBox(height: 6.0)),
                                                                      ),
                                                                    ),
                                                                    if (responsiveVisibility(
                                                                      context:
                                                                          context,
                                                                      phone:
                                                                          false,
                                                                      tablet:
                                                                          false,
                                                                      tabletLandscape:
                                                                          false,
                                                                      desktop:
                                                                          false,
                                                                    ))
                                                                      InkWell(
                                                                        splashColor:
                                                                            Colors.transparent,
                                                                        focusColor:
                                                                            Colors.transparent,
                                                                        hoverColor:
                                                                            Colors.transparent,
                                                                        highlightColor:
                                                                            Colors.transparent,
                                                                        onTap:
                                                                            () async {
                                                                          var confirmDialogResponse = await showDialog<bool>(
                                                                                context: context,
                                                                                builder: (alertDialogContext) {
                                                                                  return WebViewAware(
                                                                                    child: AlertDialog(
                                                                                      content: Text('Do you want to delete uploaded file?'),
                                                                                      actions: [
                                                                                        TextButton(
                                                                                          onPressed: () => Navigator.pop(alertDialogContext, false),
                                                                                          child: Text('Cancel'),
                                                                                        ),
                                                                                        TextButton(
                                                                                          onPressed: () => Navigator.pop(alertDialogContext, true),
                                                                                          child: Text('Confirm'),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  );
                                                                                },
                                                                              ) ??
                                                                              false;
                                                                          if (confirmDialogResponse) {
                                                                            FFAppState().updateUserCreationStruct(
                                                                              (e) => e..document = (currentUserDocument?.documents.toList() ?? []).toList(),
                                                                            );
                                                                            _model.count =
                                                                                (currentUserDocument?.documents.toList() ?? []).length;
                                                                            while (_model.count! >
                                                                                0) {
                                                                              if (FFAppState().UserCreation.document.elementAtOrNull((_model.count!) - 1)?.name == 'resume') {
                                                                                FFAppState().updateUserCreationStruct(
                                                                                  (e) => e
                                                                                    ..updateDocument(
                                                                                      (e) => e[(_model.count!) - 1] = DocumentsStruct(),
                                                                                    ),
                                                                                );
                                                                                FFAppState().update(() {});

                                                                                await currentUserReference!.update({
                                                                                  ...mapToFirestore(
                                                                                    {
                                                                                      'Documents': getDocumentsListFirestoreData(
                                                                                        FFAppState().UserCreation.document,
                                                                                      ),
                                                                                    },
                                                                                  ),
                                                                                });
                                                                                return;
                                                                              }
                                                                              _model.count = (_model.count!) - 1;
                                                                            }

                                                                            await currentUserReference!.update({
                                                                              ...mapToFirestore(
                                                                                {
                                                                                  'Documents': getDocumentsListFirestoreData(
                                                                                    FFAppState().UserCreation.document,
                                                                                  ),
                                                                                },
                                                                              ),
                                                                            });
                                                                          }
                                                                        },
                                                                        child:
                                                                            Icon(
                                                                          FFIcons
                                                                              .kvector15,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).error,
                                                                          size:
                                                                              24.0,
                                                                        ),
                                                                      ),
                                                                  ].divide(SizedBox(
                                                                      width:
                                                                          16.0)),
                                                                );
                                                              },
                                                            );
                                                          },
                                                        ),
                                                      ),
                                                    InkWell(
                                                      splashColor:
                                                          Colors.transparent,
                                                      focusColor:
                                                          Colors.transparent,
                                                      hoverColor:
                                                          Colors.transparent,
                                                      highlightColor:
                                                          Colors.transparent,
                                                      onTap: () async {
                                                        if (FFAppState()
                                                                    .UserCreation
                                                                    .uploadResumeOriginalUrl !=
                                                                '') {
                                                          context.pushNamed(
                                                            UserPDFWidget
                                                                .routeName,
                                                            queryParameters: {
                                                              'pdfURL':
                                                                  serializeParam(
                                                                (currentUserDocument
                                                                            ?.documents
                                                                            .toList() ??
                                                                        [])
                                                                    .firstOrNull
                                                                    ?.originalFileURL,
                                                                ParamType
                                                                    .String,
                                                              ),
                                                            }.withoutNulls,
                                                          );
                                                        } else {
                                                          await launchURL(
                                                              (currentUserDocument
                                                                          ?.documents
                                                                          .toList() ??
                                                                      [])
                                                                  .lastOrNull!
                                                                  .fileURL);
                                                        }
                                                      },
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                            child:
                                                                Image.network(
                                                              'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/talent-tribe-bmgk15/assets/hduk24aecvcy/pdf.png',
                                                              width: 50.0,
                                                              height: 50.0,
                                                              fit: BoxFit
                                                                  .contain,
                                                              alignment:
                                                                  Alignment(
                                                                      0.0, 0.0),
                                                            ),
                                                          ),
                                                          Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              AuthUserStreamWidget(
                                                                builder:
                                                                    (context) =>
                                                                        Text(
                                                                  functions.filename(
                                                                      valueOrDefault<
                                                                          String>(
                                                                    (currentUserDocument?.documents.toList() ??
                                                                            [])
                                                                        .lastOrNull
                                                                        ?.name,
                                                                    'Resume',
                                                                  )),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                              RichText(
                                                                textScaler: MediaQuery.of(
                                                                        context)
                                                                    .textScaler,
                                                                text: TextSpan(
                                                                  children: [
                                                                    TextSpan(
                                                                      text:
                                                                          dateTimeFormat(
                                                                        "yMMMd",
                                                                        (currentUserDocument?.documents.toList() ??
                                                                                [])
                                                                            .lastOrNull!
                                                                            .createdAt!,
                                                                        locale:
                                                                            FFLocalizations.of(context).languageCode,
                                                                      ),
                                                                      style:
                                                                          TextStyle(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryText,
                                                                        fontSize:
                                                                            14.0,
                                                                      ),
                                                                    ),
                                                                    TextSpan(
                                                                      text: FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'eo1wnwwt' /*  at  */,
                                                                      ),
                                                                      style:
                                                                          TextStyle(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryText,
                                                                        fontSize:
                                                                            14.0,
                                                                      ),
                                                                    ),
                                                                    TextSpan(
                                                                      text:
                                                                          dateTimeFormat(
                                                                        "jm",
                                                                        (currentUserDocument?.documents.toList() ??
                                                                                [])
                                                                            .lastOrNull!
                                                                            .createdAt!,
                                                                        locale:
                                                                            FFLocalizations.of(context).languageCode,
                                                                      ),
                                                                      style:
                                                                          TextStyle(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryText,
                                                                        fontSize:
                                                                            14.0,
                                                                      ),
                                                                    )
                                                                  ],
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                height: 6.0)),
                                                          ),
                                                          if (responsiveVisibility(
                                                            context: context,
                                                            phone: false,
                                                            tablet: false,
                                                            tabletLandscape:
                                                                false,
                                                            desktop: false,
                                                          ))
                                                            InkWell(
                                                              splashColor: Colors
                                                                  .transparent,
                                                              focusColor: Colors
                                                                  .transparent,
                                                              hoverColor: Colors
                                                                  .transparent,
                                                              highlightColor:
                                                                  Colors
                                                                      .transparent,
                                                              onTap: () async {
                                                                var confirmDialogResponse =
                                                                    await showDialog<
                                                                            bool>(
                                                                          context:
                                                                              context,
                                                                          builder:
                                                                              (alertDialogContext) {
                                                                            return WebViewAware(
                                                                              child: AlertDialog(
                                                                                content: Text('Do you want to delete uploaded file?'),
                                                                                actions: [
                                                                                  TextButton(
                                                                                    onPressed: () => Navigator.pop(alertDialogContext, false),
                                                                                    child: Text('Cancel'),
                                                                                  ),
                                                                                  TextButton(
                                                                                    onPressed: () => Navigator.pop(alertDialogContext, true),
                                                                                    child: Text('Confirm'),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            );
                                                                          },
                                                                        ) ??
                                                                        false;
                                                                if (confirmDialogResponse) {
                                                                  FFAppState()
                                                                      .updateUserCreationStruct(
                                                                    (e) => e
                                                                      ..document =
                                                                          (currentUserDocument?.documents.toList() ?? [])
                                                                              .toList(),
                                                                  );
                                                                  _model.count =
                                                                      (currentUserDocument?.documents.toList() ??
                                                                              [])
                                                                          .length;
                                                                  while (_model
                                                                          .count! >
                                                                      0) {
                                                                    if (FFAppState()
                                                                            .UserCreation
                                                                            .document
                                                                            .elementAtOrNull((_model.count!) -
                                                                                1)
                                                                            ?.name ==
                                                                        'resume') {
                                                                      FFAppState()
                                                                          .updateUserCreationStruct(
                                                                        (e) => e
                                                                          ..updateDocument(
                                                                            (e) =>
                                                                                e[(_model.count!) - 1] = DocumentsStruct(),
                                                                          ),
                                                                      );
                                                                      FFAppState()
                                                                          .update(
                                                                              () {});

                                                                      await currentUserReference!
                                                                          .update({
                                                                        ...mapToFirestore(
                                                                          {
                                                                            'Documents':
                                                                                getDocumentsListFirestoreData(
                                                                              FFAppState().UserCreation.document,
                                                                            ),
                                                                          },
                                                                        ),
                                                                      });
                                                                      return;
                                                                    }
                                                                    _model.count =
                                                                        (_model.count!) -
                                                                            1;
                                                                  }

                                                                  await currentUserReference!
                                                                      .update({
                                                                    ...mapToFirestore(
                                                                      {
                                                                        'Documents':
                                                                            getDocumentsListFirestoreData(
                                                                          FFAppState()
                                                                              .UserCreation
                                                                              .document,
                                                                        ),
                                                                      },
                                                                    ),
                                                                  });
                                                                }
                                                              },
                                                              child: Icon(
                                                                FFIcons
                                                                    .kvector15,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                size: 24.0,
                                                              ),
                                                            ),
                                                        ].divide(SizedBox(
                                                            width: 16.0)),
                                                      ),
                                                    ),
                                                  ]
                                                      .divide(SizedBox(
                                                          height: 12.0))
                                                      .addToStart(SizedBox(
                                                          height: 14.0)),
                                                ),
                                                theme: ExpandableThemeData(
                                                  tapHeaderToExpand: false,
                                                  tapBodyToExpand: false,
                                                  tapBodyToCollapse: false,
                                                  headerAlignment:
                                                      ExpandablePanelHeaderAlignment
                                                          .center,
                                                  hasIcon: true,
                                                  expandIcon: Icons
                                                      .keyboard_arrow_down_sharp,
                                                  collapseIcon: Icons
                                                      .keyboard_arrow_up_sharp,
                                                  iconSize: 28.0,
                                                  iconColor: Color(0xFF2526A4),
                                                  iconPadding:
                                                      EdgeInsets.all(4.0),
                                                ),
                                              ),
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
                                      FlutterFlowLanguageSelector(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        height: 80.0,
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                        borderColor: Colors.transparent,
                                        dropdownIconColor: Color(0xFF2526A4),
                                        borderRadius: 16.0,
                                        textStyle: FlutterFlowTheme.of(context)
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
                                        hideFlags: true,
                                        flagSize: 24.0,
                                        flagTextGap: 16.0,
                                        currentLanguage:
                                            FFLocalizations.of(context)
                                                .languageCode,
                                        languages: FFLocalizations.languages(),
                                        onChanged: (lang) =>
                                            setAppLanguage(context, lang),
                                      ),
                                  ].divide(SizedBox(height: 16.0)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional(0.0, 1.0),
                        child: wrapWithModel(
                          model: _model.navbarModel,
                          updateCallback: () => safeSetState(() {}),
                          child: NavbarWidget(
                            homebg: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            homeicon:
                                FlutterFlowTheme.of(context).secondaryText,
                            contactbg: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            contacticon:
                                FlutterFlowTheme.of(context).secondaryText,
                            settingbg: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            settingicon:
                                FlutterFlowTheme.of(context).secondaryText,
                            profilebg: Color(0x1B212279),
                            profileicon: FlutterFlowTheme.of(context).tertiary,
                            homebar: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            settingsbar: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            profilebar: FlutterFlowTheme.of(context).tertiary,
                          ),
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
