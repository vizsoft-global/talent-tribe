import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/talent_tribe/components/blank_loading/blank_loading_widget.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'signup_model.dart';
export 'signup_model.dart';

class SignupWidget extends StatefulWidget {
  const SignupWidget({super.key});

  static String routeName = 'Signup';
  static String routePath = '/signup';

  @override
  State<SignupWidget> createState() => _SignupWidgetState();
}

class _SignupWidgetState extends State<SignupWidget> {
  late SignupModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SignupModel());

    _model.emailTextController ??= TextEditingController();
    _model.emailFocusNode ??= FocusNode();

    _model.phonenumberTextController ??= TextEditingController();
    _model.phonenumberFocusNode ??= FocusNode();

    _model.passwordTextController ??= TextEditingController();
    _model.passwordFocusNode ??= FocusNode();

    _model.confirmPasswordTextController ??= TextEditingController();
    _model.confirmPasswordFocusNode ??= FocusNode();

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
          isEqualTo: 'singup',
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
        List<TranslationRecord> signupTranslationRecordList = snapshot.data!;

        return Title(
            title: 'Signup',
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
                      expandedHeight: 200.0,
                      pinned: false,
                      floating: false,
                      backgroundColor: FlutterFlowTheme.of(context).tertiary,
                      automaticallyImplyLeading: false,
                      actions: [],
                      flexibleSpace: FlexibleSpaceBar(
                        title: Align(
                          alignment: AlignmentDirectional(-1.0, 1.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                24.0, 24.0, 24.0, 24.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 16.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(0.0),
                                    child: Image.asset(
                                      'assets/images/logo.png',
                                      height: 50.0,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 8.0),
                                  child: Text(
                                    valueOrDefault<String>(
                                      FFLocalizations.of(context)
                                          .getVariableText(
                                        enText: () {
                                          if (signupTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageTitle
                                                  .en !=
                                              '') {
                                            return signupTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageTitle
                                                .en;
                                          } else if (signupTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageTitle
                                                  .en !=
                                              '') {
                                            return signupTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageTitle
                                                .en;
                                          } else {
                                            return signupTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageTitle;
                                          }
                                        }(),
                                        arText: () {
                                          if (signupTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageTitle
                                                  .ar !=
                                              '') {
                                            return signupTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageTitle
                                                .ar;
                                          } else if (signupTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageTitle
                                                  .ar !=
                                              '') {
                                            return signupTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageTitle
                                                .ar;
                                          } else {
                                            return signupTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageTitle;
                                          }
                                        }(),
                                      ),
                                      'Create an account',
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
                                          fontSize: 30.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .headlineMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                RichText(
                                  textScaler: MediaQuery.of(context).textScaler,
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: valueOrDefault<String>(
                                          FFLocalizations.of(context)
                                              .getVariableText(
                                            enText: () {
                                              if (signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageSubtitle
                                                      .en !=
                                                  '') {
                                                return signupTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageSubtitle
                                                    .en;
                                              } else if (signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageSubtitle
                                                      .en !=
                                                  '') {
                                                return signupTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageSubtitle
                                                    .en;
                                              } else {
                                                return signupTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContent
                                                    .pageSubtitle;
                                              }
                                            }(),
                                            arText: () {
                                              if (signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageSubtitle
                                                      .ar !=
                                                  '') {
                                                return signupTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageSubtitle
                                                    .ar;
                                              } else if (signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageSubtitle
                                                      .ar !=
                                                  '') {
                                                return signupTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageSubtitle
                                                    .ar;
                                              } else {
                                                return signupTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContent
                                                    .pageSubtitle;
                                              }
                                            }(),
                                          ),
                                          'Already have an account? ',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.normal,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .fontStyle,
                                            ),
                                      ),
                                      TextSpan(
                                        text: valueOrDefault<String>(
                                          FFLocalizations.of(context)
                                              .getVariableText(
                                            enText: () {
                                              if (signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageDescription
                                                      .en !=
                                                  '') {
                                                return signupTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageDescription
                                                    .en;
                                              } else if (signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageDescription
                                                      .en !=
                                                  '') {
                                                return signupTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageDescription
                                                    .en;
                                              } else {
                                                return signupTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContent
                                                    .pageDescription;
                                              }
                                            }(),
                                            arText: () {
                                              if (signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageDescription
                                                      .ar !=
                                                  '') {
                                                return signupTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageDescription
                                                    .ar;
                                              } else if (signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageDescription
                                                      .ar !=
                                                  '') {
                                                return signupTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageDescription
                                                    .ar;
                                              } else {
                                                return signupTranslationRecordList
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
                                            .bodySmall
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF4D81E7),
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .fontStyle,
                                              decoration:
                                                  TextDecoration.underline,
                                            ),
                                        mouseCursor: SystemMouseCursors.click,
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () async {
                                            context.goNamed(
                                              SigninWidget.routeName,
                                              extra: <String, dynamic>{
                                                '__transition_info__':
                                                    TransitionInfo(
                                                  hasTransition: true,
                                                  transitionType:
                                                      PageTransitionType.fade,
                                                  duration:
                                                      Duration(milliseconds: 0),
                                                ),
                                              },
                                            );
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
                                          fontSize: 14.0,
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
                                  textAlign: TextAlign.center,
                                ),
                              ],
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
                        child: Form(
                          key: _model.formKey,
                          autovalidateMode: AutovalidateMode.disabled,
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding:
                                      EdgeInsets.all(valueOrDefault<double>(
                                    MediaQuery.sizeOf(context).width <
                                            kBreakpointMedium
                                        ? 16.0
                                        : 24.0,
                                    0.0,
                                  )),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      StreamBuilder<List<SettingRecord>>(
                                        stream: querySettingRecord(
                                          queryBuilder: (settingRecord) =>
                                              settingRecord.where(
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
                                          List<SettingRecord>
                                              columnSettingRecordList =
                                              snapshot.data!;
                                          final columnSettingRecord =
                                              columnSettingRecordList.isNotEmpty
                                                  ? columnSettingRecordList
                                                      .first
                                                  : null;

                                          return Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  if (columnSettingRecord
                                                          ?.socialGoogle ==
                                                      true)
                                                    Expanded(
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
                                                          var _shouldSetState =
                                                              false;
                                                          _model.idMapResultGoogle1 =
                                                              await queryIDMapRecordOnce(
                                                            queryBuilder:
                                                                (iDMapRecord) =>
                                                                    iDMapRecord
                                                                        .where(
                                                              'Type',
                                                              isEqualTo: 'Main',
                                                            ),
                                                            singleRecord: true,
                                                          ).then((s) => s
                                                                  .firstOrNull);
                                                          _shouldSetState =
                                                              true;
                                                          GoRouter.of(context)
                                                              .prepareAuthEvent();
                                                          final user =
                                                              await authManager
                                                                  .signInWithGoogle(
                                                                      context);
                                                          if (user == null) {
                                                            return;
                                                          }
                                                          _model.googleStatus =
                                                              'start';
                                                          safeSetState(() {});
                                                          FFAppState()
                                                                  .currentUserRef =
                                                              currentUserReference;
                                                          FFAppState()
                                                                  .loginUserStatus =
                                                              'Phone';
                                                          if (valueOrDefault(
                                                                  currentUserDocument
                                                                      ?.status,
                                                                  '') ==
                                                              'Publish') {
                                                            await currentUserReference!
                                                                .update(
                                                                    createUsersRecordData(
                                                              status: 'Publish',
                                                            ));

                                                            context.goNamedAuth(
                                                                HomeWidget
                                                                    .routeName,
                                                                context
                                                                    .mounted);

                                                            if (_shouldSetState)
                                                              safeSetState(
                                                                  () {});
                                                            return;
                                                          } else {
                                                            if (valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.status,
                                                                    '') !=
                                                                'Block') {
                                                              await currentUserReference!
                                                                  .update({
                                                                ...createUsersRecordData(
                                                                  displayName: FFAppState()
                                                                      .UserCreation
                                                                      .personal
                                                                      .fullName,
                                                                  personal:
                                                                      updatePersonalStruct(
                                                                    FFAppState()
                                                                        .UserCreation
                                                                        .personal,
                                                                    clearUnsetFields:
                                                                        false,
                                                                  ),
                                                                  status:
                                                                      'Publish',
                                                                  userRole:
                                                                      'User',
                                                                  userCurrentInfo:
                                                                      createUserLocationsStruct(
                                                                    countryName: FFAppState()
                                                                        .UserCreation
                                                                        .userLocation
                                                                        .countryName,
                                                                    stateName: FFAppState()
                                                                        .UserCreation
                                                                        .userLocation
                                                                        .stateName,
                                                                    cityName: FFAppState()
                                                                        .UserCreation
                                                                        .userLocation
                                                                        .cityName,
                                                                    clearUnsetFields:
                                                                        false,
                                                                  ),
                                                                  profileCompletedStatus:
                                                                      false,
                                                                  userID:
                                                                      'TT${_model.idMapResultGoogle1?.userID.toString()}',
                                                                ),
                                                                ...mapToFirestore(
                                                                  {
                                                                    'Langauge':
                                                                        getLanguageListFirestoreData(
                                                                      FFAppState()
                                                                          .UserCreation
                                                                          .langauges,
                                                                    ),
                                                                    'Skills':
                                                                        getSkillsListFirestoreData(
                                                                      FFAppState()
                                                                          .UserCreation
                                                                          .skills,
                                                                    ),
                                                                    'Education':
                                                                        getEducationListFirestoreData(
                                                                      FFAppState()
                                                                          .UserCreation
                                                                          .education,
                                                                    ),
                                                                    'Experince':
                                                                        getExperinceListFirestoreData(
                                                                      FFAppState()
                                                                          .UserCreation
                                                                          .experinces,
                                                                    ),
                                                                    'user_prefer_location_list':
                                                                        getUserLocationsListFirestoreData(
                                                                      FFAppState()
                                                                          .UserCreation
                                                                          .userPreferenceList,
                                                                    ),
                                                                  },
                                                                ),
                                                              });

                                                              await _model
                                                                  .idMapResultGoogle1!
                                                                  .reference
                                                                  .update({
                                                                ...mapToFirestore(
                                                                  {
                                                                    'UserID': FieldValue
                                                                        .increment(
                                                                            1),
                                                                  },
                                                                ),
                                                              });

                                                              context.goNamedAuth(
                                                                  OnboardMain1UploadWidget
                                                                      .routeName,
                                                                  context
                                                                      .mounted);

                                                              if (_shouldSetState)
                                                                safeSetState(
                                                                    () {});
                                                              return;
                                                            } else {
                                                              FFAppState()
                                                                      .currentUserRef =
                                                                  null;
                                                              GoRouter.of(
                                                                      context)
                                                                  .prepareAuthEvent();
                                                              await authManager
                                                                  .signOut();
                                                              GoRouter.of(
                                                                      context)
                                                                  .clearRedirectLocation();

                                                              await showDialog(
                                                                context:
                                                                    context,
                                                                builder:
                                                                    (alertDialogContext) {
                                                                  return WebViewAware(
                                                                    child:
                                                                        AlertDialog(
                                                                      title: Text(
                                                                          FFLocalizations.of(context)
                                                                              .getVariableText(
                                                                        enText:
                                                                            'Account Not found',
                                                                        arText:
                                                                            'الحساب غير موجود',
                                                                      )),
                                                                      content: Text(
                                                                          FFLocalizations.of(context)
                                                                              .getVariableText(
                                                                        enText:
                                                                            'Account not found, Please register or contact our support.',
                                                                        arText:
                                                                            'لم يتم العثور على الحساب، يرجى التسجيل أو الاتصال بالدعم لدينا.',
                                                                      )),
                                                                      actions: [
                                                                        TextButton(
                                                                          onPressed: () =>
                                                                              Navigator.pop(alertDialogContext),
                                                                          child:
                                                                              Text(FFLocalizations.of(context).getVariableText(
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

                                                              context.goNamedAuth(
                                                                  SigninWidget
                                                                      .routeName,
                                                                  context
                                                                      .mounted);

                                                              if (_shouldSetState)
                                                                safeSetState(
                                                                    () {});
                                                              return;
                                                            }
                                                          }

                                                          if (_shouldSetState)
                                                            safeSetState(() {});
                                                        },
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12.0),
                                                            border: Border.all(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .alternate,
                                                              width: 1.0,
                                                            ),
                                                          ),
                                                          child: Stack(
                                                            children: [
                                                              if (_model
                                                                      .googleStatus ==
                                                                  'idle')
                                                                Padding(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .all(
                                                                              12.0),
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      ClipRRect(
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                        child: SvgPicture
                                                                            .asset(
                                                                          'assets/images/google.svg',
                                                                          width:
                                                                              24.0,
                                                                          height:
                                                                              24.0,
                                                                          fit: BoxFit
                                                                              .contain,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          '4zif3zmm' /* Google */,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            12.0)),
                                                                  ),
                                                                ),
                                                              if (_model
                                                                      .googleStatus !=
                                                                  'idle')
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          0.0,
                                                                          0.0),
                                                                  child: Lottie
                                                                      .asset(
                                                                    'assets/jsons/google-login.json',
                                                                    width: 55.0,
                                                                    height:
                                                                        50.0,
                                                                    fit: BoxFit
                                                                        .contain,
                                                                    animate:
                                                                        true,
                                                                  ),
                                                                ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  if (isiOS &&
                                                      (columnSettingRecord
                                                              ?.socialApple ==
                                                          true))
                                                    Expanded(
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
                                                          var _shouldSetState =
                                                              false;
                                                          _model.idMapResultApple1 =
                                                              await queryIDMapRecordOnce(
                                                            queryBuilder:
                                                                (iDMapRecord) =>
                                                                    iDMapRecord
                                                                        .where(
                                                              'Type',
                                                              isEqualTo: 'Main',
                                                            ),
                                                            singleRecord: true,
                                                          ).then((s) => s
                                                                  .firstOrNull);
                                                          _shouldSetState =
                                                              true;
                                                          GoRouter.of(context)
                                                              .prepareAuthEvent();
                                                          final user =
                                                              await authManager
                                                                  .signInWithApple(
                                                                      context);
                                                          if (user == null) {
                                                            return;
                                                          }
                                                          _model.appleStatus =
                                                              'start';
                                                          safeSetState(() {});
                                                          FFAppState()
                                                                  .currentUserRef =
                                                              currentUserReference;
                                                          FFAppState()
                                                                  .loginUserStatus =
                                                              'Phone';
                                                          if (valueOrDefault(
                                                                  currentUserDocument
                                                                      ?.status,
                                                                  '') ==
                                                              'Publish') {
                                                            await currentUserReference!
                                                                .update(
                                                                    createUsersRecordData(
                                                              status: 'Publish',
                                                            ));

                                                            context.goNamedAuth(
                                                                HomeWidget
                                                                    .routeName,
                                                                context
                                                                    .mounted);

                                                            if (_shouldSetState)
                                                              safeSetState(
                                                                  () {});
                                                            return;
                                                          } else {
                                                            if (valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.status,
                                                                    '') !=
                                                                'Block') {
                                                              await currentUserReference!
                                                                  .update({
                                                                ...createUsersRecordData(
                                                                  displayName: FFAppState()
                                                                      .UserCreation
                                                                      .personal
                                                                      .fullName,
                                                                  personal:
                                                                      updatePersonalStruct(
                                                                    FFAppState()
                                                                        .UserCreation
                                                                        .personal,
                                                                    clearUnsetFields:
                                                                        false,
                                                                  ),
                                                                  status:
                                                                      'Publish',
                                                                  userRole:
                                                                      'User',
                                                                  userCurrentInfo:
                                                                      createUserLocationsStruct(
                                                                    countryName: FFAppState()
                                                                        .UserCreation
                                                                        .userLocation
                                                                        .countryName,
                                                                    stateName: FFAppState()
                                                                        .UserCreation
                                                                        .userLocation
                                                                        .stateName,
                                                                    cityName: FFAppState()
                                                                        .UserCreation
                                                                        .userLocation
                                                                        .cityName,
                                                                    clearUnsetFields:
                                                                        false,
                                                                  ),
                                                                  profileCompletedStatus:
                                                                      false,
                                                                  userID:
                                                                      'TT${_model.idMapResultApple1?.userID.toString()}',
                                                                ),
                                                                ...mapToFirestore(
                                                                  {
                                                                    'Langauge':
                                                                        getLanguageListFirestoreData(
                                                                      FFAppState()
                                                                          .UserCreation
                                                                          .langauges,
                                                                    ),
                                                                    'Skills':
                                                                        getSkillsListFirestoreData(
                                                                      FFAppState()
                                                                          .UserCreation
                                                                          .skills,
                                                                    ),
                                                                    'Education':
                                                                        getEducationListFirestoreData(
                                                                      FFAppState()
                                                                          .UserCreation
                                                                          .education,
                                                                    ),
                                                                    'Experince':
                                                                        getExperinceListFirestoreData(
                                                                      FFAppState()
                                                                          .UserCreation
                                                                          .experinces,
                                                                    ),
                                                                    'user_prefer_location_list':
                                                                        getUserLocationsListFirestoreData(
                                                                      FFAppState()
                                                                          .UserCreation
                                                                          .userPreferenceList,
                                                                    ),
                                                                  },
                                                                ),
                                                              });

                                                              await _model
                                                                  .idMapResultApple1!
                                                                  .reference
                                                                  .update({
                                                                ...mapToFirestore(
                                                                  {
                                                                    'UserID': FieldValue
                                                                        .increment(
                                                                            1),
                                                                  },
                                                                ),
                                                              });

                                                              context.goNamedAuth(
                                                                  OnboardMain1UploadWidget
                                                                      .routeName,
                                                                  context
                                                                      .mounted);

                                                              if (_shouldSetState)
                                                                safeSetState(
                                                                    () {});
                                                              return;
                                                            } else {
                                                              FFAppState()
                                                                      .currentUserRef =
                                                                  null;
                                                              GoRouter.of(
                                                                      context)
                                                                  .prepareAuthEvent();
                                                              await authManager
                                                                  .signOut();
                                                              GoRouter.of(
                                                                      context)
                                                                  .clearRedirectLocation();

                                                              await showDialog(
                                                                context:
                                                                    context,
                                                                builder:
                                                                    (alertDialogContext) {
                                                                  return WebViewAware(
                                                                    child:
                                                                        AlertDialog(
                                                                      title: Text(
                                                                          FFLocalizations.of(context)
                                                                              .getVariableText(
                                                                        enText:
                                                                            'Account Not found',
                                                                        arText:
                                                                            'الحساب غير موجود',
                                                                      )),
                                                                      content: Text(
                                                                          FFLocalizations.of(context)
                                                                              .getVariableText(
                                                                        enText:
                                                                            'Account not found, Please register or contact our support.',
                                                                        arText:
                                                                            'لم يتم العثور على الحساب، يرجى التسجيل أو الاتصال بالدعم لدينا.',
                                                                      )),
                                                                      actions: [
                                                                        TextButton(
                                                                          onPressed: () =>
                                                                              Navigator.pop(alertDialogContext),
                                                                          child:
                                                                              Text(FFLocalizations.of(context).getVariableText(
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

                                                              context.goNamedAuth(
                                                                  SigninWidget
                                                                      .routeName,
                                                                  context
                                                                      .mounted);

                                                              if (_shouldSetState)
                                                                safeSetState(
                                                                    () {});
                                                              return;
                                                            }
                                                          }

                                                          if (_shouldSetState)
                                                            safeSetState(() {});
                                                        },
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12.0),
                                                            border: Border.all(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .alternate,
                                                              width: 1.0,
                                                            ),
                                                          ),
                                                          child: Stack(
                                                            children: [
                                                              if (_model
                                                                      .appleStatus ==
                                                                  'idle')
                                                                Padding(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .all(
                                                                              12.0),
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      ClipRRect(
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                        child: SvgPicture
                                                                            .asset(
                                                                          'assets/images/Vector_(5).svg',
                                                                          width:
                                                                              24.0,
                                                                          height:
                                                                              24.0,
                                                                          fit: BoxFit
                                                                              .contain,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          'r7b26s3g' /* Apple */,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            12.0)),
                                                                  ),
                                                                ),
                                                              if (_model
                                                                      .appleStatus !=
                                                                  'idle')
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          0.0,
                                                                          0.0),
                                                                  child: Lottie
                                                                      .asset(
                                                                    'assets/jsons/apple_login.json',
                                                                    width: 55.0,
                                                                    height:
                                                                        50.0,
                                                                    fit: BoxFit
                                                                        .contain,
                                                                    animate:
                                                                        true,
                                                                  ),
                                                                ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                ].divide(SizedBox(width: 16.0)),
                                              ),
                                              if ((columnSettingRecord
                                                          ?.socialGoogle ==
                                                      true) ||
                                                  (isiOS &&
                                                      (columnSettingRecord
                                                              ?.socialApple ==
                                                          true)))
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 12.0, 0.0, 12.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Expanded(
                                                        child: Container(
                                                          width: 90.0,
                                                          height: 1.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .alternate,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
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
                                                                  valueOrDefault<
                                                                      String>(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                                  enText: () {
                                                                    if (signupTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Header')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .sectionTypeTitle
                                                                            .en !=
                                                                        '') {
                                                                      return signupTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionTypeTitle
                                                                          .en;
                                                                    } else if (signupTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Header')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .sectionTypeTitle
                                                                            .en !=
                                                                        '') {
                                                                      return signupTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionTypeTitle
                                                                          .en;
                                                                    } else {
                                                                      return signupTranslationRecordList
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
                                                                    if (signupTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Header')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .sectionTypeTitle
                                                                            .ar !=
                                                                        '') {
                                                                      return signupTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionTypeTitle
                                                                          .ar;
                                                                    } else if (signupTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Header')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .sectionTypeTitle
                                                                            .ar !=
                                                                        '') {
                                                                      return signupTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionTypeTitle
                                                                          .ar;
                                                                    } else {
                                                                      return signupTranslationRecordList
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
                                                                'Or Signup with Email',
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
                                                              ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Container(
                                                          width: 86.0,
                                                          height: 1.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .alternate,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                          ),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(width: 16.0)),
                                                  ),
                                                ),
                                            ],
                                          );
                                        },
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(-1.0, -1.0),
                                        child: Text(
                                          valueOrDefault<String>(
                                            FFLocalizations.of(context)
                                                .getVariableText(
                                              enText: () {
                                                if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageTitle
                                                        .en !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageTitle
                                                      .en;
                                                } else if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageTitle
                                                        .en !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageTitle
                                                      .en;
                                                } else {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageTitle;
                                                }
                                              }(),
                                              arText: () {
                                                if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageTitle
                                                        .ar !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageTitle
                                                      .ar;
                                                } else if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageTitle
                                                        .ar !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageTitle
                                                      .ar;
                                                } else {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageTitle;
                                                }
                                              }(),
                                            ),
                                            'Email',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodySmall
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 8.0),
                                        child: TextFormField(
                                          controller:
                                              _model.emailTextController,
                                          focusNode: _model.emailFocusNode,
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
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
                                                      letterSpacing: 0.0,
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
                                            hintText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'rrnn9ds1' /* Email */,
                                            ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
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
                                                      letterSpacing: 0.0,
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
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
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
                                          maxLength: 35,
                                          maxLengthEnforcement:
                                              MaxLengthEnforcement.enforced,
                                          buildCounter: (context,
                                                  {required currentLength,
                                                  required isFocused,
                                                  maxLength}) =>
                                              null,
                                          keyboardType:
                                              TextInputType.emailAddress,
                                          validator: _model
                                              .emailTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(-1.0, -1.0),
                                        child: Text(
                                          valueOrDefault<String>(
                                            FFLocalizations.of(context)
                                                .getVariableText(
                                              enText: () {
                                                if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageSubtitle
                                                        .en !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageSubtitle
                                                      .en;
                                                } else if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageSubtitle
                                                        .en !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageSubtitle
                                                      .en;
                                                } else {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageSubtitle;
                                                }
                                              }(),
                                              arText: () {
                                                if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageSubtitle
                                                        .ar !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageSubtitle
                                                      .ar;
                                                } else if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageSubtitle
                                                        .ar !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageSubtitle
                                                      .ar;
                                                } else {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageSubtitle;
                                                }
                                              }(),
                                            ),
                                            'Phone',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodySmall
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          height: 52.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            border: Border.all(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .alternate,
                                              width: 1.0,
                                            ),
                                          ),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Stack(
                                            children: [
                                              Align(
                                                alignment: AlignmentDirectional(
                                                    0.0, 0.0),
                                                child: Padding(
                                                  padding: EdgeInsets.all(2.0),
                                                  child: FlutterFlowDropDown<
                                                      String>(
                                                    controller: _model
                                                            .countryListValueController ??=
                                                        FormFieldController<
                                                            String>(
                                                      _model.countryListValue ??=
                                                          valueOrDefault<
                                                              String>(
                                                        FFAppState()
                                                            .UserDataFlow
                                                            .phoneNumberCountry,
                                                        'Kuwait',
                                                      ),
                                                    ),
                                                    options: functions
                                                        .getCountrListGCC(),
                                                    onChanged: (val) async {
                                                      safeSetState(() => _model
                                                              .countryListValue =
                                                          val);
                                                      safeSetState(() {
                                                        _model
                                                            .phonenumberTextController
                                                            ?.clear();
                                                      });
                                                    },
                                                    width: double.infinity,
                                                    height: 50.0,
                                                    maxHeight: 250.0,
                                                    searchHintTextStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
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
                                                    searchTextStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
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
                                                    textStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                              .secondaryText,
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
                                                    hintText:
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                      'dub0opx2' /* Please select... */,
                                                    ),
                                                    searchHintText:
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                      'kyh98xl6' /* Search... */,
                                                    ),
                                                    fillColor: FlutterFlowTheme
                                                            .of(context)
                                                        .secondaryBackground,
                                                    elevation: 2.0,
                                                    borderColor:
                                                        Colors.transparent,
                                                    borderWidth: 0.0,
                                                    borderRadius: 0.0,
                                                    margin:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(65.0, 4.0,
                                                                12.0, 4.0),
                                                    hidesUnderline: true,
                                                    isOverButton: true,
                                                    isSearchable: true,
                                                    isMultiSelect: false,
                                                  ),
                                                ),
                                              ),
                                              Align(
                                                alignment: AlignmentDirectional(
                                                    -1.0, 0.0),
                                                child: Padding(
                                                  padding: EdgeInsets.all(8.0),
                                                  child: Image.network(
                                                    functions.getCountryFlag(
                                                        valueOrDefault<String>(
                                                      _model.countryListValue,
                                                      'Kuwait',
                                                    ))!,
                                                    width: 35.0,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 4.0),
                                        child: Stack(
                                          children: [
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 475.86),
                                              child: Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        1.0,
                                                child: TextFormField(
                                                  controller: _model
                                                      .phonenumberTextController,
                                                  focusNode: _model
                                                      .phonenumberFocusNode,
                                                  autofocus: false,
                                                  obscureText: false,
                                                  decoration: InputDecoration(
                                                    isDense: false,
                                                    labelStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          fontSize: 14.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                    hintText:
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                      'tegzpxto' /* Mobile Number */,
                                                    ),
                                                    hintStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          fontSize: 14.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .alternate,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    errorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    focusedErrorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    filled: true,
                                                    fillColor: FlutterFlowTheme
                                                            .of(context)
                                                        .secondaryBackground,
                                                    contentPadding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(68.0, 0.0,
                                                                0.0, 8.0),
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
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
                                                  maxLength: functions
                                                      .getPhoneLength(_model
                                                          .countryListValue),
                                                  maxLengthEnforcement:
                                                      MaxLengthEnforcement
                                                          .enforced,
                                                  buildCounter: (context,
                                                          {required currentLength,
                                                          required isFocused,
                                                          maxLength}) =>
                                                      null,
                                                  keyboardType:
                                                      TextInputType.phone,
                                                  cursorColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primaryText,
                                                  validator: _model
                                                      .phonenumberTextControllerValidator
                                                      .asValidator(context),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, -1.0),
                                              child: Padding(
                                                padding: EdgeInsets.all(16.0),
                                                child: Text(
                                                  functions.getDialCode(
                                                      valueOrDefault<String>(
                                                    _model.countryListValue,
                                                    'Kuwait',
                                                  ))!,
                                                  style: FlutterFlowTheme.of(
                                                          context)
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
                                                        fontSize: 14.0,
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
                                          ],
                                        ),
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(-1.0, -1.0),
                                        child: Text(
                                          valueOrDefault<String>(
                                            FFLocalizations.of(context)
                                                .getVariableText(
                                              enText: () {
                                                if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageDescription
                                                        .en !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageDescription
                                                      .en;
                                                } else if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageDescription
                                                        .en !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageDescription
                                                      .en;
                                                } else {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageDescription;
                                                }
                                              }(),
                                              arText: () {
                                                if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageDescription
                                                        .ar !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageDescription
                                                      .ar;
                                                } else if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageDescription
                                                        .ar !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageDescription
                                                      .ar;
                                                } else {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .pageDescription;
                                                }
                                              }(),
                                            ),
                                            'Password',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodySmall
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 8.0),
                                        child: TextFormField(
                                          controller:
                                              _model.passwordTextController,
                                          focusNode: _model.passwordFocusNode,
                                          autofocus: false,
                                          textInputAction: TextInputAction.next,
                                          obscureText:
                                              !_model.passwordVisibility,
                                          decoration: InputDecoration(
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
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
                                                      letterSpacing: 0.0,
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
                                            hintText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              '445vrw4d' /* Password */,
                                            ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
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
                                                      letterSpacing: 0.0,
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
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                            suffixIcon: InkWell(
                                              onTap: () async {
                                                safeSetState(() => _model
                                                        .passwordVisibility =
                                                    !_model.passwordVisibility);
                                              },
                                              focusNode: _model
                                                  .passwordPasswordVisibilityFocusNode
                                                ..skipTraversal = !(false),
                                              child: Icon(
                                                _model.passwordVisibility
                                                    ? Icons.visibility_outlined
                                                    : Icons
                                                        .visibility_off_outlined,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                size: 18.0,
                                              ),
                                            ),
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
                                          keyboardType:
                                              TextInputType.visiblePassword,
                                          validator: _model
                                              .passwordTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(-1.0, -1.0),
                                        child: Text(
                                          valueOrDefault<String>(
                                            FFLocalizations.of(context)
                                                .getVariableText(
                                              enText: () {
                                                if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .sectionTypeTitle
                                                        .en !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .sectionTypeTitle
                                                      .en;
                                                } else if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .sectionTypeTitle
                                                        .en !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .sectionTypeTitle
                                                      .en;
                                                } else {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .sectionTypeTitle;
                                                }
                                              }(),
                                              arText: () {
                                                if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .sectionTypeTitle
                                                        .ar !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .sectionTypeTitle
                                                      .ar;
                                                } else if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .sectionTypeTitle
                                                        .ar !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .sectionTypeTitle
                                                      .ar;
                                                } else {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .sectionTypeTitle;
                                                }
                                              }(),
                                            ),
                                            'Confirm Password',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodySmall
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 8.0),
                                        child: TextFormField(
                                          controller: _model
                                              .confirmPasswordTextController,
                                          focusNode:
                                              _model.confirmPasswordFocusNode,
                                          autofocus: false,
                                          textInputAction: TextInputAction.send,
                                          obscureText:
                                              !_model.confirmPasswordVisibility,
                                          decoration: InputDecoration(
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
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
                                                      letterSpacing: 0.0,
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
                                            hintText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              't9bwmbsb' /* Confirm Password */,
                                            ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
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
                                                      letterSpacing: 0.0,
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
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                            suffixIcon: InkWell(
                                              onTap: () async {
                                                safeSetState(() => _model
                                                        .confirmPasswordVisibility =
                                                    !_model
                                                        .confirmPasswordVisibility);
                                              },
                                              focusNode: _model
                                                  .confirmPasswordPasswordVisibilityFocusNode
                                                ..skipTraversal = !(false),
                                              child: Icon(
                                                _model.confirmPasswordVisibility
                                                    ? Icons.visibility_outlined
                                                    : Icons
                                                        .visibility_off_outlined,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                size: 18.0,
                                              ),
                                            ),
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
                                          keyboardType:
                                              TextInputType.visiblePassword,
                                          validator: _model
                                              .confirmPasswordTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                      Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        height: 50.0,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xFF202178),
                                              Color(0xFF2426A3)
                                            ],
                                            stops: [0.3, 0.7],
                                            begin: AlignmentDirectional(
                                                0.34, -1.0),
                                            end: AlignmentDirectional(
                                                -0.34, 1.0),
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          border: Border.all(
                                            color: Color(0xFF375DFB),
                                          ),
                                        ),
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: FFButtonWidget(
                                          onPressed: () async {
                                            var _shouldSetState = false;
                                            if (_model.formKey.currentState ==
                                                    null ||
                                                !_model.formKey.currentState!
                                                    .validate()) {
                                              return;
                                            }
                                            _model.idMapResult =
                                                await queryIDMapRecordOnce(
                                              queryBuilder: (iDMapRecord) =>
                                                  iDMapRecord.where(
                                                'Type',
                                                isEqualTo: 'Main',
                                              ),
                                              singleRecord: true,
                                            ).then((s) => s.firstOrNull);
                                            _shouldSetState = true;
                                            GoRouter.of(context)
                                                .prepareAuthEvent();
                                            if (_model.passwordTextController
                                                    .text !=
                                                _model
                                                    .confirmPasswordTextController
                                                    .text) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      '7akfld17' /* Passwords doesn't match */,
                                                    ),
                                                  ),
                                                ),
                                              );
                                              return;
                                            }

                                            final user = await authManager
                                                .createAccountWithEmail(
                                              context,
                                              _model.emailTextController.text,
                                              _model
                                                  .passwordTextController.text,
                                            );
                                            if (user == null) {
                                              return;
                                            }

                                            await UsersRecord.collection
                                                .doc(user.uid)
                                                .update(createUsersRecordData(
                                                  email: _model
                                                      .emailTextController.text,
                                                ));

                                            FFAppState().currentUserRef =
                                                currentUserReference;
                                            FFAppState().loginUserStatus =
                                                'Phone';
                                            if (valueOrDefault(
                                                    currentUserDocument?.status,
                                                    '') ==
                                                'Publish') {
                                              await currentUserReference!
                                                  .update(createUsersRecordData(
                                                status: 'Publish',
                                                phoneNumber:
                                                    '${functions.getDialCode(_model.countryListValue)}${_model.phonenumberTextController.text}',
                                                userID:
                                                    'TT${_model.idMapResult?.userID.toString()}',
                                              ));

                                              context.goNamedAuth(
                                                  HomeWidget.routeName,
                                                  context.mounted);

                                              if (_shouldSetState)
                                                safeSetState(() {});
                                              return;
                                            } else {
                                              if (valueOrDefault(
                                                      currentUserDocument
                                                          ?.status,
                                                      '') !=
                                                  'Block') {
                                                await currentUserReference!
                                                    .update({
                                                  ...createUsersRecordData(
                                                    displayName: FFAppState()
                                                        .UserCreation
                                                        .personal
                                                        .fullName,
                                                    personal:
                                                        updatePersonalStruct(
                                                      FFAppState()
                                                          .UserCreation
                                                          .personal,
                                                      clearUnsetFields: false,
                                                    ),
                                                    status: 'Publish',
                                                    userRole: 'User',
                                                    userCurrentInfo:
                                                        createUserLocationsStruct(
                                                      countryName: FFAppState()
                                                          .UserCreation
                                                          .userLocation
                                                          .countryName,
                                                      stateName: FFAppState()
                                                          .UserCreation
                                                          .userLocation
                                                          .stateName,
                                                      cityName: FFAppState()
                                                          .UserCreation
                                                          .userLocation
                                                          .cityName,
                                                      clearUnsetFields: false,
                                                    ),
                                                    profileCompletedStatus:
                                                        false,
                                                    email: _model
                                                        .emailTextController
                                                        .text,
                                                    phoneNumber:
                                                        '${functions.getDialCode(_model.countryListValue)}${_model.phonenumberTextController.text}',
                                                    userID:
                                                        'TT${_model.idMapResult?.userID.toString()}',
                                                  ),
                                                  ...mapToFirestore(
                                                    {
                                                      'Langauge':
                                                          getLanguageListFirestoreData(
                                                        FFAppState()
                                                            .UserCreation
                                                            .langauges,
                                                      ),
                                                      'Skills':
                                                          getSkillsListFirestoreData(
                                                        FFAppState()
                                                            .UserCreation
                                                            .skills,
                                                      ),
                                                      'Education':
                                                          getEducationListFirestoreData(
                                                        FFAppState()
                                                            .UserCreation
                                                            .education,
                                                      ),
                                                      'Experince':
                                                          getExperinceListFirestoreData(
                                                        FFAppState()
                                                            .UserCreation
                                                            .experinces,
                                                      ),
                                                      'user_prefer_location_list':
                                                          getUserLocationsListFirestoreData(
                                                        FFAppState()
                                                            .UserCreation
                                                            .userPreferenceList,
                                                      ),
                                                    },
                                                  ),
                                                });

                                                await _model
                                                    .idMapResult!.reference
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'UserID':
                                                          FieldValue.increment(
                                                              1),
                                                    },
                                                  ),
                                                });
                                                FFAppState()
                                                    .updateUserDataFlowStruct(
                                                  (e) => e
                                                    ..phoneNumberCountry =
                                                        _model.countryListValue
                                                    ..phoneNumberWithoutDailcode =
                                                        _model
                                                            .phonenumberTextController
                                                            .text
                                                    ..phoneNumberDailcode =
                                                        functions.getDialCode(
                                                            _model
                                                                .countryListValue),
                                                );

                                                context.goNamedAuth(
                                                    PhoneWidget.routeName,
                                                    context.mounted);
                                              } else {
                                                FFAppState().currentUserRef =
                                                    null;
                                                GoRouter.of(context)
                                                    .prepareAuthEvent();
                                                await authManager.signOut();
                                                GoRouter.of(context)
                                                    .clearRedirectLocation();

                                                await showDialog(
                                                  context: context,
                                                  builder:
                                                      (alertDialogContext) {
                                                    return WebViewAware(
                                                      child: AlertDialog(
                                                        title: Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getVariableText(
                                                          enText:
                                                              'Account Not found',
                                                          arText:
                                                              'الحساب غير موجود',
                                                        )),
                                                        content: Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getVariableText(
                                                          enText:
                                                              'Account not found, please register or contact our support.',
                                                          arText:
                                                              'لم يتم العثور على الحساب، يرجى التسجيل أو الاتصال بالدعم لدينا.',
                                                        )),
                                                        actions: [
                                                          TextButton(
                                                            onPressed: () =>
                                                                Navigator.pop(
                                                                    alertDialogContext),
                                                            child: Text(
                                                                FFLocalizations.of(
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

                                                context.goNamedAuth(
                                                    SigninWidget.routeName,
                                                    context.mounted);

                                                if (_shouldSetState)
                                                  safeSetState(() {});
                                                return;
                                              }
                                            }

                                            if (_shouldSetState)
                                              safeSetState(() {});
                                          },
                                          text: valueOrDefault<String>(
                                            FFLocalizations.of(context)
                                                .getVariableText(
                                              enText: () {
                                                if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .sectionSubType
                                                        .en !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .sectionSubType
                                                      .en;
                                                } else if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .sectionSubType
                                                        .en !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .sectionSubType
                                                      .en;
                                                } else {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .sectionSubType;
                                                }
                                              }(),
                                              arText: () {
                                                if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .sectionSubType
                                                        .ar !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .sectionSubType
                                                      .ar;
                                                } else if (signupTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Content')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .sectionSubType
                                                        .ar !=
                                                    '') {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .sectionSubType
                                                      .ar;
                                                } else {
                                                  return signupTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContent
                                                      .sectionSubType;
                                                }
                                              }(),
                                            ),
                                            'Signup',
                                          ),
                                          options: FFButtonOptions(
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                1.0,
                                            height: 40.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: Colors.transparent,
                                            textStyle: FlutterFlowTheme.of(
                                                    context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.w500,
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
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                            elevation: 0.0,
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 16.0, 0.0, 0.0),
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
                                                      if (signupTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageTitle
                                                              .en !=
                                                          '') {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageTitle
                                                            .en;
                                                      } else if (signupTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageTitle
                                                              .en !=
                                                          '') {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageTitle
                                                            .en;
                                                      } else {
                                                        return signupTranslationRecordList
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
                                                      if (signupTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageTitle
                                                              .ar !=
                                                          '') {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageTitle
                                                            .ar;
                                                      } else if (signupTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageTitle
                                                              .ar !=
                                                          '') {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageTitle
                                                            .ar;
                                                      } else {
                                                        return signupTranslationRecordList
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
                                                  'By signing up, you agree to the ',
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
                                              TextSpan(
                                                text: valueOrDefault<String>(
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (signupTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageSubtitle
                                                              .en !=
                                                          '') {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageSubtitle
                                                            .en;
                                                      } else if (signupTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageSubtitle
                                                              .en !=
                                                          '') {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageSubtitle
                                                            .en;
                                                      } else {
                                                        return signupTranslationRecordList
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
                                                      if (signupTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageSubtitle
                                                              .ar !=
                                                          '') {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageSubtitle
                                                            .ar;
                                                      } else if (signupTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageSubtitle
                                                              .ar !=
                                                          '') {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageSubtitle
                                                            .ar;
                                                      } else {
                                                        return signupTranslationRecordList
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
                                                  'Terms & Conditions ',
                                                ),
                                                style: FlutterFlowTheme.of(
                                                        context)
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
                                                      color: Color(0xFF111827),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.bold,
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
                                                recognizer:
                                                    TapGestureRecognizer()
                                                      ..onTap = () async {
                                                        if (Navigator.of(
                                                                context)
                                                            .canPop()) {
                                                          context.pop();
                                                        }
                                                        context.pushNamed(
                                                            TermsWidget
                                                                .routeName);
                                                      },
                                              ),
                                              TextSpan(
                                                text: valueOrDefault<String>(
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (signupTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageDescription
                                                              .en !=
                                                          '') {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageDescription
                                                            .en;
                                                      } else if (signupTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageDescription
                                                              .en !=
                                                          '') {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageDescription
                                                            .en;
                                                      } else {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContent
                                                            .pageDescription;
                                                      }
                                                    }(),
                                                    arText: () {
                                                      if (signupTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageDescription
                                                              .ar !=
                                                          '') {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageDescription
                                                            .ar;
                                                      } else if (signupTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageDescription
                                                              .ar !=
                                                          '') {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageDescription
                                                            .ar;
                                                      } else {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContent
                                                            .pageDescription;
                                                      }
                                                    }(),
                                                  ),
                                                  'and ',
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
                                              TextSpan(
                                                text: valueOrDefault<String>(
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (signupTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionTypeTitle
                                                              .en !=
                                                          '') {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .en;
                                                      } else if (signupTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionTypeTitle
                                                              .en !=
                                                          '') {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .en;
                                                      } else {
                                                        return signupTranslationRecordList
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
                                                      if (signupTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionTypeTitle
                                                              .ar !=
                                                          '') {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .ar;
                                                      } else if (signupTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionTypeTitle
                                                              .ar !=
                                                          '') {
                                                        return signupTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .ar;
                                                      } else {
                                                        return signupTranslationRecordList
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
                                                  'Privacy Policy',
                                                ),
                                                style: FlutterFlowTheme.of(
                                                        context)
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
                                                      color: Color(0xFF111827),
                                                      fontSize: 12.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.bold,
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
                                                recognizer:
                                                    TapGestureRecognizer()
                                                      ..onTap = () async {
                                                        if (Navigator.of(
                                                                context)
                                                            .canPop()) {
                                                          context.pop();
                                                        }
                                                        context.pushNamed(
                                                            PrivacyPolicyWidget
                                                                .routeName);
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
                                                  lineHeight: 1.5,
                                                ),
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ].divide(SizedBox(height: 8.0)),
                                  ),
                                ),
                              ],
                            ),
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
