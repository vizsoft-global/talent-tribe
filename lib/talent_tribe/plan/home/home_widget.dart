import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/components/banner_package/banner_package_widget.dart';
import '/talent_tribe/components/blank_loading/blank_loading_widget.dart';
import '/talent_tribe/components/coming_soon/coming_soon_widget.dart';
import '/talent_tribe/components/navbar/navbar_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    as smooth_page_indicator;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'home_model.dart';
export 'home_model.dart';

class HomeWidget extends StatefulWidget {
  const HomeWidget({super.key});

  static String routeName = 'Home';
  static String routePath = '/home';

  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> {
  late HomeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomeModel());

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
          isEqualTo: 'home',
        ),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Container(
              width: 0.0,
              height: 0.0,
              child: BlankLoadingWidget(),
            ),
          );
        }
        List<TranslationRecord> homeTranslationRecordList = snapshot.data!;

        return Title(
            title: 'Home',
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
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      AuthUserStreamWidget(
                        builder: (context) => Container(
                          width: 50.0,
                          height: 50.0,
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                          ),
                          child: Image.network(
                            valueOrDefault<String>(
                              () {
                                if (currentUserPhoto != '') {
                                  return currentUserPhoto;
                                } else if (currentUserDocument
                                        ?.personal.gender ==
                                    'Male') {
                                  return 'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/talent-tribe-bmgk15/assets/xjhyg3zy1ojt/Male_Icon.jpg';
                                } else if (currentUserDocument
                                        ?.personal.gender ==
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
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              valueOrDefault<String>(
                                FFLocalizations.of(context).getVariableText(
                                  enText: () {
                                    if (homeTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageTitle
                                            .en !=
                                        '') {
                                      return homeTranslationRecordList
                                          .where((e) => e.type == 'Header')
                                          .toList()
                                          .firstOrNull
                                          ?.translateContentCustom
                                          .pageTitle
                                          .en;
                                    } else if (homeTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageTitle
                                            .en !=
                                        '') {
                                      return homeTranslationRecordList
                                          .where((e) => e.type == 'Header')
                                          .toList()
                                          .firstOrNull
                                          ?.translateContentAuto
                                          .pageTitle
                                          .en;
                                    } else {
                                      return homeTranslationRecordList
                                          .where((e) => e.type == 'Header')
                                          .toList()
                                          .firstOrNull
                                          ?.translateContent
                                          .pageTitle;
                                    }
                                  }(),
                                  arText: () {
                                    if (homeTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageTitle
                                            .ar !=
                                        '') {
                                      return homeTranslationRecordList
                                          .where((e) => e.type == 'Header')
                                          .toList()
                                          .firstOrNull
                                          ?.translateContentCustom
                                          .pageTitle
                                          .ar;
                                    } else if (homeTranslationRecordList
                                            .where((e) => e.type == 'Header')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageTitle
                                            .ar !=
                                        '') {
                                      return homeTranslationRecordList
                                          .where((e) => e.type == 'Header')
                                          .toList()
                                          .firstOrNull
                                          ?.translateContentAuto
                                          .pageTitle
                                          .ar;
                                    } else {
                                      return homeTranslationRecordList
                                          .where((e) => e.type == 'Header')
                                          .toList()
                                          .firstOrNull
                                          ?.translateContent
                                          .pageTitle;
                                    }
                                  }(),
                                ),
                                'Hello,',
                              ),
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
                                    color: Color(0xFFB6B6B6),
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                            AuthUserStreamWidget(
                              builder: (context) => Text(
                                currentUserDisplayName,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      fontSize: 20.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (responsiveVisibility(
                        context: context,
                        tabletLandscape: false,
                      ))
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
                  child: FutureBuilder<List<SettingRecord>>(
                    future: querySettingRecordOnce(
                      queryBuilder: (settingRecord) => settingRecord.where(
                        'Type',
                        isEqualTo: 'Company',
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
                              valueColor: AlwaysStoppedAnimation<Color>(
                                FlutterFlowTheme.of(context).primary,
                              ),
                            ),
                          ),
                        );
                      }
                      List<SettingRecord> stackSettingRecordList =
                          snapshot.data!;
                      final stackSettingRecord =
                          stackSettingRecordList.isNotEmpty
                              ? stackSettingRecordList.first
                              : null;

                      return Stack(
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
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0,
                                        valueOrDefault<double>(
                                          MediaQuery.sizeOf(context).width <
                                                  kBreakpointMedium
                                              ? 24.0
                                              : 48.0,
                                          0.0,
                                        ),
                                        0.0,
                                        24.0),
                                    child: Stack(
                                      children: [
                                        if ((currentUserDocument?.documents
                                                        .toList() ??
                                                    [])
                                                .length ==
                                            0)
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    valueOrDefault<double>(
                                                      MediaQuery.sizeOf(context)
                                                                  .width <
                                                              kBreakpointMedium
                                                          ? 24.0
                                                          : 48.0,
                                                      0.0,
                                                    ),
                                                    0.0,
                                                    valueOrDefault<double>(
                                                      MediaQuery.sizeOf(context)
                                                                  .width <
                                                              kBreakpointMedium
                                                          ? 24.0
                                                          : 48.0,
                                                      0.0,
                                                    ),
                                                    0.0),
                                            child: AuthUserStreamWidget(
                                              builder: (context) => Stack(
                                                children: [
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            0.0, 1.0),
                                                    child: Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          1.0,
                                                      height: 170.0,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        image: DecorationImage(
                                                          fit: BoxFit.cover,
                                                          image: Image.asset(
                                                            'assets/images/Frame_1000004185.png',
                                                          ).image,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(16.0),
                                                      ),
                                                      child: Padding(
                                                        padding: EdgeInsets.all(
                                                            16.0),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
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
                                                                  Opacity(
                                                                    opacity:
                                                                        0.64,
                                                                    child: Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        'fpb0y5nx' /* Get your job */,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondaryBackground,
                                                                            fontSize:
                                                                                12.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      '8rtmqdkk' /* 10X FASTER THAN THE OTHERS */,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyLarge
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyLarge
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                  Expanded(
                                                                    child:
                                                                        Align(
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              -1.0,
                                                                              1.0),
                                                                      child:
                                                                          FFButtonWidget(
                                                                        onPressed:
                                                                            () async {
                                                                          context
                                                                              .goNamed(
                                                                            OnboardMain1UploadWidget.routeName,
                                                                            extra: <String,
                                                                                dynamic>{
                                                                              '__transition_info__': TransitionInfo(
                                                                                hasTransition: true,
                                                                                transitionType: PageTransitionType.fade,
                                                                                duration: Duration(milliseconds: 0),
                                                                              ),
                                                                            },
                                                                          );
                                                                        },
                                                                        text: FFLocalizations.of(context)
                                                                            .getText(
                                                                          '7hg2j0v2' /* Upload Now */,
                                                                        ),
                                                                        icon:
                                                                            Icon(
                                                                          FFIcons
                                                                              .kvector16,
                                                                          size:
                                                                              20.0,
                                                                        ),
                                                                        options:
                                                                            FFButtonOptions(
                                                                          height:
                                                                              36.0,
                                                                          padding: EdgeInsetsDirectional.fromSTEB(
                                                                              24.0,
                                                                              0.0,
                                                                              24.0,
                                                                              0.0),
                                                                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                              0.0,
                                                                              0.0,
                                                                              0.0,
                                                                              0.0),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                          textStyle: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).primary,
                                                                                fontSize: 14.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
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
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ]
                                                                    .divide(SizedBox(
                                                                        height:
                                                                            4.0))
                                                                    .addToStart(
                                                                        SizedBox(
                                                                            height:
                                                                                12.0)),
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [],
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            1.6, 12.0),
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                      child: Image.asset(
                                                        'assets/images/Vector_(3).png',
                                                        width: 200.0,
                                                        height: 200.0,
                                                        fit: BoxFit.cover,
                                                        alignment: Alignment(
                                                            0.0, -1.0),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        if ((currentUserDocument?.documents
                                                        .toList() ??
                                                    [])
                                                .length >
                                            0)
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 1.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      valueOrDefault<double>(
                                                        MediaQuery.sizeOf(
                                                                        context)
                                                                    .width <
                                                                kBreakpointMedium
                                                            ? 24.0
                                                            : 48.0,
                                                        0.0,
                                                      ),
                                                      0.0,
                                                      valueOrDefault<double>(
                                                        MediaQuery.sizeOf(
                                                                        context)
                                                                    .width <
                                                                kBreakpointMedium
                                                            ? 24.0
                                                            : 48.0,
                                                        0.0,
                                                      ),
                                                      0.0),
                                              child: AuthUserStreamWidget(
                                                builder: (context) => Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 170.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                    image: DecorationImage(
                                                      fit: BoxFit.cover,
                                                      image: Image.asset(
                                                        'assets/images/Frame_1000004185.png',
                                                      ).image,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16.0),
                                                  ),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      16.0,
                                                                      16.0,
                                                                      0.0,
                                                                      16.0),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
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
                                                                children: [
                                                                  Opacity(
                                                                    opacity:
                                                                        0.64,
                                                                    child: Text(
                                                                      valueOrDefault<
                                                                          String>(
                                                                        FFLocalizations.of(context)
                                                                            .getVariableText(
                                                                          enText:
                                                                              () {
                                                                            if (homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageSubtitle.en !=
                                                                                '') {
                                                                              return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageSubtitle.en;
                                                                            } else if (homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageSubtitle.en !=
                                                                                '') {
                                                                              return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageSubtitle.en;
                                                                            } else {
                                                                              return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.pageSubtitle;
                                                                            }
                                                                          }(),
                                                                          arText:
                                                                              () {
                                                                            if (homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageSubtitle.ar !=
                                                                                '') {
                                                                              return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageSubtitle.ar;
                                                                            } else if (homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageSubtitle.ar !=
                                                                                '') {
                                                                              return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageSubtitle.ar;
                                                                            } else {
                                                                              return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.pageSubtitle;
                                                                            }
                                                                          }(),
                                                                        ),
                                                                        'Hello,',
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondaryBackground,
                                                                            fontSize:
                                                                                12.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    valueOrDefault<
                                                                        String>(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getVariableText(
                                                                        enText:
                                                                            () {
                                                                          if (homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageDescription.en !=
                                                                              '') {
                                                                            return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageDescription.en;
                                                                          } else if (homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageDescription.en !=
                                                                              '') {
                                                                            return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageDescription.en;
                                                                          } else {
                                                                            return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.pageDescription;
                                                                          }
                                                                        }(),
                                                                        arText:
                                                                            () {
                                                                          if (homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageDescription.ar !=
                                                                              '') {
                                                                            return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.pageDescription.ar;
                                                                          } else if (homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageDescription.ar !=
                                                                              '') {
                                                                            return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.pageDescription.ar;
                                                                          } else {
                                                                            return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.pageDescription;
                                                                          }
                                                                        }(),
                                                                      ),
                                                                      '10X FASTER THAN THE OTHERS',
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyLarge
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                          fontSize:
                                                                              16.0,
                                                                          letterSpacing:
                                                                              0.4,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyLarge
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ]
                                                                    .divide(SizedBox(
                                                                        height:
                                                                            4.0))
                                                                    .addToStart(
                                                                        SizedBox(
                                                                            height:
                                                                                12.0)),
                                                              ),
                                                              Expanded(
                                                                child: Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          -1.0,
                                                                          1.0),
                                                                  child:
                                                                      Builder(
                                                                    builder:
                                                                        (context) =>
                                                                            Padding(
                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          16.0),
                                                                      child:
                                                                          FFButtonWidget(
                                                                        onPressed:
                                                                            () async {
                                                                          if (stackSettingRecord?.membershipPurchaseStatus ==
                                                                              true) {
                                                                            context.pushNamed(
                                                                              MembershipPurchaseWidget.routeName,
                                                                              extra: <String, dynamic>{
                                                                                '__transition_info__': TransitionInfo(
                                                                                  hasTransition: true,
                                                                                  transitionType: PageTransitionType.fade,
                                                                                  duration: Duration(milliseconds: 0),
                                                                                ),
                                                                              },
                                                                            );
                                                                          } else {
                                                                            await showDialog(
                                                                              context: context,
                                                                              builder: (dialogContext) {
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
                                                                                        width: 500.0,
                                                                                        child: ComingSoonWidget(),
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                );
                                                                              },
                                                                            );
                                                                          }
                                                                        },
                                                                        text: valueOrDefault<
                                                                            String>(
                                                                          FFLocalizations.of(context)
                                                                              .getVariableText(
                                                                            enText:
                                                                                () {
                                                                              if (homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en != '') {
                                                                                return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en;
                                                                              } else if (homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en != '') {
                                                                                return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en;
                                                                              } else {
                                                                                return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                              }
                                                                            }(),
                                                                            arText:
                                                                                () {
                                                                              if (homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar != '') {
                                                                                return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar;
                                                                              } else if (homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar != '') {
                                                                                return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar;
                                                                              } else {
                                                                                return homeTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                              }
                                                                            }(),
                                                                          ),
                                                                          'Get Now',
                                                                        ),
                                                                        options:
                                                                            FFButtonOptions(
                                                                          height:
                                                                              36.0,
                                                                          padding: EdgeInsetsDirectional.fromSTEB(
                                                                              valueOrDefault<double>(
                                                                                () {
                                                                                  if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                    return 16.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                    return 24.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                    return 24.0;
                                                                                  } else {
                                                                                    return 24.0;
                                                                                  }
                                                                                }(),
                                                                                0.0,
                                                                              ),
                                                                              0.0,
                                                                              valueOrDefault<double>(
                                                                                () {
                                                                                  if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                    return 16.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                    return 24.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                    return 24.0;
                                                                                  } else {
                                                                                    return 24.0;
                                                                                  }
                                                                                }(),
                                                                                0.0,
                                                                              ),
                                                                              0.0),
                                                                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                              0.0,
                                                                              0.0,
                                                                              0.0,
                                                                              0.0),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                          textStyle: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).primary,
                                                                                fontSize: () {
                                                                                  if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                    return 12.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                    return 14.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                    return 14.0;
                                                                                  } else {
                                                                                    return 14.0;
                                                                                  }
                                                                                }(),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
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
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                height: 4.0)),
                                                          ),
                                                        ),
                                                      ),
                                                      FutureBuilder<
                                                          List<PlanRecord>>(
                                                        future:
                                                            queryPlanRecordOnce(
                                                          queryBuilder:
                                                              (planRecord) =>
                                                                  planRecord
                                                                      .where(
                                                            'Status',
                                                            isEqualTo:
                                                                'Publish',
                                                          ),
                                                          limit: 3,
                                                        ),
                                                        builder: (context,
                                                            snapshot) {
                                                          // Customize what your widget looks like when it's loading.
                                                          if (!snapshot
                                                              .hasData) {
                                                            return Center(
                                                              child: SizedBox(
                                                                width: 20.0,
                                                                height: 20.0,
                                                                child:
                                                                    CircularProgressIndicator(
                                                                  valueColor:
                                                                      AlwaysStoppedAnimation<
                                                                          Color>(
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primary,
                                                                  ),
                                                                ),
                                                              ),
                                                            );
                                                          }
                                                          List<PlanRecord>
                                                              bannerPackagePlanRecordList =
                                                              snapshot.data!;

                                                          return wrapWithModel(
                                                            model: _model
                                                                .bannerPackageModel,
                                                            updateCallback: () =>
                                                                safeSetState(
                                                                    () {}),
                                                            updateOnChange:
                                                                true,
                                                            child:
                                                                BannerPackageWidget(
                                                              planList:
                                                                  bannerPackagePlanRecordList,
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ].divide(
                                                        SizedBox(width: 8.0)),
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
                                            alignment:
                                                AlignmentDirectional(1.0, 1.0),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(0.0),
                                              child: SvgPicture.asset(
                                                'assets/images/Group_1000004384.svg',
                                                height: 120.0,
                                                fit: BoxFit.contain,
                                                alignment: Alignment(1.0, 1.0),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional(-1.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          24.0, 0.0, 24.0, 16.0),
                                      child: Text(
                                        valueOrDefault<String>(
                                          FFLocalizations.of(context)
                                              .getVariableText(
                                            enText: () {
                                              if (homeTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .sectionType
                                                      .en !=
                                                  '') {
                                                return homeTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .sectionType
                                                    .en;
                                              } else if (homeTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .sectionType
                                                      .en !=
                                                  '') {
                                                return homeTranslationRecordList
                                                    .where((e) =>
                                                        e.type != 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .sectionType
                                                    .en;
                                              } else {
                                                return homeTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContent
                                                    .sectionType;
                                              }
                                            }(),
                                            arText: () {
                                              if (homeTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .sectionType
                                                      .ar !=
                                                  '') {
                                                return homeTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .sectionType
                                                    .ar;
                                              } else if (homeTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .sectionType
                                                      .ar !=
                                                  '') {
                                                return homeTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .sectionType
                                                    .ar;
                                              } else {
                                                return homeTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContent
                                                    .sectionType;
                                              }
                                            }(),
                                          ),
                                          'Quick Stats',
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
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        24.0, 0.0, 24.0, 24.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        if (stackSettingRecord?.homePageData
                                                .isFwSharedStatus ==
                                            true)
                                          Expanded(
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.43,
                                              height: 145.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                borderRadius:
                                                    BorderRadius.circular(16.0),
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .alternate,
                                                ),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.all(16.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      valueOrDefault<String>(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getVariableText(
                                                          enText: () {
                                                            if (homeTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Content')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageTitle
                                                                    .en !=
                                                                '') {
                                                              return homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageTitle
                                                                  .en;
                                                            } else if (homeTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Content')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageTitle
                                                                    .en !=
                                                                '') {
                                                              return homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageTitle
                                                                  .en;
                                                            } else {
                                                              return homeTranslationRecordList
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
                                                            if (homeTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Content')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageTitle
                                                                    .ar !=
                                                                '') {
                                                              return homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageTitle
                                                                  .ar;
                                                            } else if (homeTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Content')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageTitle
                                                                    .ar !=
                                                                '') {
                                                              return homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageTitle
                                                                  .ar;
                                                            } else {
                                                              return homeTranslationRecordList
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
                                                        'Shared',
                                                      ),
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            fontSize: 14.0,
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
                                                    Text(
                                                      stackSettingRecord!
                                                          .homePageData
                                                          .featureWidgetShared
                                                          .toString(),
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
                                                            color: Color(
                                                                0xFFFFBD41),
                                                            fontSize: 24.0,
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
                                                    Expanded(
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getVariableText(
                                                            enText: () {
                                                              if (homeTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Content')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .pageSubtitle
                                                                      .en !=
                                                                  '') {
                                                                return homeTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Content')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageSubtitle
                                                                    .en;
                                                              } else if (homeTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Content')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .pageSubtitle
                                                                      .en !=
                                                                  '') {
                                                                return homeTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Content')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageSubtitle
                                                                    .en;
                                                              } else {
                                                                return homeTranslationRecordList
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
                                                              if (homeTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Content')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .pageSubtitle
                                                                      .ar !=
                                                                  '') {
                                                                return homeTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Content')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageSubtitle
                                                                    .ar;
                                                              } else if (homeTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Content')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .pageSubtitle
                                                                      .ar !=
                                                                  '') {
                                                                return homeTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Content')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageSubtitle
                                                                    .ar;
                                                              } else {
                                                                return homeTranslationRecordList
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
                                                          'Shared to Number of employers',
                                                        ),
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              font: GoogleFonts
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
                                                              fontSize: 12.0,
                                                              letterSpacing:
                                                                  0.0,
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
                                                  ].divide(
                                                      SizedBox(height: 8.0)),
                                                ),
                                              ),
                                            ),
                                          ),
                                        Expanded(
                                          child: Container(
                                            key: ValueKey('Container_wzho'),
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                0.43,
                                            height: 145.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                              ),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.all(16.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  if (valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.memberStatus,
                                                          false) ==
                                                      true)
                                                    AuthUserStreamWidget(
                                                      builder: (context) =>
                                                          Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            valueOrDefault<
                                                                String>(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getVariableText(
                                                                enText: () {
                                                                  if (homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Extra')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageTitle
                                                                          .en !=
                                                                      '') {
                                                                    return homeTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Extra')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .pageTitle
                                                                        .en;
                                                                  } else if (homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Extra')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageTitle
                                                                          .en !=
                                                                      '') {
                                                                    return homeTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Extra')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .pageTitle
                                                                        .en;
                                                                  } else {
                                                                    return homeTranslationRecordList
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
                                                                  if (homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Extra')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageTitle
                                                                          .ar !=
                                                                      '') {
                                                                    return homeTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Extra')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .pageTitle
                                                                        .ar;
                                                                  } else if (homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Extra')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageTitle
                                                                          .ar !=
                                                                      '') {
                                                                    return homeTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Extra')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .pageTitle
                                                                        .ar;
                                                                  } else {
                                                                    return homeTranslationRecordList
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
                                                              'Status',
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
                                                                            .w500,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  fontSize:
                                                                      14.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                          ),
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
                                                              context.pushNamed(
                                                                  MyMembershipWidget
                                                                      .routeName);
                                                            },
                                                            child: Text(
                                                              valueOrDefault<
                                                                  String>(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                                  enText: () {
                                                                    if (homeTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Extra')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageSubtitle
                                                                            .en !=
                                                                        '') {
                                                                      return homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Extra')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageSubtitle
                                                                          .en;
                                                                    } else if (homeTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Extra')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageSubtitle
                                                                            .en !=
                                                                        '') {
                                                                      return homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Extra')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageSubtitle
                                                                          .en;
                                                                    } else {
                                                                      return homeTranslationRecordList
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
                                                                    if (homeTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Extra')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageSubtitle
                                                                            .ar !=
                                                                        '') {
                                                                      return homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Extra')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageSubtitle
                                                                          .ar;
                                                                    } else if (homeTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Extra')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageSubtitle
                                                                            .ar !=
                                                                        '') {
                                                                      return homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Extra')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageSubtitle
                                                                          .ar;
                                                                    } else {
                                                                      return homeTranslationRecordList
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
                                                                'Active',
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
                                                                    color: Color(
                                                                        0xFF4FC082),
                                                                    fontSize:
                                                                        24.0,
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
                                                          Expanded(
                                                            child: Text(
                                                              valueOrDefault<
                                                                  String>(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                                  enText: () {
                                                                    if (homeTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Extra')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageDescription
                                                                            .en !=
                                                                        '') {
                                                                      return homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Extra')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageDescription
                                                                          .en;
                                                                    } else if (homeTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Extra')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageDescription
                                                                            .en !=
                                                                        '') {
                                                                      return homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Extra')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageDescription
                                                                          .en;
                                                                    } else {
                                                                      return homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Extra')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContent
                                                                          .pageDescription;
                                                                    }
                                                                  }(),
                                                                  arText: () {
                                                                    if (homeTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Extra')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageDescription
                                                                            .ar !=
                                                                        '') {
                                                                      return homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Extra')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageDescription
                                                                          .ar;
                                                                    } else if (homeTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Extra')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageDescription
                                                                            .ar !=
                                                                        '') {
                                                                      return homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Extra')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageDescription
                                                                          .ar;
                                                                    } else {
                                                                      return homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Extra')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContent
                                                                          .pageDescription;
                                                                    }
                                                                  }(),
                                                                ),
                                                                'Your membership status',
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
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
                                                                    fontSize:
                                                                        12.0,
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
                                                        ].divide(SizedBox(
                                                            height: 8.0)),
                                                      ),
                                                    ),
                                                  if (valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.memberStatus,
                                                          false) ==
                                                      false)
                                                    Expanded(
                                                      child: Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Builder(
                                                          builder: (context) =>
                                                              AuthUserStreamWidget(
                                                            builder:
                                                                (context) =>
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
                                                                if (stackSettingRecord
                                                                        ?.membershipPurchaseStatus ==
                                                                    true) {
                                                                  context
                                                                      .pushNamed(
                                                                    MembershipPurchaseWidget
                                                                        .routeName,
                                                                    extra: <String,
                                                                        dynamic>{
                                                                      '__transition_info__':
                                                                          TransitionInfo(
                                                                        hasTransition:
                                                                            true,
                                                                        transitionType:
                                                                            PageTransitionType.fade,
                                                                        duration:
                                                                            Duration(milliseconds: 0),
                                                                      ),
                                                                    },
                                                                  );
                                                                } else {
                                                                  await showDialog(
                                                                    context:
                                                                        context,
                                                                    builder:
                                                                        (dialogContext) {
                                                                      return Dialog(
                                                                        elevation:
                                                                            0,
                                                                        insetPadding:
                                                                            EdgeInsets.zero,
                                                                        backgroundColor:
                                                                            Colors.transparent,
                                                                        alignment:
                                                                            AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                        child:
                                                                            WebViewAware(
                                                                          child:
                                                                              GestureDetector(
                                                                            onTap:
                                                                                () {
                                                                              FocusScope.of(dialogContext).unfocus();
                                                                              FocusManager.instance.primaryFocus?.unfocus();
                                                                            },
                                                                            child:
                                                                                Container(
                                                                              width: 500.0,
                                                                              child: ComingSoonWidget(),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    },
                                                                  );
                                                                }
                                                              },
                                                              child: Text(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                                  enText: () {
                                                                    if (homeTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageDescription
                                                                            .en !=
                                                                        '') {
                                                                      return homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageDescription
                                                                          .en;
                                                                    } else if (homeTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageDescription
                                                                            .en !=
                                                                        '') {
                                                                      return homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageDescription
                                                                          .en;
                                                                    } else {
                                                                      return homeTranslationRecordList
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
                                                                    if (homeTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageDescription
                                                                            .ar !=
                                                                        '') {
                                                                      return homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageDescription
                                                                          .ar;
                                                                    } else if (homeTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Content')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageDescription
                                                                            .ar !=
                                                                        '') {
                                                                      return homeTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageDescription
                                                                          .ar;
                                                                    } else {
                                                                      return homeTranslationRecordList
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
                                                                textAlign:
                                                                    TextAlign
                                                                        .start,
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
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary,
                                                                      fontSize:
                                                                          16.0,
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
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 16.0)),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        24.0, 0.0, 24.0, 24.0),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(24.0),
                                        border: Border.all(
                                          color: FlutterFlowTheme.of(context)
                                              .alternate,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(16.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        enText: () {
                                                          if (homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .sectionTypeTitle
                                                                  .en !=
                                                              '') {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .sectionTypeTitle
                                                                .en;
                                                          } else if (homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .sectionTypeTitle
                                                                  .en !=
                                                              '') {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .sectionTypeTitle
                                                                .en;
                                                          } else {
                                                            return homeTranslationRecordList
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
                                                          if (homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .sectionTypeTitle
                                                                  .ar !=
                                                              '') {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .sectionTypeTitle
                                                                .ar;
                                                          } else if (homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .sectionTypeTitle
                                                                  .ar !=
                                                              '') {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .sectionTypeTitle
                                                                .ar;
                                                          } else {
                                                            return homeTranslationRecordList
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
                                                      textAlign:
                                                          TextAlign.start,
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
                                                            fontSize: 16.0,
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
                                                  Text(
                                                    FFLocalizations.of(context)
                                                        .getVariableText(
                                                      enText: () {
                                                        if (homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .sectionSubType
                                                                .en !=
                                                            '') {
                                                          return homeTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionSubType
                                                              .en;
                                                        } else if (homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .sectionSubType
                                                                .en !=
                                                            '') {
                                                          return homeTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionSubType
                                                              .en;
                                                        } else {
                                                          return homeTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContent
                                                              .sectionSubType;
                                                        }
                                                      }(),
                                                      arText: () {
                                                        if (homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .sectionSubType
                                                                .ar !=
                                                            '') {
                                                          return homeTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionSubType
                                                              .ar;
                                                        } else if (homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .sectionSubType
                                                                .ar !=
                                                            '') {
                                                          return homeTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionSubType
                                                              .ar;
                                                        } else {
                                                          return homeTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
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
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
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
                                                  FFButtonWidget(
                                                    onPressed: () async {
                                                      context.goNamed(
                                                          AboutUsWidget
                                                              .routeName);
                                                    },
                                                    text:
                                                        valueOrDefault<String>(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        enText: () {
                                                          if (homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .sectionType
                                                                  .en !=
                                                              '') {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .sectionType
                                                                .en;
                                                          } else if (homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .sectionType
                                                                  .en !=
                                                              '') {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .sectionType
                                                                .en;
                                                          } else {
                                                            return homeTranslationRecordList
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
                                                          if (homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .sectionType
                                                                  .ar !=
                                                              '') {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .sectionType
                                                                .ar;
                                                          } else if (homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .sectionType
                                                                  .ar !=
                                                              '') {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .sectionType
                                                                .ar;
                                                          } else {
                                                            return homeTranslationRecordList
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
                                                      'Learn More',
                                                    ),
                                                    options: FFButtonOptions(
                                                      height: 35.0,
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  16.0,
                                                                  0.0,
                                                                  16.0,
                                                                  0.0),
                                                      iconPadding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      textStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: Colors
                                                                    .white,
                                                                fontSize: 14.0,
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
                                                      elevation: 0.0,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(height: 8.0)),
                                              ),
                                            ),
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(0.0),
                                              child: Image.asset(
                                                'assets/images/homeLogo.png',
                                                height: 35.0,
                                                fit: BoxFit.contain,
                                                alignment: Alignment(0.0, 0.0),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 16.0)),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        24.0, 0.0, 24.0, 24.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        if (stackSettingRecord?.homePageData
                                                .isFwCompaniesStatus ==
                                            true)
                                          Expanded(
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.43,
                                              height: 150.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                borderRadius:
                                                    BorderRadius.circular(16.0),
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .alternate,
                                                ),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.all(16.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        enText: () {
                                                          if (homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageTitle
                                                                  .en !=
                                                              '') {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageTitle
                                                                .en;
                                                          } else if (homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageTitle
                                                                  .en !=
                                                              '') {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageTitle
                                                                .en;
                                                          } else {
                                                            return homeTranslationRecordList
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
                                                          if (homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageTitle
                                                                  .ar !=
                                                              '') {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageTitle
                                                                .ar;
                                                          } else if (homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageTitle
                                                                  .ar !=
                                                              '') {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageTitle
                                                                .ar;
                                                          } else {
                                                            return homeTranslationRecordList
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
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            fontSize: 16.0,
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
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  12.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        stackSettingRecord!
                                                            .homePageData
                                                            .featureWidgetCompanies
                                                            .toString(),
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
                                                              color: Color(
                                                                  0xFF2426A3),
                                                              fontSize: 24.0,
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
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  8.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getVariableText(
                                                          enText: () {
                                                            if (homeTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageSubtitle
                                                                    .en !=
                                                                '') {
                                                              return homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageSubtitle
                                                                  .en;
                                                            } else if (homeTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageSubtitle
                                                                    .en !=
                                                                '') {
                                                              return homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageSubtitle
                                                                  .en;
                                                            } else {
                                                              return homeTranslationRecordList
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
                                                            if (homeTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageSubtitle
                                                                    .ar !=
                                                                '') {
                                                              return homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageSubtitle
                                                                  .ar;
                                                            } else if (homeTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageSubtitle
                                                                    .ar !=
                                                                '') {
                                                              return homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageSubtitle
                                                                  .ar;
                                                            } else {
                                                              return homeTranslationRecordList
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
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              fontSize: 12.0,
                                                              letterSpacing:
                                                                  0.0,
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
                                            ),
                                          ),
                                        if (stackSettingRecord
                                                ?.homePageData.isFwJobStatus ==
                                            true)
                                          Expanded(
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.43,
                                              height: 150.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                borderRadius:
                                                    BorderRadius.circular(16.0),
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .alternate,
                                                ),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.all(16.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        enText: () {
                                                          if (homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .sectionSubType
                                                                  .en !=
                                                              '') {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .sectionSubType
                                                                .en;
                                                          } else if (homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .sectionSubType
                                                                  .en !=
                                                              '') {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .sectionSubType
                                                                .en;
                                                          } else {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContent
                                                                .sectionSubType;
                                                          }
                                                        }(),
                                                        arText: () {
                                                          if (homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .sectionType
                                                                  .ar !=
                                                              '') {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .sectionType
                                                                .ar;
                                                          } else if (homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .sectionType
                                                                  .ar !=
                                                              '') {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .sectionType
                                                                .ar;
                                                          } else {
                                                            return homeTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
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
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            fontSize: 16.0,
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
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  12.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        stackSettingRecord!
                                                            .homePageData
                                                            .featureWidgetJobs
                                                            .toString(),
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
                                                              color: Color(
                                                                  0xFF2426A3),
                                                              fontSize: 24.0,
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
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  8.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getVariableText(
                                                          enText: () {
                                                            if (homeTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .sectionTypeTitle
                                                                    .en !=
                                                                '') {
                                                              return homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .sectionTypeTitle
                                                                  .en;
                                                            } else if (homeTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .sectionTypeTitle
                                                                    .en !=
                                                                '') {
                                                              return homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .sectionTypeTitle
                                                                  .en;
                                                            } else {
                                                              return homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContent
                                                                  .sectionTypeTitle;
                                                            }
                                                          }(),
                                                          arText: () {
                                                            if (homeTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .sectionTypeTitle
                                                                    .ar !=
                                                                '') {
                                                              return homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .sectionTypeTitle
                                                                  .ar;
                                                            } else if (homeTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .sectionTypeTitle
                                                                    .ar !=
                                                                '') {
                                                              return homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .sectionTypeTitle
                                                                  .ar;
                                                            } else {
                                                              return homeTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContent
                                                                  .sectionTypeTitle;
                                                            }
                                                          }(),
                                                        ),
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              font: GoogleFonts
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
                                                              fontSize: 12.0,
                                                              letterSpacing:
                                                                  0.0,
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
                                            ),
                                          ),
                                      ].divide(SizedBox(width: 16.0)),
                                    ),
                                  ),
                                  if (stackSettingRecord
                                          ?.homePageData.isTestimonialStatus ==
                                      true)
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 30.0),
                                      child: Builder(
                                        builder: (context) {
                                          final testimonialsList =
                                              stackSettingRecord?.homePageData
                                                      .testimonials
                                                      .where((e) =>
                                                          e.status == 'active')
                                                      .toList()
                                                      .toList() ??
                                                  [];

                                          return Container(
                                            width: double.infinity,
                                            height: 180.0,
                                            child: Stack(
                                              children: [
                                                PageView.builder(
                                                  controller: _model
                                                          .pageViewController ??=
                                                      PageController(
                                                          initialPage: max(
                                                              0,
                                                              min(
                                                                  0,
                                                                  testimonialsList
                                                                          .length -
                                                                      1))),
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  itemCount:
                                                      testimonialsList.length,
                                                  itemBuilder: (context,
                                                      testimonialsListIndex) {
                                                    final testimonialsListItem =
                                                        testimonialsList[
                                                            testimonialsListIndex];
                                                    return Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  24.0,
                                                                  0.0,
                                                                  24.0,
                                                                  0.0),
                                                      child: Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      24.0),
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .alternate,
                                                          ),
                                                        ),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Expanded(
                                                              child: Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        16.0,
                                                                        16.0,
                                                                        16.0),
                                                                child: Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Text(
                                                                      testimonialsListItem
                                                                          .testimoniaName,
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FontWeight.normal,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondaryText,
                                                                            fontSize:
                                                                                12.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                    Flexible(
                                                                      child:
                                                                          Text(
                                                                        testimonialsListItem
                                                                            .testimoniaMessage,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FontStyle.italic,
                                                                              ),
                                                                              fontSize: 14.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FontStyle.italic,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                    Text(
                                                                      '- ${testimonialsListItem.testimoniaDesignation}',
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
                                                                                FlutterFlowTheme.of(context).secondaryText,
                                                                            fontSize:
                                                                                13.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      height:
                                                                          8.0)),
                                                                ),
                                                              ),
                                                            ),
                                                            if (testimonialsListItem
                                                                        .testimoniaImage !=
                                                                    '')
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            16.0,
                                                                            8.0,
                                                                            0.0),
                                                                child:
                                                                    ClipRRect(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                  child: Image
                                                                      .network(
                                                                    testimonialsListItem
                                                                        .testimoniaImage,
                                                                    fit: BoxFit
                                                                        .contain,
                                                                    alignment:
                                                                        Alignment(
                                                                            1.0,
                                                                            1.0),
                                                                  ),
                                                                ),
                                                              ),
                                                          ],
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 1.0),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                0.0, 16.0),
                                                    child: smooth_page_indicator
                                                        .SmoothPageIndicator(
                                                      controller: _model
                                                              .pageViewController ??=
                                                          PageController(
                                                              initialPage: max(
                                                                  0,
                                                                  min(
                                                                      0,
                                                                      testimonialsList
                                                                              .length -
                                                                          1))),
                                                      count: testimonialsList
                                                          .length,
                                                      axisDirection:
                                                          Axis.horizontal,
                                                      onDotClicked: (i) async {
                                                        await _model
                                                            .pageViewController!
                                                            .animateToPage(
                                                          i,
                                                          duration: Duration(
                                                              milliseconds:
                                                                  500),
                                                          curve: Curves.ease,
                                                        );
                                                        safeSetState(() {});
                                                      },
                                                      effect:
                                                          smooth_page_indicator
                                                              .SlideEffect(
                                                        spacing: 8.0,
                                                        radius: 8.0,
                                                        dotWidth: 8.0,
                                                        dotHeight: 8.0,
                                                        dotColor:
                                                            Color(0x2614181B),
                                                        activeDotColor:
                                                            Color(0x8014181B),
                                                        paintStyle:
                                                            PaintingStyle.fill,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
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
                                homebg: Color(0x1B212279),
                                homeicon: FlutterFlowTheme.of(context).tertiary,
                                contactbg: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                contacticon:
                                    FlutterFlowTheme.of(context).secondaryText,
                                settingbg: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                settingicon:
                                    FlutterFlowTheme.of(context).secondaryText,
                                profilebg: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                profileicon:
                                    FlutterFlowTheme.of(context).secondaryText,
                                homebar: FlutterFlowTheme.of(context).tertiary,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ));
      },
    );
  }
}
