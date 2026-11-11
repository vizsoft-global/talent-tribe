import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/gemini/gemini.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/talent_tribe/components/blank_loading/blank_loading_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'onboard_main2_processes_model.dart';
export 'onboard_main2_processes_model.dart';

class OnboardMain2ProcessesWidget extends StatefulWidget {
  const OnboardMain2ProcessesWidget({super.key});

  static String routeName = 'Onboard-Main2_Processes';
  static String routePath = '/upload-resume-processes';

  @override
  State<OnboardMain2ProcessesWidget> createState() =>
      _OnboardMain2ProcessesWidgetState();
}

class _OnboardMain2ProcessesWidgetState
    extends State<OnboardMain2ProcessesWidget> {
  late OnboardMain2ProcessesModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OnboardMain2ProcessesModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.message = FFLocalizations.of(context).getVariableText(
        enText: 'Reading your file to extract data...',
        arText: 'قراءة ملفك  لاستخراج  البيانات',
      );
      FFAppState().UploadResumePDFJSON = null;
      _model.aiPromptResult1 = await querySettingRecordOnce(
        queryBuilder: (settingRecord) => settingRecord.where(
          'Type',
          isEqualTo: 'Company',
        ),
        singleRecord: true,
      ).then((s) => s.firstOrNull);
      if (_model.aiPromptResult1?.promptType == 'OpenAI') {
        _model.apiResultath = await GetDataFromImageGPTCall.call(
          prompt: _model.aiPromptResult1?.promptOpenAImessage,
          imageUrl: FFAppState().UserCreation.uploadResumePDFInfo,
          apiKey:
              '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',
        );

        if ((_model.apiResultath?.succeeded ?? true)) {
          FFAppState().UploadResumePDFJSON = GetDataFromImageGPTCall.body(
            (_model.apiResultath?.jsonBody ?? ''),
          );
        } else {
          await showDialog(
            context: context,
            builder: (alertDialogContext) {
              return WebViewAware(
                child: AlertDialog(
                  content: Text('OpenAI failed..'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(alertDialogContext),
                      child: Text('Ok'),
                    ),
                  ],
                ),
              );
            },
          );

          context.pushNamed(OnboardMain1UploadWidget.routeName);

          return;
        }
      } else {
        await geminiTextFromImage(
          context,
          _model.aiPromptResult1!.promptGeminimessage,
          imageNetworkUrl: FFAppState().UserCreation.uploadResumePDFInfo,
        ).then((generatedText) {
          safeSetState(() => _model.result = generatedText);
        });

        _model.usercreationJsonResult1 = await actions.result(
          _model.result,
        );
        FFAppState().UploadResumePDFJSON = _model.usercreationJsonResult1!;
      }

      if (FFAppState().UploadResumePDFJSON == null) {
        FFAppState().updateUserCreationStruct(
          (e) => e
            ..uploadResumePDFInfo = null
            ..uploadResumePDFtime = null
            ..uploadResumeOriginalUrl = null
            ..document = []
            ..dateFromCV = null,
        );

        context.goNamed(OnboardMain1UploadWidget.routeName);

        return;
      }
      FFAppState().updateUserCreationStruct(
        (e) => e
          ..dateFromCV = getJsonField(
            FFAppState().UploadResumePDFJSON,
            r'''$.PersonalInformation.Dateofbirth''',
          ).toString(),
      );
      _model.skillList = (getJsonField(
        FFAppState().UploadResumePDFJSON,
        r'''$.Skills.TechnicalSkills''',
        true,
      ) as List?)!
          .map<String>((e) => e.toString())
          .toList()
          .cast<String>()
          .toList()
          .cast<String>();
      _model.message = valueOrDefault<String>(
        FFLocalizations.of(context).getVariableText(
          enText: 'Fetching Personal details...',
          arText: 'جاري جلب التفاصيل الشخصية...',
        ),
        'Fetching Personal details...',
      );
      if (_model.skillList.length > 1) {
        _model.profileresult1 = await GetProfileImageCall.call(
          image: FFAppState().UserCreation.uploadResumePDFInfo,
        );

        if ((_model.profileresult1?.succeeded ?? true)) {
          await currentUserReference!.update(createUsersRecordData(
            photoUrl: GetProfileImageCall.resumePhotoURL(
              (_model.profileresult1?.jsonBody ?? ''),
            ),
          ));
        }
        _model.count = _model.skillList.length;
        while (_model.count! > 0) {
          if (FFAppState()
                  .UserCreation
                  .skills
                  .where((e) =>
                      e.name ==
                      _model.skillList.elementAtOrNull((_model.count!) - 1))
                  .toList()
                  .length <=
              0) {
            FFAppState().updateUserCreationStruct(
              (e) => e
                ..updateSkills(
                  (e) => e.add(SkillsStruct(
                    status: 'Publish',
                    createdAt: getCurrentTimestamp,
                    name: _model.skillList.elementAtOrNull((_model.count!) - 1),
                  )),
                ),
            );
          }
          _model.count = (_model.count!) - 1;
        }
      }
      _model.languageList = getJsonField(
        FFAppState().UploadResumePDFJSON,
        r'''$.Languages''',
        true,
      )!
          .toList()
          .cast<dynamic>();
      _model.message = valueOrDefault<String>(
        FFLocalizations.of(context).getVariableText(
          enText: 'Gathering your Skills...',
          arText: 'جمع مهاراتك...',
        ),
        'Gathering your Skills...',
      );
      if (_model.languageList.length > 1) {
        _model.count = _model.languageList.length;
        while (_model.count! > 0) {
          if (FFAppState()
                  .UserCreation
                  .langauges
                  .where((e) =>
                      e.name ==
                      getJsonField(
                        _model.languageList
                            .elementAtOrNull((_model.count!) - 1),
                        r'''$.Language''',
                      ).toString())
                  .toList()
                  .length <=
              0) {
            FFAppState().updateUserCreationStruct(
              (e) => e
                ..updateLangauges(
                  (e) => e.add(LanguageStruct(
                    status: 'Published',
                    createdAt: getCurrentTimestamp,
                    name: getJsonField(
                      _model.languageList.elementAtOrNull((_model.count!) - 1),
                      r'''$.Language''',
                    ).toString(),
                    read: true,
                    write: true,
                    speak: true,
                  )),
                ),
            );
          }
          _model.count = (_model.count!) - 1;
        }
      }
      if (loggedIn == true) {
        await currentUserReference!.update({
          ...mapToFirestore(
            {
              'Langauge': getLanguageListFirestoreData(
                FFAppState().UserCreation.langauges,
              ),
              'Skills': getSkillsListFirestoreData(
                FFAppState().UserCreation.skills,
              ),
            },
          ),
        });
      }
      _model.countryRslt1 = await CountryListCall.call(
        url: isWeb
            ? 'https://proxy.vizsoft.in/https://api.countrystatecity.in/'
            : 'https://api.countrystatecity.in/',
      );

      _model.message = valueOrDefault<String>(
        FFLocalizations.of(context).getVariableText(
          enText: 'Getting your Education details...',
          arText: 'الحصول على تفاصيل التعليم الخاص بك...',
        ),
        'Getting your Education details...',
      );
      if ((_model.countryRslt1?.succeeded ?? true)) {
        _model.isoInitialRslt1 = await actions.isoRetrun(
          CountryListCall.name(
            (_model.countryRslt1?.jsonBody ?? ''),
          )?.toList(),
          CountryListCall.iso(
            (_model.countryRslt1?.jsonBody ?? ''),
          )?.toList(),
          'Kuwait',
        );
        FFAppState().updateLocationlistStruct(
          (e) => e
            ..countryList = CountryListCall.name(
              (_model.countryRslt1?.jsonBody ?? ''),
            )!
                .toList()
            ..countryISOList = CountryListCall.iso(
              (_model.countryRslt1?.jsonBody ?? ''),
            )!
                .toList(),
        );
        _model.sateResult1 = await StateListCall.call(
          countryISO: _model.isoInitialRslt1,
          url: isWeb
              ? 'https://proxy.vizsoft.in/https://api.countrystatecity.in/'
              : 'https://api.countrystatecity.in/',
        );

        _model.message = valueOrDefault<String>(
          FFLocalizations.of(context).getVariableText(
            enText: 'Almost there—hang on for just a moment!',
            arText: 'لقد اقتربنا تقريبًا - انتظر لحظة!',
          ),
          'Almost there—hang on for just a moment!',
        );
        if ((_model.sateResult1?.succeeded ?? true)) {
          FFAppState().updateLocationlistStruct(
            (e) => e
              ..stateList = StateListCall.name(
                (_model.sateResult1?.jsonBody ?? ''),
              )!
                  .toList()
              ..stateISOList = StateListCall.iso(
                (_model.sateResult1?.jsonBody ?? ''),
              )!
                  .toList(),
          );

          context.goNamed(OnboardMain3PersonalWidget.routeName);

          return;
        } else {
          await showDialog(
            context: context,
            builder: (alertDialogContext) {
              return WebViewAware(
                child: AlertDialog(
                  content: Text(FFLocalizations.of(context).getVariableText(
                    enText: 'State api error..',
                    arText: 'خطأ في واجهة برمجة تطبيقات الحالة..',
                  )),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(alertDialogContext),
                      child: Text(FFLocalizations.of(context).getVariableText(
                        enText: 'Ok',
                        arText: 'نعم',
                      )),
                    ),
                  ],
                ),
              );
            },
          );
          return;
        }
      } else {
        await showDialog(
          context: context,
          builder: (alertDialogContext) {
            return WebViewAware(
              child: AlertDialog(
                content: Text(FFLocalizations.of(context).getVariableText(
                  enText: 'country api error',
                  arText: 'خطأ في واجهة برمجة التطبيقات الخاصة بالبلد',
                )),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(alertDialogContext),
                    child: Text(FFLocalizations.of(context).getVariableText(
                      enText: 'Ok',
                      arText: 'نعم',
                    )),
                  ),
                ],
              ),
            );
          },
        );
        return;
      }
    });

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
          isEqualTo: 'onboardprocesses',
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
        List<TranslationRecord> onboardMain2ProcessesTranslationRecordList =
            snapshot.data!;

        return Title(
            title: 'Onboard-Main2_Processes',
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
                      FlutterFlowTheme.of(context).primaryBackground,
                  body: NestedScrollView(
                    floatHeaderSlivers: false,
                    headerSliverBuilder: (context, _) => [
                      SliverAppBar(
                        expandedHeight: 150.0,
                        collapsedHeight: 120.0,
                        pinned: true,
                        floating: false,
                        backgroundColor: FlutterFlowTheme.of(context).tertiary,
                        automaticallyImplyLeading: false,
                        actions: [],
                        flexibleSpace: FlexibleSpaceBar(
                          title: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                24.0, 0.0, 24.0, 24.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.goNamed(
                                  OnboardMain2ProcessesWidget.routeName,
                                  extra: <String, dynamic>{
                                    '__transition_info__': TransitionInfo(
                                      hasTransition: true,
                                      transitionType: PageTransitionType.fade,
                                      duration: Duration(milliseconds: 0),
                                    ),
                                  },
                                );
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  if (responsiveVisibility(
                                    context: context,
                                    phone: false,
                                    tablet: false,
                                    tabletLandscape: false,
                                    desktop: false,
                                  ))
                                    InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        context.goNamed(
                                          OnboardMain2ProcessesWidget.routeName,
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
                                            if (onboardMain2ProcessesTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageTitle
                                                    .en !=
                                                '') {
                                              return onboardMain2ProcessesTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageTitle
                                                  .en;
                                            } else if (onboardMain2ProcessesTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageTitle
                                                    .en !=
                                                '') {
                                              return onboardMain2ProcessesTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageTitle
                                                  .en;
                                            } else {
                                              return onboardMain2ProcessesTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContent
                                                  .pageTitle;
                                            }
                                          }(),
                                          arText: () {
                                            if (onboardMain2ProcessesTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageTitle
                                                    .ar !=
                                                '') {
                                              return onboardMain2ProcessesTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageTitle
                                                  .ar;
                                            } else if (onboardMain2ProcessesTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageTitle
                                                    .ar !=
                                                '') {
                                              return onboardMain2ProcessesTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageTitle
                                                  .ar;
                                            } else {
                                              return onboardMain2ProcessesTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContent
                                                  .pageTitle;
                                            }
                                          }(),
                                        ),
                                        'We are getting details from your resume...',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            fontSize: 24.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ].divide(SizedBox(width: 16.0)),
                              ),
                            ),
                          ),
                          background: ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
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
                              MediaQuery.sizeOf(context).width <
                                      kBreakpointMedium
                                  ? 16.0
                                  : 24.0,
                              0.0,
                            )),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                if (responsiveVisibility(
                                  context: context,
                                  phone: false,
                                  tablet: false,
                                  tabletLandscape: false,
                                  desktop: false,
                                ))
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 80.0, 0.0, 0.0),
                                      child: Stack(
                                        children: [
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, -1.5),
                                            child: Lottie.asset(
                                              'assets/jsons/Document_Search_Icon_(4).json',
                                              width: 220.0,
                                              height: 50.0,
                                              fit: BoxFit.cover,
                                              animate: true,
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 30.0, 0.0, 0.0),
                                            child: SingleChildScrollView(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  if (responsiveVisibility(
                                                    context: context,
                                                    phone: false,
                                                    tablet: false,
                                                    tabletLandscape: false,
                                                    desktop: false,
                                                  ))
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  16.0),
                                                      child: RichText(
                                                        textScaler:
                                                            MediaQuery.of(
                                                                    context)
                                                                .textScaler,
                                                        text: TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text: FFLocalizations
                                                                      .of(context)
                                                                  .getText(
                                                                'mbxaur2e' /* Step  */,
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyLarge
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .normal,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyLarge
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                    fontSize:
                                                                        12.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyLarge
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                            TextSpan(
                                                              text: FFLocalizations
                                                                      .of(context)
                                                                  .getText(
                                                                'bpqpckdm' /* 1 */,
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodySmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontStyle,
                                                                    ),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                            TextSpan(
                                                              text: FFLocalizations
                                                                      .of(context)
                                                                  .getText(
                                                                'hbawc1vp' /* / */,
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
                                                            TextSpan(
                                                              text: FFLocalizations
                                                                      .of(context)
                                                                  .getText(
                                                                'fjiibw4i' /* 5 */,
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodySmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontStyle,
                                                                    ),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                            )
                                                          ],
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                0.0, 8.0),
                                                    child: Text(
                                                      '📂 ${valueOrDefault<String>(
                                                        _model.message,
                                                        'Scanning for your unique story...',
                                                      )}',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodySmall
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                            ),
                                                            fontSize: 16.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(16.0, 0.0,
                                                                16.0, 0.0),
                                                    child: Text(
                                                      valueOrDefault<String>(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getVariableText(
                                                          enText: () {
                                                            if (onboardMain2ProcessesTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Header')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageDescription
                                                                    .en !=
                                                                '') {
                                                              return onboardMain2ProcessesTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageDescription
                                                                  .en;
                                                            } else if (onboardMain2ProcessesTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Header')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageDescription
                                                                    .en !=
                                                                '') {
                                                              return onboardMain2ProcessesTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageDescription
                                                                  .en;
                                                            } else {
                                                              return onboardMain2ProcessesTranslationRecordList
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
                                                            if (onboardMain2ProcessesTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Header')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageDescription
                                                                    .ar !=
                                                                '') {
                                                              return onboardMain2ProcessesTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageDescription
                                                                  .ar;
                                                            } else if (onboardMain2ProcessesTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Header')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageDescription
                                                                    .ar !=
                                                                '') {
                                                              return onboardMain2ProcessesTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageDescription
                                                                  .ar;
                                                            } else {
                                                              return onboardMain2ProcessesTranslationRecordList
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
                                                        'We\'re getting to know you! Gathering your name, contact details, and key information to craft a standout resume just for you.',
                                                      ),
                                                      textAlign:
                                                          TextAlign.center,
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                fontSize: 12.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  ),
                                                ].addToStart(
                                                    SizedBox(height: 54.0)),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Align(
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: Lottie.asset(
                                          'assets/jsons/Document_Search_Icon_(4).json',
                                          width: 150.0,
                                          height: 150.0,
                                          fit: BoxFit.contain,
                                          animate: true,
                                        ),
                                      ),
                                      SingleChildScrollView(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Text(
                                              '📂 ${valueOrDefault<String>(
                                                _model.message,
                                                'Scanning for your unique story...',
                                              )}',
                                              textAlign: TextAlign.center,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: 16.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              child: Text(
                                                valueOrDefault<String>(
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (onboardMain2ProcessesTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageDescription
                                                              .en !=
                                                          '') {
                                                        return onboardMain2ProcessesTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageDescription
                                                            .en;
                                                      } else if (onboardMain2ProcessesTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageDescription
                                                              .en !=
                                                          '') {
                                                        return onboardMain2ProcessesTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageDescription
                                                            .en;
                                                      } else {
                                                        return onboardMain2ProcessesTranslationRecordList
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
                                                      if (onboardMain2ProcessesTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageDescription
                                                              .ar !=
                                                          '') {
                                                        return onboardMain2ProcessesTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageDescription
                                                            .ar;
                                                      } else if (onboardMain2ProcessesTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageDescription
                                                              .ar !=
                                                          '') {
                                                        return onboardMain2ProcessesTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageDescription
                                                            .ar;
                                                      } else {
                                                        return onboardMain2ProcessesTranslationRecordList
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
                                                  'We\'re getting to know you! Gathering your name, contact details, and key information to craft a standout resume just for you.',
                                                ),
                                                textAlign: TextAlign.center,
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodySmall
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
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
                                                              .bodySmall
                                                              .fontStyle,
                                                    ),
                                              ),
                                            ),
                                          ].divide(SizedBox(height: 8.0)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .primaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(16.0),
                                          border: Border.all(
                                            color: FlutterFlowTheme.of(context)
                                                .alternate,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(16.0),
                                          child: SingleChildScrollView(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 0.0, 0.0, 16.0),
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        enText: () {
                                                          if (onboardMain2ProcessesTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageTitle
                                                                  .en !=
                                                              '') {
                                                            return onboardMain2ProcessesTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageTitle
                                                                .en;
                                                          } else if (onboardMain2ProcessesTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageTitle
                                                                  .en !=
                                                              '') {
                                                            return onboardMain2ProcessesTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageTitle
                                                                .en;
                                                          } else {
                                                            return onboardMain2ProcessesTranslationRecordList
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
                                                          if (onboardMain2ProcessesTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageTitle
                                                                  .ar !=
                                                              '') {
                                                            return onboardMain2ProcessesTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageTitle
                                                                .ar;
                                                          } else if (onboardMain2ProcessesTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageTitle
                                                                  .ar !=
                                                              '') {
                                                            return onboardMain2ProcessesTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageTitle
                                                                .ar;
                                                          } else {
                                                            return onboardMain2ProcessesTranslationRecordList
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
                                                      'Pro Tips',
                                                    ),
                                                    textAlign: TextAlign.center,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodySmall
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          fontSize: 10.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 0.0, 0.0, 16.0),
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                    child: Image.asset(
                                                      'assets/images/resume-11.png',
                                                      width: 80.0,
                                                      height: 80.0,
                                                      fit: BoxFit.contain,
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 0.0, 0.0, 8.0),
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        enText: () {
                                                          if (onboardMain2ProcessesTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageSubtitle
                                                                  .en !=
                                                              '') {
                                                            return onboardMain2ProcessesTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageSubtitle
                                                                .en;
                                                          } else if (onboardMain2ProcessesTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageSubtitle
                                                                  .en !=
                                                              '') {
                                                            return onboardMain2ProcessesTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageSubtitle
                                                                .en;
                                                          } else {
                                                            return onboardMain2ProcessesTranslationRecordList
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
                                                          if (onboardMain2ProcessesTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageSubtitle
                                                                  .ar !=
                                                              '') {
                                                            return onboardMain2ProcessesTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageSubtitle
                                                                .ar;
                                                          } else if (onboardMain2ProcessesTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageSubtitle
                                                                  .ar !=
                                                              '') {
                                                            return onboardMain2ProcessesTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageSubtitle
                                                                .ar;
                                                          } else {
                                                            return onboardMain2ProcessesTranslationRecordList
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
                                                      'Keep Your Resume Updated',
                                                    ),
                                                    textAlign: TextAlign.center,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodySmall
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                          ),
                                                          fontSize: 14.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  child: Text(
                                                    valueOrDefault<String>(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        enText: () {
                                                          if (onboardMain2ProcessesTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageDescription
                                                                  .en !=
                                                              '') {
                                                            return onboardMain2ProcessesTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageDescription
                                                                .en;
                                                          } else if (onboardMain2ProcessesTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageDescription
                                                                  .en !=
                                                              '') {
                                                            return onboardMain2ProcessesTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageDescription
                                                                .en;
                                                          } else {
                                                            return onboardMain2ProcessesTranslationRecordList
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
                                                          if (onboardMain2ProcessesTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageDescription
                                                                  .ar !=
                                                              '') {
                                                            return onboardMain2ProcessesTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageDescription
                                                                .ar;
                                                          } else if (onboardMain2ProcessesTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Content')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageDescription
                                                                  .ar !=
                                                              '') {
                                                            return onboardMain2ProcessesTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Content')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageDescription
                                                                .ar;
                                                          } else {
                                                            return onboardMain2ProcessesTranslationRecordList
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
                                                      'Ensure your latest skills, experience, and achievements are included so we can find the best match for you.',
                                                    ),
                                                    textAlign: TextAlign.center,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodySmall
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ].divide(SizedBox(height: 8.0)),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ));
      },
    );
  }
}
