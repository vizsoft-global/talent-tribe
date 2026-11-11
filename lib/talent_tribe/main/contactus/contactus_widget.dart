import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/components/navbar/navbar_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'contactus_model.dart';
export 'contactus_model.dart';

class ContactusWidget extends StatefulWidget {
  const ContactusWidget({super.key});

  static String routeName = 'Contactus';
  static String routePath = '/contactus';

  @override
  State<ContactusWidget> createState() => _ContactusWidgetState();
}

class _ContactusWidgetState extends State<ContactusWidget> {
  late ContactusModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ContactusModel());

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
          isEqualTo: 'contactus',
        ),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 5.0,
                height: 5.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Color(0x00202178),
                  ),
                ),
              ),
            ),
          );
        }
        List<TranslationRecord> contactusTranslationRecordList = snapshot.data!;

        return Title(
            title: 'Contactus',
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
                              if (contactusTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentCustom
                                      .sectionType
                                      .en !=
                                  '') {
                                return contactusTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentCustom
                                    .sectionType
                                    .en;
                              } else if (contactusTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentAuto
                                      .sectionType
                                      .en !=
                                  '') {
                                return contactusTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentAuto
                                    .sectionType
                                    .en;
                              } else {
                                return contactusTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContent
                                    .sectionType;
                              }
                            }(),
                            arText: () {
                              if (contactusTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentCustom
                                      .sectionType
                                      .ar !=
                                  '') {
                                return contactusTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentCustom
                                    .sectionType
                                    .ar;
                              } else if (contactusTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentAuto
                                      .sectionType
                                      .ar !=
                                  '') {
                                return contactusTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentAuto
                                    .sectionType
                                    .ar;
                              } else {
                                return contactusTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContent
                                    .sectionType;
                              }
                            }(),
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
                                color: FlutterFlowTheme.of(context).primaryText,
                                fontSize: 16.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleMedium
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
                                child: SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 16.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getVariableText(
                                                          enText: () {
                                                            if (contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Header')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageSubtitle
                                                                    .en !=
                                                                '') {
                                                              return contactusTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageSubtitle
                                                                  .en;
                                                            } else if (contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Header')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageSubtitle
                                                                    .en !=
                                                                '') {
                                                              return contactusTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageSubtitle
                                                                  .en;
                                                            } else {
                                                              return contactusTranslationRecordList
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
                                                            if (contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Header')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageSubtitle
                                                                    .ar !=
                                                                '') {
                                                              return contactusTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageSubtitle
                                                                  .ar;
                                                            } else if (contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Header')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageSubtitle
                                                                    .ar !=
                                                                '') {
                                                              return contactusTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageSubtitle
                                                                  .ar;
                                                            } else {
                                                              return contactusTranslationRecordList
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
                                                                  fontSize:
                                                                      18.0,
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
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 8.0)),
                                                ),
                                              ),
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                                child: SvgPicture.asset(
                                                  'assets/images/Group_1000004377.svg',
                                                  fit: BoxFit.cover,
                                                  alignment:
                                                      Alignment(0.0, 0.0),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          boxShadow: [
                                            BoxShadow(
                                              blurRadius: 18.1,
                                              color: Color(0x16000000),
                                              offset: Offset(
                                                0.0,
                                                4.0,
                                              ),
                                              spreadRadius: 0.0,
                                            )
                                          ],
                                          borderRadius:
                                              BorderRadius.circular(16.0),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(16.0),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                valueOrDefault<String>(
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (contactusTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Support_Phone')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionTypeTitle
                                                              .en !=
                                                          '') {
                                                        return contactusTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Support_Phone')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .en;
                                                      } else if (contactusTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Support_Phone')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionTypeTitle
                                                              .en !=
                                                          '') {
                                                        return contactusTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Support_Phone')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .en;
                                                      } else {
                                                        return contactusTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Support_Phone')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContent
                                                            .sectionTypeTitle;
                                                      }
                                                    }(),
                                                    arText: () {
                                                      if (contactusTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Support_Phone')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionTypeTitle
                                                              .ar !=
                                                          '') {
                                                        return contactusTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Support_Phone')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .ar;
                                                      } else if (contactusTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Support_Phone')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionTypeTitle
                                                              .ar !=
                                                          '') {
                                                        return contactusTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Support_Phone')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .ar;
                                                      } else {
                                                        return contactusTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Support_Phone')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContent
                                                            .sectionTypeTitle;
                                                      }
                                                    }(),
                                                  ),
                                                  'Customer Support',
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w600,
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
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Icon(
                                                    FFIcons.kvector24,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                    size: 24.0,
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        valueOrDefault<String>(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getVariableText(
                                                            enText: () {
                                                              if (contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Support_Phone')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .pageTitle
                                                                      .en !=
                                                                  '') {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Support_Phone')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageTitle
                                                                    .en;
                                                              } else if (contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Support_Phone')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .pageTitle
                                                                      .en !=
                                                                  '') {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Support_Phone')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageTitle
                                                                    .en;
                                                              } else {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Support_Phone')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContent
                                                                    .pageTitle;
                                                              }
                                                            }(),
                                                            arText: () {
                                                              if (contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Support_Phone')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .pageTitle
                                                                      .ar !=
                                                                  '') {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Support_Phone')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageTitle
                                                                    .ar;
                                                              } else if (contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Support_Phone')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .pageTitle
                                                                      .ar !=
                                                                  '') {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Support_Phone')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageTitle
                                                                    .ar;
                                                              } else {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Support_Phone')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContent
                                                                    .pageTitle;
                                                              }
                                                            }(),
                                                          ),
                                                          'Contact Us',
                                                        ),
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
                                                                  color: Color(
                                                                      0xFFB0B0BB),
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
                                                          await launchURL(
                                                              'tel:+965 69973312');
                                                        },
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            '4enzuma1' /* +965 69973312 */,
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
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 8.0)),
                                                  ),
                                                ].divide(SizedBox(width: 16.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Icon(
                                                    FFIcons.kvector23,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                    size: 18.0,
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(4.0, 0.0,
                                                                0.0, 0.0),
                                                    child: Column(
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
                                                                if (contactusTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Support_Email')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .pageTitle
                                                                        .en !=
                                                                    '') {
                                                                  return contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Support_Email')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .pageTitle
                                                                      .en;
                                                                } else if (contactusTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Support_Email')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .pageTitle
                                                                        .en !=
                                                                    '') {
                                                                  return contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Support_Email')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .pageTitle
                                                                      .en;
                                                                } else {
                                                                  return contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Support_Email')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContent
                                                                      .pageTitle;
                                                                }
                                                              }(),
                                                              arText: () {
                                                                if (contactusTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Support_Email')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .pageTitle
                                                                        .ar !=
                                                                    '') {
                                                                  return contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Support_Email')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .pageTitle
                                                                      .ar;
                                                                } else if (contactusTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Support_Email')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .pageTitle
                                                                        .ar !=
                                                                    '') {
                                                                  return contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Support_Email')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .pageTitle
                                                                      .ar;
                                                                } else {
                                                                  return contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Support_Email')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContent
                                                                      .pageTitle;
                                                                }
                                                              }(),
                                                            ),
                                                            'Email Address',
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
                                                                color: Color(
                                                                    0xFFB0B0BB),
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
                                                        InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            await launchURL(
                                                                'mailto:team@talenttribekw.com');
                                                          },
                                                          child: Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                              'gczhjedp' /* info@talenttribe.org */,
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
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 8.0)),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 16.0)),
                                              ),
                                            ].divide(SizedBox(height: 24.0)),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          boxShadow: [
                                            BoxShadow(
                                              blurRadius: 18.1,
                                              color: Color(0x16000000),
                                              offset: Offset(
                                                0.0,
                                                4.0,
                                              ),
                                              spreadRadius: 0.0,
                                            )
                                          ],
                                          borderRadius:
                                              BorderRadius.circular(16.0),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(16.0),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                valueOrDefault<String>(
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (contactusTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Social_Instagram')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionTypeTitle
                                                              .en !=
                                                          '') {
                                                        return contactusTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Social_Instagram')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .en;
                                                      } else if (contactusTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Social_Instagram')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionTypeTitle
                                                              .en !=
                                                          '') {
                                                        return contactusTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Social_Instagram')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .en;
                                                      } else {
                                                        return contactusTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Social_Instagram')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContent
                                                            .sectionTypeTitle;
                                                      }
                                                    }(),
                                                    arText: () {
                                                      if (contactusTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Social_Instagram')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionTypeTitle
                                                              .ar !=
                                                          '') {
                                                        return contactusTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Social_Instagram')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .ar;
                                                      } else if (contactusTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Social_Instagram')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionTypeTitle
                                                              .ar !=
                                                          '') {
                                                        return contactusTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Social_Instagram')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .ar;
                                                      } else {
                                                        return contactusTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Social_Instagram')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContent
                                                            .sectionTypeTitle;
                                                      }
                                                    }(),
                                                  ),
                                                  'Social Media',
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w600,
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
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  FaIcon(
                                                    FaIconData(const IconData(
                                                        /* linkedin */ 0xf08c,
                                                        fontFamily:
                                                            'FontAwesomeBrands',
                                                        fontPackage:
                                                            'font_awesome_flutter')),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                    size: 24.0,
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        valueOrDefault<String>(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getVariableText(
                                                            enText: () {
                                                              if (contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Social_Linkedin')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .pageTitle
                                                                      .en !=
                                                                  '') {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Social_Linkedin')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageTitle
                                                                    .en;
                                                              } else if (contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Social_Linkedin')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .pageTitle
                                                                      .en !=
                                                                  '') {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Social_Linkedin')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageTitle
                                                                    .en;
                                                              } else {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Social_Linkedin')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContent
                                                                    .pageTitle;
                                                              }
                                                            }(),
                                                            arText: () {
                                                              if (contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Social_Linkedin')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .pageTitle
                                                                      .ar !=
                                                                  '') {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Social_Linkedin')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageTitle
                                                                    .ar;
                                                              } else if (contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Social_Linkedin')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .pageTitle
                                                                      .ar !=
                                                                  '') {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Social_Linkedin')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageTitle
                                                                    .ar;
                                                              } else {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Social_Linkedin')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContent
                                                                    .pageTitle;
                                                              }
                                                            }(),
                                                          ),
                                                          'Linked In',
                                                        ),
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
                                                                  color: Color(
                                                                      0xFFB0B0BB),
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
                                                          await launchURL(
                                                              'https://www.linkedin.com/company/talent-tribe-kwt/');
                                                        },
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            'n3kvat7f' /* talent-tribe-kwt */,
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
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 8.0)),
                                                  ),
                                                ].divide(SizedBox(width: 16.0)),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Icon(
                                                    FFIcons.kvector27,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                    size: 24.0,
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        valueOrDefault<String>(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getVariableText(
                                                            enText: () {
                                                              if (contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Social_Instagram')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .pageTitle
                                                                      .en !=
                                                                  '') {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Support_Phone')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageTitle
                                                                    .en;
                                                              } else if (contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Support_Phone')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .pageTitle
                                                                      .en !=
                                                                  '') {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Support_Phone')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageTitle
                                                                    .en;
                                                              } else {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Support_Phone')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContent
                                                                    .pageTitle;
                                                              }
                                                            }(),
                                                            arText: () {
                                                              if (contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Support_Phone')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .pageTitle
                                                                      .ar !=
                                                                  '') {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Support_Phone')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageTitle
                                                                    .ar;
                                                              } else if (contactusTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Support_Phone')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .pageTitle
                                                                      .ar !=
                                                                  '') {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Support_Phone')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageTitle
                                                                    .ar;
                                                              } else {
                                                                return contactusTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Support_Phone')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContent
                                                                    .pageTitle;
                                                              }
                                                            }(),
                                                          ),
                                                          'Instagram',
                                                        ),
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
                                                                  color: Color(
                                                                      0xFFB0B0BB),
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
                                                          await launchURL(
                                                              'https://www.instagram.com/talenttribekwt');
                                                        },
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            '3rurycny' /* @talenttribekwt */,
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
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 8.0)),
                                                  ),
                                                ].divide(SizedBox(width: 16.0)),
                                              ),
                                            ].divide(SizedBox(height: 24.0)),
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      wrapWithModel(
                        model: _model.userStatusModel,
                        updateCallback: () => safeSetState(() {}),
                        child: UserStatusWidget(),
                      ),
                      wrapWithModel(
                        model: _model.appVersionCheckerModel,
                        updateCallback: () => safeSetState(() {}),
                        updateOnChange: true,
                        child: AppVersionCheckerWidget(),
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
                            contactbg: Color(0x1B212279),
                            contacticon: FlutterFlowTheme.of(context).tertiary,
                            settingbg: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            settingicon:
                                FlutterFlowTheme.of(context).secondaryText,
                            profilebg: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            profileicon:
                                FlutterFlowTheme.of(context).secondaryText,
                            homebar: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            contactbar: FlutterFlowTheme.of(context).tertiary,
                            settingsbar: FlutterFlowTheme.of(context)
                                .secondaryBackground,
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
