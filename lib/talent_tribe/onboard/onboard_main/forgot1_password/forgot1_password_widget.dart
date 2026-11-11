import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/talent_tribe/components/blank_loading/blank_loading_widget.dart';
import '/index.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'forgot1_password_model.dart';
export 'forgot1_password_model.dart';

class Forgot1PasswordWidget extends StatefulWidget {
  const Forgot1PasswordWidget({super.key});

  static String routeName = 'Forgot1-Password';
  static String routePath = '/forgot-password';

  @override
  State<Forgot1PasswordWidget> createState() => _Forgot1PasswordWidgetState();
}

class _Forgot1PasswordWidgetState extends State<Forgot1PasswordWidget> {
  late Forgot1PasswordModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Forgot1PasswordModel());

    _model.emailTextController ??= TextEditingController();
    _model.emailFocusNode ??= FocusNode();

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
          isEqualTo: 'forgot1-password',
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
        List<TranslationRecord> forgot1PasswordTranslationRecordList =
            snapshot.data!;

        return Title(
            title: 'Forgot1-Password',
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
                body: NestedScrollView(
                  floatHeaderSlivers: false,
                  headerSliverBuilder: (context, _) => [
                    SliverAppBar(
                      expandedHeight: 150.0,
                      pinned: false,
                      floating: false,
                      backgroundColor: FlutterFlowTheme.of(context).tertiary,
                      automaticallyImplyLeading: false,
                      actions: [],
                      flexibleSpace: FlexibleSpaceBar(
                        title: Align(
                          alignment: AlignmentDirectional(-1.0, 0.0),
                          child: Padding(
                            padding: EdgeInsets.all(24.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        context.pop();
                                      },
                                      child: Icon(
                                        Icons.arrow_back,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        size: 24.0,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        valueOrDefault<String>(
                                          FFLocalizations.of(context)
                                              .getVariableText(
                                            enText: () {
                                              if (forgot1PasswordTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageTitle
                                                      .en !=
                                                  '') {
                                                return forgot1PasswordTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageTitle
                                                    .en;
                                              } else if (forgot1PasswordTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageTitle
                                                      .en !=
                                                  '') {
                                                return forgot1PasswordTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageTitle
                                                    .en;
                                              } else {
                                                return forgot1PasswordTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContent
                                                    .pageTitle;
                                              }
                                            }(),
                                            arText: () {
                                              if (forgot1PasswordTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageTitle
                                                      .ar !=
                                                  '') {
                                                return forgot1PasswordTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageTitle
                                                    .ar;
                                              } else if (forgot1PasswordTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageTitle
                                                      .ar !=
                                                  '') {
                                                return forgot1PasswordTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageTitle
                                                    .ar;
                                              } else {
                                                return forgot1PasswordTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContent
                                                    .pageTitle;
                                              }
                                            }(),
                                          ),
                                          'Forgot Password?',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .headlineMedium
                                                        .fontStyle,
                                              ),
                                              color: Colors.white,
                                              fontSize: 24.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 16.0)),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    context.goNamed(SigninWidget.routeName);
                                  },
                                  child: RichText(
                                    textScaler:
                                        MediaQuery.of(context).textScaler,
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: valueOrDefault<String>(
                                            FFLocalizations.of(context)
                                                .getVariableText(
                                              enText: () {
                                                if (forgot1PasswordTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageSubtitle
                                                        .en !=
                                                    '') {
                                                  return forgot1PasswordTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageSubtitle
                                                      .en;
                                                } else if (forgot1PasswordTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageSubtitle
                                                        .en !=
                                                    '') {
                                                  return forgot1PasswordTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageSubtitle
                                                      .en;
                                                } else {
                                                  return forgot1PasswordTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageSubtitle;
                                                }
                                              }(),
                                              arText: () {
                                                if (forgot1PasswordTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageSubtitle
                                                        .ar !=
                                                    '') {
                                                  return forgot1PasswordTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageSubtitle
                                                      .ar;
                                                } else if (forgot1PasswordTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageSubtitle
                                                        .ar !=
                                                    '') {
                                                  return forgot1PasswordTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageSubtitle
                                                      .ar;
                                                } else {
                                                  return forgot1PasswordTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageSubtitle;
                                                }
                                              }(),
                                            ),
                                            'Remember Password? ',
                                          ),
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
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondary,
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
                                        TextSpan(
                                          text: valueOrDefault<String>(
                                            FFLocalizations.of(context)
                                                .getVariableText(
                                              enText: () {
                                                if (forgot1PasswordTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageDescription
                                                        .en !=
                                                    '') {
                                                  return forgot1PasswordTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageDescription
                                                      .en;
                                                } else if (forgot1PasswordTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageDescription
                                                        .en !=
                                                    '') {
                                                  return forgot1PasswordTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageDescription
                                                      .en;
                                                } else {
                                                  return forgot1PasswordTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageDescription;
                                                }
                                              }(),
                                              arText: () {
                                                if (forgot1PasswordTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageDescription
                                                        .ar !=
                                                    '') {
                                                  return forgot1PasswordTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageDescription
                                                      .ar;
                                                } else if (forgot1PasswordTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Header')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageDescription
                                                        .ar !=
                                                    '') {
                                                  return forgot1PasswordTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageDescription
                                                      .ar;
                                                } else {
                                                  return forgot1PasswordTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageDescription;
                                                }
                                              }(),
                                            ),
                                            'Login',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .info,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                                decoration:
                                                    TextDecoration.underline,
                                              ),
                                          mouseCursor: SystemMouseCursors.click,
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () async {
                                              context.pushNamed(
                                                  SigninWidget.routeName);
                                            },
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
                                ),
                              ].divide(SizedBox(height: 8.0)),
                            ),
                          ),
                        ),
                        background: ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.asset(
                            'assets/images/Head_(1).jpg',
                            fit: BoxFit.cover,
                          ),
                        ),
                        centerTitle: false,
                        expandedTitleScale: 1.0,
                      ),
                      elevation: 0.0,
                    )
                  ],
                  body: Builder(
                    builder: (context) {
                      return SafeArea(
                        top: false,
                        child: Padding(
                          padding: EdgeInsets.all(valueOrDefault<double>(
                            MediaQuery.sizeOf(context).width < kBreakpointMedium
                                ? 16.0
                                : 24.0,
                            0.0,
                          )),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 16.0),
                                child: Text(
                                  valueOrDefault<String>(
                                    FFLocalizations.of(context).getVariableText(
                                      enText: () {
                                        if (forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageDescription
                                                .en !=
                                            '') {
                                          return forgot1PasswordTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageDescription
                                              .en;
                                        } else if (forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageDescription
                                                .en !=
                                            '') {
                                          return forgot1PasswordTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageDescription
                                              .en;
                                        } else {
                                          return forgot1PasswordTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContent
                                              .pageDescription;
                                        }
                                      }(),
                                      arText: () {
                                        if (forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageDescription
                                                .ar !=
                                            '') {
                                          return forgot1PasswordTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageDescription
                                              .ar;
                                        } else if (forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageDescription
                                                .ar !=
                                            '') {
                                          return forgot1PasswordTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageDescription
                                              .ar;
                                        } else {
                                          return forgot1PasswordTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContent
                                              .pageDescription;
                                        }
                                      }(),
                                    ),
                                    'Don\'t worry! it happens. Please enter your e-mail ID to fetch your account',
                                  ),
                                  textAlign: TextAlign.start,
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
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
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
                              Form(
                                key: _model.formKey,
                                autovalidateMode: AutovalidateMode.disabled,
                                child: TextFormField(
                                  controller: _model.emailTextController,
                                  focusNode: _model.emailFocusNode,
                                  autofocus: true,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    labelStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                        ),
                                    hintText: valueOrDefault<String>(
                                      FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (forgot1PasswordTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionSubType
                                                  .en !=
                                              '') {
                                            return forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .sectionSubType
                                                .en;
                                          } else if (forgot1PasswordTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionSubType
                                                  .en !=
                                              '') {
                                            return forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .sectionSubType
                                                .en;
                                          } else {
                                            return forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .sectionSubType;
                                          }
                                        }(),
                                        arText: () {
                                          if (forgot1PasswordTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .sectionSubType
                                                  .ar !=
                                              '') {
                                            return forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .sectionSubType
                                                .ar;
                                          } else if (forgot1PasswordTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .sectionSubType
                                                  .ar !=
                                              '') {
                                            return forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .sectionSubType
                                                .ar;
                                          } else {
                                            return forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .sectionSubType;
                                          }
                                        }(),
                                      ),
                                      'Email Address',
                                    ),
                                    hintStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                        ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: FlutterFlowTheme.of(context)
                                            .alternate,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    filled: true,
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  maxLength: 35,
                                  maxLengthEnforcement:
                                      MaxLengthEnforcement.enforced,
                                  buildCounter: (context,
                                          {required currentLength,
                                          required isFocused,
                                          maxLength}) =>
                                      null,
                                  keyboardType: TextInputType.emailAddress,
                                  validator: _model.emailTextControllerValidator
                                      .asValidator(context),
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
                                    if (_model.formKey.currentState == null ||
                                        !_model.formKey.currentState!
                                            .validate()) {
                                      return;
                                    }
                                    if (_model
                                        .emailTextController.text.isEmpty) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            FFLocalizations.of(context).getText(
                                              '076jfx7k' /* Email required! */,
                                            ),
                                          ),
                                        ),
                                      );
                                      return;
                                    }
                                    await authManager.resetPassword(
                                      email: _model.emailTextController.text,
                                      context: context,
                                    );
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          FFLocalizations.of(context)
                                              .getVariableText(
                                            enText:
                                                'Reset link sent to your registered email !',
                                            arText:
                                                'رابط إعادة التعيين المرسل إلى بريدك الإلكتروني المسجل!',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .labelMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelMedium
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .secondary,
                                      ),
                                    );
                                  },
                                  text: valueOrDefault<String>(
                                    FFLocalizations.of(context).getVariableText(
                                      enText: () {
                                        if (forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .sectionTypeTitle
                                                .en !=
                                            '') {
                                          return forgot1PasswordTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .sectionTypeTitle
                                              .en;
                                        } else if (forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .sectionTypeTitle
                                                .en !=
                                            '') {
                                          return forgot1PasswordTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .sectionTypeTitle
                                              .en;
                                        } else {
                                          return forgot1PasswordTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContent
                                              .sectionTypeTitle;
                                        }
                                      }(),
                                      arText: () {
                                        if (forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .sectionTypeTitle
                                                .ar !=
                                            '') {
                                          return forgot1PasswordTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .sectionTypeTitle
                                              .ar;
                                        } else if (forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .sectionTypeTitle
                                                .ar !=
                                            '') {
                                          return forgot1PasswordTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .sectionTypeTitle
                                              .ar;
                                        } else {
                                          return forgot1PasswordTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContent
                                              .sectionTypeTitle;
                                        }
                                      }(),
                                    ),
                                    'Reset Password',
                                  ),
                                  options: FFButtonOptions(
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    height: 40.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: Colors.transparent,
                                    textStyle: FlutterFlowTheme.of(context)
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
                                          fontSize: 14.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    elevation: 0.0,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 100.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .alternate,
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                  Text(
                                    valueOrDefault<String>(
                                      FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (forgot1PasswordTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageSubtitle
                                                  .en !=
                                              '') {
                                            return forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageSubtitle
                                                .en;
                                          } else if (forgot1PasswordTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageSubtitle
                                                  .en !=
                                              '') {
                                            return forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageSubtitle
                                                .en;
                                          } else {
                                            return forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageSubtitle;
                                          }
                                        }(),
                                        arText: () {
                                          if (forgot1PasswordTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageSubtitle
                                                  .ar !=
                                              '') {
                                            return forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageSubtitle
                                                .ar;
                                          } else if (forgot1PasswordTranslationRecordList
                                                  .where((e) =>
                                                      e.type == 'Content')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageSubtitle
                                                  .ar !=
                                              '') {
                                            return forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageSubtitle
                                                .ar;
                                          } else {
                                            return forgot1PasswordTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Content')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageSubtitle;
                                          }
                                        }(),
                                      ),
                                      'Or',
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
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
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
                                  Container(
                                    width: 100.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .alternate,
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                ].divide(SizedBox(width: 16.0)),
                              ),
                              FFButtonWidget(
                                onPressed: () async {
                                  context.goNamed(SigninWidget.routeName);
                                },
                                text: valueOrDefault<String>(
                                  FFLocalizations.of(context).getVariableText(
                                    enText: () {
                                      if (forgot1PasswordTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .en !=
                                          '') {
                                        return forgot1PasswordTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageTitle
                                            .en;
                                      } else if (forgot1PasswordTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .en !=
                                          '') {
                                        return forgot1PasswordTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageTitle
                                            .en;
                                      } else {
                                        return forgot1PasswordTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContent
                                            .pageTitle;
                                      }
                                    }(),
                                    arText: () {
                                      if (forgot1PasswordTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .ar !=
                                          '') {
                                        return forgot1PasswordTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentCustom
                                            .pageTitle
                                            .ar;
                                      } else if (forgot1PasswordTranslationRecordList
                                              .where((e) => e.type == 'Content')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .ar !=
                                          '') {
                                        return forgot1PasswordTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContentAuto
                                            .pageTitle
                                            .ar;
                                      } else {
                                        return forgot1PasswordTranslationRecordList
                                            .where((e) => e.type == 'Content')
                                            .toList()
                                            .firstOrNull
                                            ?.translateContent
                                            .pageTitle;
                                      }
                                    }(),
                                  ),
                                  'Back to Login',
                                ),
                                options: FFButtonOptions(
                                  width: MediaQuery.sizeOf(context).width * 1.0,
                                  height: 50.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      24.0, 0.0, 24.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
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
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                  elevation: 0.0,
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).alternate,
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
                  ),
                ),
              ),
            ));
      },
    );
  }
}
