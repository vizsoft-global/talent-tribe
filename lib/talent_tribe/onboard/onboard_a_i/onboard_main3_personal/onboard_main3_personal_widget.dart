import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import '/talent_tribe/components/blank_loading/blank_loading_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'onboard_main3_personal_model.dart';
export 'onboard_main3_personal_model.dart';

class OnboardMain3PersonalWidget extends StatefulWidget {
  const OnboardMain3PersonalWidget({super.key});

  static String routeName = 'Onboard-Main3_Personal';
  static String routePath = '/onboard-user-info';

  @override
  State<OnboardMain3PersonalWidget> createState() =>
      _OnboardMain3PersonalWidgetState();
}

class _OnboardMain3PersonalWidgetState
    extends State<OnboardMain3PersonalWidget> {
  late OnboardMain3PersonalModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OnboardMain3PersonalModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.dateFromCV = getJsonField(
        FFAppState().UploadResumePDFJSON,
        r'''$.PersonalInformation.Dateofbirth''',
      ).toString();
      _model.genderFromCV = getJsonField(
        FFAppState().UploadResumePDFJSON,
        r'''$.PersonalInformation.Gender''',
      ).toString();
      _model.nationalityFromCV = getJsonField(
        FFAppState().UploadResumePDFJSON,
        r'''$.PersonalInformation.Nationality''',
      ).toString();
      safeSetState(() {});
    });

    _model.fullnameTextController ??= TextEditingController(
        text: getJsonField(
      FFAppState().UploadResumePDFJSON,
      r'''$.PersonalInformation.FullName''',
    ).toString());
    _model.fullnameFocusNode ??= FocusNode();

    _model.emailTextController ??= TextEditingController(
        text: getJsonField(
      FFAppState().UploadResumePDFJSON,
      r'''$.PersonalInformation.Email''',
    ).toString());
    _model.emailFocusNode ??= FocusNode();

    _model.phoneTextController ??= TextEditingController(
        text: getJsonField(
      FFAppState().UploadResumePDFJSON,
      r'''$.PersonalInformation.Phone''',
    ).toString());
    _model.phoneFocusNode ??= FocusNode();

    _model.linkedInTextController ??= TextEditingController(
        text: getJsonField(
      FFAppState().UploadResumePDFJSON,
      r'''$.PersonalInformation.LinkedIn''',
    ).toString());
    _model.linkedInFocusNode ??= FocusNode();

    _model.textController5 ??= TextEditingController(
        text: getJsonField(
      FFAppState().UploadResumePDFJSON,
      r'''$.ProfessionalSummary''',
    ).toString());
    _model.textFieldFocusNode ??= FocusNode();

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
          isEqualTo: 'onboardpersonal',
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
        List<TranslationRecord> onboardMain3PersonalTranslationRecordList =
            snapshot.data!;

        return Title(
            title: 'Onboard-Main3_Personal',
            color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
            child: GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
                FocusManager.instance.primaryFocus?.unfocus();
              },
              child: Scaffold(
                key: scaffoldKey,
                backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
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
                        title: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              24.0, 0.0, 24.0, 24.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  context.goNamed(
                                      OnboardMain1UploadWidget.routeName);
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
                                    FFLocalizations.of(context).getVariableText(
                                      enText: () {
                                        if (onboardMain3PersonalTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageTitle
                                                .en !=
                                            '') {
                                          return onboardMain3PersonalTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .en;
                                        } else if (onboardMain3PersonalTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageTitle
                                                .en !=
                                            '') {
                                          return onboardMain3PersonalTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .en;
                                        } else {
                                          return onboardMain3PersonalTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContent
                                              .pageTitle;
                                        }
                                      }(),
                                      arText: () {
                                        if (onboardMain3PersonalTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageTitle
                                                .ar !=
                                            '') {
                                          return onboardMain3PersonalTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentCustom
                                              .pageTitle
                                              .ar;
                                        } else if (onboardMain3PersonalTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageTitle
                                                .ar !=
                                            '') {
                                          return onboardMain3PersonalTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContentAuto
                                              .pageTitle
                                              .ar;
                                        } else {
                                          return onboardMain3PersonalTranslationRecordList
                                              .where((e) => e.type == 'Header')
                                              .toList()
                                              .firstOrNull
                                              ?.translateContent
                                              .pageTitle;
                                        }
                                      }(),
                                    ),
                                    'Resume Details',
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
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        fontSize: 24.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ].divide(SizedBox(width: 16.0)),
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
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 24.0),
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Form(
                                  key: _model.formKey,
                                  autovalidateMode: AutovalidateMode.disabled,
                                  child: Padding(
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Wrap(
                                          spacing: 8.0,
                                          runSpacing: 8.0,
                                          alignment: WrapAlignment.start,
                                          crossAxisAlignment:
                                              WrapCrossAlignment.start,
                                          direction: Axis.horizontal,
                                          runAlignment: WrapAlignment.start,
                                          verticalDirection:
                                              VerticalDirection.down,
                                          clipBehavior: Clip.none,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  width: 100.0,
                                                  height: 100.0,
                                                  child: Stack(
                                                    children: [
                                                      AuthUserStreamWidget(
                                                        builder: (context) =>
                                                            Container(
                                                          width: 100.0,
                                                          height: 100.0,
                                                          clipBehavior:
                                                              Clip.antiAlias,
                                                          decoration:
                                                              BoxDecoration(
                                                            shape:
                                                                BoxShape.circle,
                                                          ),
                                                          child: Image.network(
                                                            valueOrDefault<
                                                                String>(
                                                              _model.uploadedFileUrl_userProfileImage121 !=
                                                                      ''
                                                                  ? _model
                                                                      .uploadedFileUrl_userProfileImage121
                                                                  : currentUserPhoto,
                                                              'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/talent-tribe-bmgk15/assets/s07rng71up5e/default.png',
                                                            ),
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                      ),
                                                      if (_model
                                                          .isDataUploading_userProfileImage121)
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Lottie.asset(
                                                            'assets/jsons/SAL_uploading.json',
                                                            width: 100.0,
                                                            height: 100.0,
                                                            fit: BoxFit.contain,
                                                            animate: true,
                                                          ),
                                                        ),
                                                      if (((_model.uploadedFileUrl_userProfileImage121 !=
                                                                  '') ||
                                                              (currentUserPhoto !=
                                                                  '')) &&
                                                          responsiveVisibility(
                                                            context: context,
                                                            phone: false,
                                                            tablet: false,
                                                            tabletLandscape:
                                                                false,
                                                            desktop: false,
                                                          ))
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  1.0, -1.0),
                                                          child:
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
                                                                if (_model
                                                                        .uploadedFileUrl_userProfileImage121 !=
                                                                    '') {
                                                                  safeSetState(
                                                                      () {
                                                                    _model.isDataUploading_userProfileImage121 =
                                                                        false;
                                                                    _model.uploadedLocalFile_userProfileImage121 = FFUploadedFile(
                                                                        bytes: Uint8List.fromList(
                                                                            []),
                                                                        originalFilename:
                                                                            '');
                                                                    _model.uploadedFileUrl_userProfileImage121 =
                                                                        '';
                                                                  });
                                                                } else {
                                                                  await currentUserReference!
                                                                      .update({
                                                                    ...mapToFirestore(
                                                                      {
                                                                        'photo_url':
                                                                            FieldValue.delete(),
                                                                      },
                                                                    ),
                                                                  });
                                                                }
                                                              },
                                                              child: Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primary,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              100.0),
                                                                ),
                                                                child: Padding(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .all(
                                                                              8.0),
                                                                  child: Icon(
                                                                    Icons
                                                                        .close_rounded,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                    size: 18.0,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                    ],
                                                  ),
                                                ),
                                                FFButtonWidget(
                                                  onPressed: () async {
                                                    final selectedMedia =
                                                        await selectMediaWithSourceBottomSheet(
                                                      context: context,
                                                      allowPhoto: true,
                                                    );
                                                    if (selectedMedia != null &&
                                                        selectedMedia.every((m) =>
                                                            validateFileFormat(
                                                                m.storagePath,
                                                                context))) {
                                                      safeSetState(() => _model
                                                              .isDataUploading_userProfileImage121 =
                                                          true);
                                                      var selectedUploadedFiles =
                                                          <FFUploadedFile>[];

                                                      var downloadUrls =
                                                          <String>[];
                                                      try {
                                                        selectedUploadedFiles =
                                                            selectedMedia
                                                                .map((m) =>
                                                                    FFUploadedFile(
                                                                      name: m
                                                                          .storagePath
                                                                          .split(
                                                                              '/')
                                                                          .last,
                                                                      bytes: m
                                                                          .bytes,
                                                                      height: m
                                                                          .dimensions
                                                                          ?.height,
                                                                      width: m
                                                                          .dimensions
                                                                          ?.width,
                                                                      blurHash:
                                                                          m.blurHash,
                                                                      originalFilename:
                                                                          m.originalFilename,
                                                                    ))
                                                                .toList();

                                                        downloadUrls =
                                                            (await Future.wait(
                                                          selectedMedia.map(
                                                            (m) async =>
                                                                await uploadData(
                                                                    m.storagePath,
                                                                    m.bytes),
                                                          ),
                                                        ))
                                                                .where((u) =>
                                                                    u != null)
                                                                .map((u) => u!)
                                                                .toList();
                                                      } finally {
                                                        _model.isDataUploading_userProfileImage121 =
                                                            false;
                                                      }
                                                      if (selectedUploadedFiles
                                                                  .length ==
                                                              selectedMedia
                                                                  .length &&
                                                          downloadUrls.length ==
                                                              selectedMedia
                                                                  .length) {
                                                        safeSetState(() {
                                                          _model.uploadedLocalFile_userProfileImage121 =
                                                              selectedUploadedFiles
                                                                  .first;
                                                          _model.uploadedFileUrl_userProfileImage121 =
                                                              downloadUrls
                                                                  .first;
                                                        });
                                                      } else {
                                                        safeSetState(() {});
                                                        return;
                                                      }
                                                    }

                                                    await currentUserReference!
                                                        .update(
                                                            createUsersRecordData(
                                                      photoUrl: _model
                                                          .uploadedFileUrl_userProfileImage121,
                                                    ));
                                                  },
                                                  text: valueOrDefault<String>(
                                                    FFLocalizations.of(context)
                                                        .getVariableText(
                                                      enText: () {
                                                        if (onboardMain3PersonalTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Header')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageSubtitle
                                                                .en !=
                                                            '') {
                                                          return onboardMain3PersonalTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageSubtitle
                                                              .en;
                                                        } else if (onboardMain3PersonalTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Header')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageSubtitle
                                                                .en !=
                                                            '') {
                                                          return onboardMain3PersonalTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageSubtitle
                                                              .en;
                                                        } else {
                                                          return onboardMain3PersonalTranslationRecordList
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
                                                        if (onboardMain3PersonalTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Header')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageSubtitle
                                                                .ar !=
                                                            '') {
                                                          return onboardMain3PersonalTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageSubtitle
                                                              .ar;
                                                        } else if (onboardMain3PersonalTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Header')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageSubtitle
                                                                .ar !=
                                                            '') {
                                                          return onboardMain3PersonalTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageSubtitle
                                                              .ar;
                                                        } else {
                                                          return onboardMain3PersonalTranslationRecordList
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
                                                    'Add a Profile Picture',
                                                  ),
                                                  options: FFButtonOptions(
                                                    height: 40.0,
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(24.0, 0.0,
                                                                24.0, 0.0),
                                                    iconPadding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                0.0, 0.0),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                    textStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .bodySmall
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                    elevation: 0.0,
                                                    borderSide: BorderSide(
                                                      color: Colors.transparent,
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            100.0),
                                                  ),
                                                ),
                                              ].divide(SizedBox(width: 24.0)),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 0.0, 16.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                -1.0, -1.0),
                                                        child: RichText(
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
                                                                      if (onboardMain3PersonalTranslationRecordList
                                                                              .where((e) =>
                                                                                  e.type ==
                                                                                  'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentCustom
                                                                              .pageDescription
                                                                              .en !=
                                                                          '') {
                                                                        return onboardMain3PersonalTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Header')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageDescription
                                                                            .en;
                                                                      } else if (onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentAuto
                                                                              .pageDescription
                                                                              .en !=
                                                                          '') {
                                                                        return onboardMain3PersonalTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Header')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageDescription
                                                                            .en;
                                                                      } else {
                                                                        return onboardMain3PersonalTranslationRecordList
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
                                                                      if (onboardMain3PersonalTranslationRecordList
                                                                              .where((e) =>
                                                                                  e.type ==
                                                                                  'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentCustom
                                                                              .pageDescription
                                                                              .ar !=
                                                                          '') {
                                                                        return onboardMain3PersonalTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Header')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageDescription
                                                                            .ar;
                                                                      } else if (onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentAuto
                                                                              .pageDescription
                                                                              .ar !=
                                                                          '') {
                                                                        return onboardMain3PersonalTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Header')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageDescription
                                                                            .ar;
                                                                      } else {
                                                                        return onboardMain3PersonalTranslationRecordList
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
                                                                  'Prefix ',
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodySmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontStyle,
                                                                    ),
                                                              ),
                                                              TextSpan(
                                                                text: FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                                  'por32wfm' /*  * */,
                                                                ),
                                                                style:
                                                                    TextStyle(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .error,
                                                                ),
                                                              )
                                                            ],
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodySmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                      Container(
                                                        height: 50.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors
                                                              .transparent,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                          border: Border.all(
                                                            color: (_model.prefixValue ==
                                                                            null ||
                                                                        _model.prefixValue ==
                                                                            '') &&
                                                                    (FFAppState()
                                                                            .UserCreation
                                                                            .personal
                                                                            .namePrefix ==
                                                                        '')
                                                                ? FlutterFlowTheme.of(
                                                                        context)
                                                                    .error
                                                                : FlutterFlowTheme.of(
                                                                        context)
                                                                    .success,
                                                            width: 2.0,
                                                          ),
                                                        ),
                                                        child: Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, -1.0),
                                                          child:
                                                              FlutterFlowDropDown<
                                                                  String>(
                                                            controller: _model
                                                                    .prefixValueController ??=
                                                                FormFieldController<
                                                                    String>(
                                                              _model
                                                                  .prefixValue ??= (FFAppState().UserCreation.personal.namePrefix !=
                                                                              '') &&
                                                                      (FFAppState()
                                                                              .UserCreation
                                                                              .personal
                                                                              .namePrefix !=
                                                                          '')
                                                                  ? FFAppState()
                                                                      .UserCreation
                                                                      .personal
                                                                      .namePrefix
                                                                  : '',
                                                            ),
                                                            options: [
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'uqvrsoo6' /* Mr. */,
                                                              ),
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                '8x16uhig' /* Mrs. */,
                                                              ),
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'bkesrj52' /* Ms. */,
                                                              ),
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'hv0y9o1t' /* Dr. */,
                                                              )
                                                            ],
                                                            onChanged: (val) =>
                                                                safeSetState(() =>
                                                                    _model.prefixValue =
                                                                        val),
                                                            width: 100.0,
                                                            textStyle:
                                                                FlutterFlowTheme.of(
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
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                            icon: Icon(
                                                              Icons
                                                                  .keyboard_arrow_down_rounded,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryText,
                                                              size: 24.0,
                                                            ),
                                                            fillColor: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            elevation: 0.0,
                                                            borderColor: Colors
                                                                .transparent,
                                                            borderWidth: 0.0,
                                                            borderRadius: 8.0,
                                                            margin:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                            hidesUnderline:
                                                                true,
                                                            isOverButton: true,
                                                            isSearchable: false,
                                                            isMultiSelect:
                                                                false,
                                                          ),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 8.0)),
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
                                                                  -1.0, -1.0),
                                                          child: RichText(
                                                            textScaler:
                                                                MediaQuery.of(
                                                                        context)
                                                                    .textScaler,
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: valueOrDefault<
                                                                      String>(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getVariableText(
                                                                      enText:
                                                                          () {
                                                                        if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en !=
                                                                            '') {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentCustom
                                                                              .sectionTypeTitle
                                                                              .en;
                                                                        } else if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en !=
                                                                            '') {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentAuto
                                                                              .sectionTypeTitle
                                                                              .en;
                                                                        } else {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContent
                                                                              .sectionTypeTitle;
                                                                        }
                                                                      }(),
                                                                      arText:
                                                                          () {
                                                                        if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar !=
                                                                            '') {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentCustom
                                                                              .sectionTypeTitle
                                                                              .ar;
                                                                        } else if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar !=
                                                                            '') {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentAuto
                                                                              .sectionTypeTitle
                                                                              .ar;
                                                                        } else {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContent
                                                                              .sectionTypeTitle;
                                                                        }
                                                                      }(),
                                                                    ),
                                                                    'Full Name ',
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodySmall
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryText,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodySmall
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                                TextSpan(
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'si48xi5e' /*  * */,
                                                                  ),
                                                                  style:
                                                                      TextStyle(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .error,
                                                                  ),
                                                                )
                                                              ],
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodySmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                        Container(
                                                          width:
                                                              MediaQuery.sizeOf(
                                                                          context)
                                                                      .width *
                                                                  1.0,
                                                          child: TextFormField(
                                                            controller: _model
                                                                .fullnameTextController,
                                                            focusNode: _model
                                                                .fullnameFocusNode,
                                                            autofocus: false,
                                                            obscureText: false,
                                                            decoration:
                                                                InputDecoration(
                                                              isDense: false,
                                                              labelStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                              hintStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                              enabledBorder:
                                                                  OutlineInputBorder(
                                                                borderSide:
                                                                    BorderSide(
                                                                  color: getJsonField(
                                                                            FFAppState().UploadResumePDFJSON,
                                                                            r'''$.PersonalInformation.FullName''',
                                                                          ) ==
                                                                          null
                                                                      ? FlutterFlowTheme.of(context).error
                                                                      : FlutterFlowTheme.of(context).success,
                                                                  width: 2.0,
                                                                ),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                              focusedBorder:
                                                                  OutlineInputBorder(
                                                                borderSide:
                                                                    BorderSide(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primary,
                                                                  width: 2.0,
                                                                ),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                              errorBorder:
                                                                  OutlineInputBorder(
                                                                borderSide:
                                                                    BorderSide(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .error,
                                                                  width: 2.0,
                                                                ),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                              focusedErrorBorder:
                                                                  OutlineInputBorder(
                                                                borderSide:
                                                                    BorderSide(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .error,
                                                                  width: 2.0,
                                                                ),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                              ),
                                                              filled: true,
                                                              fillColor: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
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
                                                            validator: _model
                                                                .fullnameTextControllerValidator
                                                                .asValidator(
                                                                    context),
                                                            inputFormatters: [
                                                              FilteringTextInputFormatter
                                                                  .allow(RegExp(
                                                                      '^[a-zA-z\\s]+\$'))
                                                            ],
                                                          ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 8.0)),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 8.0)),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 0.0, 16.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            -1.0, -1.0),
                                                    child: RichText(
                                                      textScaler:
                                                          MediaQuery.of(context)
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
                                                                  if (onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionSubType
                                                                          .en !=
                                                                      '') {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionSubType
                                                                        .en;
                                                                  } else if (onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionSubType
                                                                          .en !=
                                                                      '') {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionSubType
                                                                        .en;
                                                                  } else {
                                                                    return onboardMain3PersonalTranslationRecordList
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
                                                                  if (onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionSubType
                                                                          .ar !=
                                                                      '') {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionSubType
                                                                        .ar;
                                                                  } else if (onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionSubType
                                                                          .ar !=
                                                                      '') {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionSubType
                                                                        .ar;
                                                                  } else {
                                                                    return onboardMain3PersonalTranslationRecordList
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
                                                              'Email ',
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodySmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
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
                                                              '6rwgddpu' /*  * */,
                                                            ),
                                                            style: TextStyle(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .error,
                                                            ),
                                                          )
                                                        ],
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
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    width: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        1.0,
                                                    child: TextFormField(
                                                      controller: _model
                                                          .emailTextController,
                                                      focusNode:
                                                          _model.emailFocusNode,
                                                      autofocus: true,
                                                      obscureText: false,
                                                      decoration:
                                                          InputDecoration(
                                                        labelStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                        hintStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                        enabledBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: getJsonField(
                                                                      FFAppState()
                                                                          .UploadResumePDFJSON,
                                                                      r'''$.PersonalInformation.Email''',
                                                                    ) ==
                                                                    null
                                                                ? FlutterFlowTheme.of(
                                                                        context)
                                                                    .error
                                                                : FlutterFlowTheme.of(
                                                                        context)
                                                                    .success,
                                                            width: 2.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primary,
                                                            width: 2.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        errorBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            width: 2.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        focusedErrorBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            width: 2.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        filled: true,
                                                        fillColor: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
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
                                                      maxLength: 35,
                                                      maxLengthEnforcement:
                                                          MaxLengthEnforcement
                                                              .enforced,
                                                      buildCounter: (context,
                                                              {required currentLength,
                                                              required isFocused,
                                                              maxLength}) =>
                                                          null,
                                                      keyboardType:
                                                          TextInputType
                                                              .emailAddress,
                                                      validator: _model
                                                          .emailTextControllerValidator
                                                          .asValidator(context),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(height: 8.0)),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 0.0, 16.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            -1.0, -1.0),
                                                    child: RichText(
                                                      textScaler:
                                                          MediaQuery.of(context)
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
                                                                  if (onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionType
                                                                          .en !=
                                                                      '') {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionType
                                                                        .en;
                                                                  } else if (onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionType
                                                                          .en !=
                                                                      '') {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionType
                                                                        .en;
                                                                  } else {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContent
                                                                        .sectionType;
                                                                  }
                                                                }(),
                                                                arText: () {
                                                                  if (onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionType
                                                                          .ar !=
                                                                      '') {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionType
                                                                        .ar;
                                                                  } else if (onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionType
                                                                          .ar !=
                                                                      '') {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionType
                                                                        .ar;
                                                                  } else {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContent
                                                                        .sectionType;
                                                                  }
                                                                }(),
                                                              ),
                                                              'Phone Number ',
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodySmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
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
                                                              '56cpccs7' /*  * */,
                                                            ),
                                                            style: TextStyle(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .error,
                                                            ),
                                                          )
                                                        ],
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
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    width: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        1.0,
                                                    child: TextFormField(
                                                      controller: _model
                                                          .phoneTextController,
                                                      focusNode:
                                                          _model.phoneFocusNode,
                                                      autofocus: true,
                                                      obscureText: false,
                                                      decoration:
                                                          InputDecoration(
                                                        labelStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                        hintStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                        enabledBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: getJsonField(
                                                                      FFAppState()
                                                                          .UploadResumePDFJSON,
                                                                      r'''$.PersonalInformation.Phone''',
                                                                    ) ==
                                                                    null
                                                                ? FlutterFlowTheme.of(
                                                                        context)
                                                                    .error
                                                                : FlutterFlowTheme.of(
                                                                        context)
                                                                    .success,
                                                            width: 2.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primary,
                                                            width: 2.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        errorBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            width: 2.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        focusedErrorBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            width: 2.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        filled: true,
                                                        fillColor: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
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
                                                      keyboardType:
                                                          TextInputType.phone,
                                                      validator: _model
                                                          .phoneTextControllerValidator
                                                          .asValidator(context),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(height: 8.0)),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 0.0, 16.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            -1.0, -1.0),
                                                    child: RichText(
                                                      textScaler:
                                                          MediaQuery.of(context)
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
                                                                  if (onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageTitle
                                                                          .en !=
                                                                      '') {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Content')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .pageTitle
                                                                        .en;
                                                                  } else if (onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageTitle
                                                                          .en !=
                                                                      '') {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Content')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .pageTitle
                                                                        .en;
                                                                  } else {
                                                                    return onboardMain3PersonalTranslationRecordList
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
                                                                  if (onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageTitle
                                                                          .ar !=
                                                                      '') {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Content')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .pageTitle
                                                                        .ar;
                                                                  } else if (onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageTitle
                                                                          .ar !=
                                                                      '') {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Content')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .pageTitle
                                                                        .ar;
                                                                  } else {
                                                                    return onboardMain3PersonalTranslationRecordList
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
                                                              'Linked In',
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodySmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                          TextSpan(
                                                            text: '',
                                                            style: TextStyle(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .error,
                                                            ),
                                                          )
                                                        ],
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
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    width: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        1.0,
                                                    child: TextFormField(
                                                      controller: _model
                                                          .linkedInTextController,
                                                      focusNode: _model
                                                          .linkedInFocusNode,
                                                      autofocus: true,
                                                      obscureText: false,
                                                      decoration:
                                                          InputDecoration(
                                                        labelStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                        hintStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                        enabledBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: getJsonField(
                                                                      FFAppState()
                                                                          .UploadResumePDFJSON,
                                                                      r'''$.PersonalInformation.LinkedIn''',
                                                                    ) ==
                                                                    null
                                                                ? FlutterFlowTheme.of(
                                                                        context)
                                                                    .error
                                                                : FlutterFlowTheme.of(
                                                                        context)
                                                                    .success,
                                                            width: 2.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primary,
                                                            width: 2.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        errorBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            width: 2.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        focusedErrorBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            width: 2.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        filled: true,
                                                        fillColor: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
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
                                                      validator: _model
                                                          .linkedInTextControllerValidator
                                                          .asValidator(context),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(height: 8.0)),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 0.0, 16.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                -1.0, -1.0),
                                                        child: RichText(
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
                                                                    enText: valueOrDefault<
                                                                        String>(
                                                                      () {
                                                                        if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.pageSubtitle.en !=
                                                                            '') {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentCustom
                                                                              .pageSubtitle
                                                                              .en;
                                                                        } else if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.pageSubtitle.en !=
                                                                            '') {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentAuto
                                                                              .pageSubtitle
                                                                              .en;
                                                                        } else {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContent
                                                                              .pageSubtitle;
                                                                        }
                                                                      }(),
                                                                      'Date of birth ',
                                                                    ),
                                                                    arText: valueOrDefault<
                                                                        String>(
                                                                      () {
                                                                        if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.pageSubtitle.ar !=
                                                                            '') {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentCustom
                                                                              .pageSubtitle
                                                                              .ar;
                                                                        } else if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.pageSubtitle.ar !=
                                                                            '') {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentAuto
                                                                              .pageSubtitle
                                                                              .ar;
                                                                        } else {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContent
                                                                              .pageSubtitle;
                                                                        }
                                                                      }(),
                                                                      'Date of birth ',
                                                                    ),
                                                                  ),
                                                                  'Date of Birth ',
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodySmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontStyle,
                                                                    ),
                                                              ),
                                                              TextSpan(
                                                                text: FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                                  'wy4qso8d' /*  * */,
                                                                ),
                                                                style:
                                                                    TextStyle(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .error,
                                                                ),
                                                              )
                                                            ],
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodySmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                      Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                -1.0, -1.0),
                                                        child: RichText(
                                                          textScaler:
                                                              MediaQuery.of(
                                                                      context)
                                                                  .textScaler,
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: (_model.dateFromCV !=
                                                                                null &&
                                                                            _model.dateFromCV !=
                                                                                '') &&
                                                                        (_model.dateFromCV !=
                                                                            '1800')
                                                                    ? getJsonField(
                                                                        FFAppState()
                                                                            .UploadResumePDFJSON,
                                                                        r'''$.PersonalInformation.Dateofbirth''',
                                                                      ).toString()
                                                                    : '   ',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodySmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontStyle,
                                                                    ),
                                                              )
                                                            ],
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodySmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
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
                                                      final _datePickedDate =
                                                          await showDatePicker(
                                                        context: context,
                                                        initialDate: ((_model
                                                                        .datePicked ==
                                                                    null
                                                                ? getCurrentTimestamp
                                                                : _model
                                                                    .datePicked) ??
                                                            DateTime.now()),
                                                        firstDate:
                                                            DateTime(1900),
                                                        lastDate: ((_model
                                                                        .datePicked ==
                                                                    null
                                                                ? getCurrentTimestamp
                                                                : _model
                                                                    .datePicked) ??
                                                            DateTime.now()),
                                                        builder:
                                                            (context, child) {
                                                          return wrapInMaterialDatePickerTheme(
                                                            context,
                                                            child!,
                                                            headerBackgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                            headerForegroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                            headerTextStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .headlineLarge
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .headlineLarge
                                                                            .fontStyle,
                                                                      ),
                                                                      fontSize:
                                                                          32.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .headlineLarge
                                                                          .fontStyle,
                                                                    ),
                                                            pickerBackgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                            pickerForegroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                            selectedDateTimeBackgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                            selectedDateTimeForegroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                            actionButtonForegroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                            iconSize: 24.0,
                                                          );
                                                        },
                                                      );

                                                      if (_datePickedDate !=
                                                          null) {
                                                        safeSetState(() {
                                                          _model.datePicked =
                                                              DateTime(
                                                            _datePickedDate
                                                                .year,
                                                            _datePickedDate
                                                                .month,
                                                            _datePickedDate.day,
                                                          );
                                                        });
                                                      } else if (_model
                                                              .datePicked !=
                                                          null) {
                                                        safeSetState(() {
                                                          _model
                                                              .datePicked = (_model
                                                                      .datePicked ==
                                                                  null
                                                              ? getCurrentTimestamp
                                                              : _model
                                                                  .datePicked);
                                                        });
                                                      }
                                                    },
                                                    child: Container(
                                                      width: double.infinity,
                                                      height: 50.0,
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        border: Border.all(
                                                          color: _model
                                                                      .datePicked ==
                                                                  null
                                                              ? FlutterFlowTheme
                                                                      .of(
                                                                          context)
                                                                  .error
                                                              : FlutterFlowTheme
                                                                      .of(context)
                                                                  .success,
                                                          width: 2.0,
                                                        ),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    12.0,
                                                                    0.0,
                                                                    12.0,
                                                                    0.0),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Expanded(
                                                              child: Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        -1.0,
                                                                        0.0),
                                                                child: Text(
                                                                  _model.datePicked !=
                                                                          null
                                                                      ? dateTimeFormat(
                                                                          "yMMMd",
                                                                          _model
                                                                              .datePicked,
                                                                          locale:
                                                                              FFLocalizations.of(context).languageCode,
                                                                        )
                                                                      : 'Select the date',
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
                                                                              FontWeight.normal,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryText,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.normal,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                            Icon(
                                                              Icons
                                                                  .calendar_month,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryText,
                                                              size: 18.0,
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 12.0)),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(height: 8.0)),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 0.0, 16.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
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
                                                                  -1.0, -1.0),
                                                          child: RichText(
                                                            textScaler:
                                                                MediaQuery.of(
                                                                        context)
                                                                    .textScaler,
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: valueOrDefault<
                                                                      String>(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getVariableText(
                                                                      enText:
                                                                          () {
                                                                        if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.pageDescription.en !=
                                                                            '') {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentCustom
                                                                              .pageDescription
                                                                              .en;
                                                                        } else if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.pageDescription.en !=
                                                                            '') {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentAuto
                                                                              .pageDescription
                                                                              .en;
                                                                        } else {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContent
                                                                              .pageDescription;
                                                                        }
                                                                      }(),
                                                                      arText:
                                                                          () {
                                                                        if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.pageDescription.ar !=
                                                                            '') {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentCustom
                                                                              .pageDescription
                                                                              .ar;
                                                                        } else if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.pageDescription.ar !=
                                                                            '') {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentAuto
                                                                              .pageDescription
                                                                              .ar;
                                                                        } else {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContent
                                                                              .pageDescription;
                                                                        }
                                                                      }(),
                                                                    ),
                                                                    'Gender ',
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodySmall
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryText,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodySmall
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                                TextSpan(
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'gtj308l7' /*  * */,
                                                                  ),
                                                                  style:
                                                                      TextStyle(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .error,
                                                                  ),
                                                                )
                                                              ],
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodySmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                            border: Border.all(
                                                              color: (_model.genderFromCV ==
                                                                          'Male') ||
                                                                      (_model.genderFromCV ==
                                                                          'Female')
                                                                  ? FlutterFlowTheme.of(
                                                                          context)
                                                                      .success
                                                                  : FlutterFlowTheme.of(
                                                                          context)
                                                                      .error,
                                                              width: 2.0,
                                                            ),
                                                          ),
                                                          child:
                                                              FlutterFlowDropDown<
                                                                  String>(
                                                            controller: _model
                                                                    .genderValueController ??=
                                                                FormFieldController<
                                                                    String>(
                                                              _model
                                                                  .genderValue ??= FFAppState()
                                                                              .UserCreation
                                                                              .personal
                                                                              .gender !=
                                                                          ''
                                                                  ? FFAppState()
                                                                      .UserCreation
                                                                      .personal
                                                                      .gender
                                                                  : getJsonField(
                                                                      FFAppState()
                                                                          .UploadResumePDFJSON,
                                                                      r'''$.PersonalInformation.Gender''',
                                                                    ).toString(),
                                                            ),
                                                            options: [
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'fgimshu4' /* Male */,
                                                              ),
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                '20lame97' /* Female */,
                                                              ),
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'ovao242k' /* Other */,
                                                              )
                                                            ],
                                                            onChanged: (val) =>
                                                                safeSetState(() =>
                                                                    _model.genderValue =
                                                                        val),
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                0.5,
                                                            height: 50.0,
                                                            textStyle:
                                                                FlutterFlowTheme.of(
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
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                            hintText:
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                              'i0iasfym' /* Please select... */,
                                                            ),
                                                            icon: Icon(
                                                              Icons
                                                                  .keyboard_arrow_down_rounded,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryText,
                                                              size: 24.0,
                                                            ),
                                                            fillColor: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            elevation: 2.0,
                                                            borderColor: Colors
                                                                .transparent,
                                                            borderWidth: 0.0,
                                                            borderRadius: 8.0,
                                                            margin:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                            hidesUnderline:
                                                                true,
                                                            isOverButton: true,
                                                            isSearchable: false,
                                                            isMultiSelect:
                                                                false,
                                                          ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 8.0)),
                                                    ),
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
                                                                  -1.0, -1.0),
                                                          child: RichText(
                                                            textScaler:
                                                                MediaQuery.of(
                                                                        context)
                                                                    .textScaler,
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: valueOrDefault<
                                                                      String>(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getVariableText(
                                                                      enText:
                                                                          () {
                                                                        if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en !=
                                                                            '') {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentCustom
                                                                              .sectionTypeTitle
                                                                              .en;
                                                                        } else if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en !=
                                                                            '') {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentAuto
                                                                              .sectionTypeTitle
                                                                              .en;
                                                                        } else {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContent
                                                                              .sectionTypeTitle;
                                                                        }
                                                                      }(),
                                                                      arText:
                                                                          () {
                                                                        if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar !=
                                                                            '') {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentCustom
                                                                              .sectionTypeTitle
                                                                              .ar;
                                                                        } else if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Content').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar !=
                                                                            '') {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentAuto
                                                                              .sectionTypeTitle
                                                                              .ar;
                                                                        } else {
                                                                          return onboardMain3PersonalTranslationRecordList
                                                                              .where((e) => e.type == 'Content')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContent
                                                                              .sectionTypeTitle;
                                                                        }
                                                                      }(),
                                                                    ),
                                                                    'Marital Status ',
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodySmall
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryText,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodySmall
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                                TextSpan(
                                                                  text: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '7yr3le04' /*  * */,
                                                                  ),
                                                                  style:
                                                                      TextStyle(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .error,
                                                                    fontSize:
                                                                        12.0,
                                                                  ),
                                                                )
                                                              ],
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodySmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                            border: Border.all(
                                                              color: (_model.martialstatusValue ==
                                                                              null ||
                                                                          _model.martialstatusValue ==
                                                                              '') &&
                                                                      (_model.martialstatusValue ==
                                                                          '')
                                                                  ? FlutterFlowTheme.of(
                                                                          context)
                                                                      .error
                                                                  : FlutterFlowTheme.of(
                                                                          context)
                                                                      .success,
                                                              width: 2.0,
                                                            ),
                                                          ),
                                                          child:
                                                              FlutterFlowDropDown<
                                                                  String>(
                                                            controller: _model
                                                                    .martialstatusValueController ??=
                                                                FormFieldController<
                                                                    String>(
                                                              _model
                                                                  .martialstatusValue ??= FFAppState()
                                                                              .UserCreation
                                                                              .personal
                                                                              .marriedStatus !=
                                                                          ''
                                                                  ? FFAppState()
                                                                      .UserCreation
                                                                      .personal
                                                                      .marriedStatus
                                                                  : '',
                                                            ),
                                                            options: [
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                '1pxizz1r' /* Single */,
                                                              ),
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                                'vmub6p0i' /* Married */,
                                                              )
                                                            ],
                                                            onChanged: (val) =>
                                                                safeSetState(() =>
                                                                    _model.martialstatusValue =
                                                                        val),
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                0.5,
                                                            height: 50.0,
                                                            textStyle:
                                                                FlutterFlowTheme.of(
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
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                            hintText:
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                              'h9neiyi9' /* Please select... */,
                                                            ),
                                                            icon: Icon(
                                                              Icons
                                                                  .keyboard_arrow_down_rounded,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryText,
                                                              size: 24.0,
                                                            ),
                                                            fillColor: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            elevation: 2.0,
                                                            borderColor: Colors
                                                                .transparent,
                                                            borderWidth: 0.0,
                                                            borderRadius: 8.0,
                                                            margin:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        16.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                            hidesUnderline:
                                                                true,
                                                            isOverButton: true,
                                                            isSearchable: false,
                                                            isMultiSelect:
                                                                false,
                                                          ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 8.0)),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 8.0)),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 0.0, 16.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  RichText(
                                                    textScaler:
                                                        MediaQuery.of(context)
                                                            .textScaler,
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: valueOrDefault<
                                                              String>(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getVariableText(
                                                              enText: () {
                                                                if (onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Content')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionSubType
                                                                        .en !=
                                                                    '') {
                                                                  return onboardMain3PersonalTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Content')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .sectionSubType
                                                                      .en;
                                                                } else if (onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Content')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionSubType
                                                                        .en !=
                                                                    '') {
                                                                  return onboardMain3PersonalTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Content')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .sectionSubType
                                                                      .en;
                                                                } else {
                                                                  return onboardMain3PersonalTranslationRecordList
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
                                                                if (onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Content')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionSubType
                                                                        .ar !=
                                                                    '') {
                                                                  return onboardMain3PersonalTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Content')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .sectionTypeTitle
                                                                      .ar;
                                                                } else if (onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Content')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionSubType
                                                                        .ar !=
                                                                    '') {
                                                                  return onboardMain3PersonalTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Content')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .sectionSubType
                                                                      .ar;
                                                                } else {
                                                                  return onboardMain3PersonalTranslationRecordList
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
                                                            'Bio ',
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
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                fontSize: 12.0,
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
                                                        TextSpan(
                                                          text: FFLocalizations
                                                                  .of(context)
                                                              .getText(
                                                            'a6mfckvj' /*  * */,
                                                          ),
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            fontSize: 12.0,
                                                          ),
                                                        )
                                                      ],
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
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryText,
                                                            fontSize: 12.0,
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
                                                  Container(
                                                    width: MediaQuery.sizeOf(
                                                                context)
                                                            .width *
                                                        1.0,
                                                    child: TextFormField(
                                                      controller: _model
                                                          .textController5,
                                                      focusNode: _model
                                                          .textFieldFocusNode,
                                                      autofocus: false,
                                                      obscureText: false,
                                                      decoration:
                                                          InputDecoration(
                                                        labelStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                        hintText:
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                          'zkr9510f' /* Describe yourself */,
                                                        ),
                                                        hintStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                        enabledBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: getJsonField(
                                                                      FFAppState()
                                                                          .UploadResumePDFJSON,
                                                                      r'''$.ProfessionalSummary''',
                                                                    ) ==
                                                                    null
                                                                ? FlutterFlowTheme.of(
                                                                        context)
                                                                    .error
                                                                : FlutterFlowTheme.of(
                                                                        context)
                                                                    .success,
                                                            width: 2.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: Colors
                                                                .transparent,
                                                            width: 2.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        errorBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: Colors
                                                                .transparent,
                                                            width: 2.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        focusedErrorBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: Colors
                                                                .transparent,
                                                            width: 2.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        filled: true,
                                                        fillColor: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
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
                                                      maxLines: null,
                                                      validator: _model
                                                          .textController5Validator
                                                          .asValidator(context),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(height: 8.0)),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 0.0, 16.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            -1.0, -1.0),
                                                    child: RichText(
                                                      textScaler:
                                                          MediaQuery.of(context)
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
                                                                  if (onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionType
                                                                          .en !=
                                                                      '') {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Content')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionType
                                                                        .en;
                                                                  } else if (onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionType
                                                                          .en !=
                                                                      '') {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Content')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionType
                                                                        .en;
                                                                  } else {
                                                                    return onboardMain3PersonalTranslationRecordList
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
                                                                  if (onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionSubType
                                                                          .ar !=
                                                                      '') {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Content')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .sectionType
                                                                        .ar;
                                                                  } else if (onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Content')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionType
                                                                          .ar !=
                                                                      '') {
                                                                    return onboardMain3PersonalTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Content')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .sectionType
                                                                        .ar;
                                                                  } else {
                                                                    return onboardMain3PersonalTranslationRecordList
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
                                                              'Nationality ',
                                                            ),
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodySmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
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
                                                              'm4yh7oqc' /*  * */,
                                                            ),
                                                            style: TextStyle(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .error,
                                                              fontSize: 12.0,
                                                            ),
                                                          )
                                                        ],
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
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                      border: Border.all(
                                                        color: (_model.nationalityValue ==
                                                                        null ||
                                                                    _model.nationalityValue ==
                                                                        '') &&
                                                                (_model.nationalityFromCV ==
                                                                    'N/A') &&
                                                                (_model.nationalityValue ==
                                                                    '')
                                                            ? FlutterFlowTheme
                                                                    .of(context)
                                                                .error
                                                            : FlutterFlowTheme
                                                                    .of(context)
                                                                .success,
                                                        width: 2.0,
                                                      ),
                                                    ),
                                                    child: FlutterFlowDropDown<
                                                        String>(
                                                      controller: _model
                                                              .nationalityValueController ??=
                                                          FormFieldController<
                                                              String>(
                                                        _model
                                                            .nationalityValue ??= FFAppState()
                                                                        .UserCreation
                                                                        .personal
                                                                        .nationality !=
                                                                    ''
                                                            ? FFAppState()
                                                                .UserCreation
                                                                .personal
                                                                .nationality
                                                            : getJsonField(
                                                                FFAppState()
                                                                    .UploadResumePDFJSON,
                                                                r'''$.PersonalInformation.Nationality''',
                                                              ).toString(),
                                                      ),
                                                      options: FFAppState()
                                                          .UserCreation
                                                          .userLocation
                                                          .locationList
                                                          .countryList,
                                                      onChanged: (val) async {
                                                        safeSetState(() => _model
                                                                .nationalityValue =
                                                            val);
                                                        FFAppState()
                                                            .updateUserCreationStruct(
                                                          (e) => e
                                                            ..updateUserLocation(
                                                              (e) => e
                                                                ..cityName = _model
                                                                    .nationalityValue,
                                                            ),
                                                        );
                                                      },
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          1.0,
                                                      height: 50.0,
                                                      maxHeight: 250.0,
                                                      searchHintTextStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                      searchTextStyle:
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
                                                      textStyle:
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
                                                      hintText:
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                        '4u7mc1hq' /* Please select nationality. */,
                                                      ),
                                                      searchHintText:
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                        'ee4ofk33' /* Please select nationality. */,
                                                      ),
                                                      icon: Icon(
                                                        Icons
                                                            .keyboard_arrow_down_rounded,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        size: 24.0,
                                                      ),
                                                      fillColor: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      elevation: 2.0,
                                                      borderColor:
                                                          Colors.transparent,
                                                      borderWidth: 0.0,
                                                      borderRadius: 8.0,
                                                      margin:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  16.0,
                                                                  4.0,
                                                                  16.0,
                                                                  4.0),
                                                      hidesUnderline: true,
                                                      isOverButton: true,
                                                      isSearchable: true,
                                                      isMultiSelect: false,
                                                      labelText: '',
                                                      labelTextStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(height: 8.0)),
                                              ),
                                            ),
                                            if (_model.countryStatus == 'show')
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 16.0),
                                                child: Wrap(
                                                  spacing: 8.0,
                                                  runSpacing: 8.0,
                                                  alignment:
                                                      WrapAlignment.start,
                                                  crossAxisAlignment:
                                                      WrapCrossAlignment.start,
                                                  direction: Axis.horizontal,
                                                  runAlignment:
                                                      WrapAlignment.start,
                                                  verticalDirection:
                                                      VerticalDirection.down,
                                                  clipBehavior: Clip.none,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  16.0),
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getVariableText(
                                                            enText: () {
                                                              if (onboardMain3PersonalTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .pageTitle
                                                                      .en !=
                                                                  '') {
                                                                return onboardMain3PersonalTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageTitle
                                                                    .en;
                                                              } else if (onboardMain3PersonalTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .pageTitle
                                                                      .en !=
                                                                  '') {
                                                                return onboardMain3PersonalTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageTitle
                                                                    .en;
                                                              } else {
                                                                return onboardMain3PersonalTranslationRecordList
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
                                                              if (onboardMain3PersonalTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentCustom
                                                                      .pageTitle
                                                                      .ar !=
                                                                  '') {
                                                                return onboardMain3PersonalTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageTitle
                                                                    .ar;
                                                              } else if (onboardMain3PersonalTranslationRecordList
                                                                      .where((e) =>
                                                                          e.type ==
                                                                          'Footer')
                                                                      .toList()
                                                                      .firstOrNull
                                                                      ?.translateContentAuto
                                                                      .pageTitle
                                                                      .ar !=
                                                                  '') {
                                                                return onboardMain3PersonalTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageTitle
                                                                    .ar;
                                                              } else {
                                                                return onboardMain3PersonalTranslationRecordList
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
                                                          'Current Location',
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
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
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
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              -1.0, -1.0),
                                                      child: RichText(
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
                                                                    if (onboardMain3PersonalTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Footer')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageSubtitle
                                                                            .en !=
                                                                        '') {
                                                                      return onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageSubtitle
                                                                          .en;
                                                                    } else if (onboardMain3PersonalTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Footer')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageSubtitle
                                                                            .en !=
                                                                        '') {
                                                                      return onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageSubtitle
                                                                          .en;
                                                                    } else {
                                                                      return onboardMain3PersonalTranslationRecordList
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
                                                                    if (onboardMain3PersonalTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Footer')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageSubtitle
                                                                            .ar !=
                                                                        '') {
                                                                      return onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageSubtitle
                                                                          .ar;
                                                                    } else if (onboardMain3PersonalTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Footer')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageSubtitle
                                                                            .ar !=
                                                                        '') {
                                                                      return onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageSubtitle
                                                                          .ar;
                                                                    } else {
                                                                      return onboardMain3PersonalTranslationRecordList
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
                                                                'Country ',
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodySmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                            TextSpan(
                                                              text: '',
                                                              style: TextStyle(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                fontSize: 12.0,
                                                              ),
                                                            )
                                                          ],
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodySmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                    FlutterFlowDropDown<String>(
                                                      controller: _model
                                                              .countryValueController ??=
                                                          FormFieldController<
                                                              String>(
                                                        _model.countryValue ??=
                                                            FFAppState()
                                                                .UserCreation
                                                                .userLocation
                                                                .countryName,
                                                      ),
                                                      options: FFAppState()
                                                          .UserCreation
                                                          .userLocation
                                                          .locationList
                                                          .countryList,
                                                      onChanged: (val) async {
                                                        safeSetState(() =>
                                                            _model.countryValue =
                                                                val);
                                                        _model.stateStatus =
                                                            'hide';
                                                        _model.cityStatus =
                                                            'hide';
                                                        FFAppState()
                                                            .updateUserCreationStruct(
                                                          (e) => e
                                                            ..updateUserLocation(
                                                              (e) => e
                                                                ..countryName =
                                                                    null
                                                                ..countryISO =
                                                                    null
                                                                ..stateName =
                                                                    null
                                                                ..stateISO =
                                                                    null
                                                                ..cityName =
                                                                    null
                                                                ..cityISO = null
                                                                ..updateLocationList(
                                                                  (e) => e
                                                                    ..stateList =
                                                                        []
                                                                    ..stateISOList =
                                                                        []
                                                                    ..cityList =
                                                                        []
                                                                    ..cityISOList =
                                                                        [],
                                                                ),
                                                            ),
                                                        );
                                                        _model.isoReturn2 =
                                                            await actions
                                                                .isoRetrun(
                                                          FFAppState()
                                                              .UserCreation
                                                              .userLocation
                                                              .locationList
                                                              .countryList
                                                              .toList(),
                                                          FFAppState()
                                                              .UserCreation
                                                              .userLocation
                                                              .locationList
                                                              .countryISOList
                                                              .toList(),
                                                          _model.countryValue,
                                                        );
                                                        FFAppState()
                                                            .updateUserCreationStruct(
                                                          (e) => e
                                                            ..updateUserLocation(
                                                              (e) => e
                                                                ..countryName =
                                                                    _model
                                                                        .countryValue
                                                                ..countryISO =
                                                                    _model
                                                                        .isoReturn2,
                                                            ),
                                                        );
                                                        _model.countryListResult1 =
                                                            await StateListCall
                                                                .call(
                                                          countryISO:
                                                              _model.isoReturn2,
                                                          url: isWeb
                                                              ? 'https://proxy.vizsoft.in/https://api.countrystatecity.in/'
                                                              : 'https://api.countrystatecity.in/',
                                                        );

                                                        if ((_model
                                                                .countryListResult1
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
                                                                          StateListCall.name(
                                                                        (_model.countryListResult1?.jsonBody ??
                                                                            ''),
                                                                      )!
                                                                              .toList()
                                                                      ..stateISOList =
                                                                          StateListCall.iso(
                                                                        (_model.countryListResult1?.jsonBody ??
                                                                            ''),
                                                                      )!
                                                                              .toList(),
                                                                  ),
                                                              ),
                                                          );
                                                        }
                                                        _model.stateStatus =
                                                            'show';
                                                        _model.cityStatus =
                                                            'hide';
                                                        safeSetState(() {});

                                                        safeSetState(() {});
                                                      },
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          1.0,
                                                      height: 50.0,
                                                      maxHeight: 250.0,
                                                      searchHintTextStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                      searchTextStyle:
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
                                                      textStyle:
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
                                                      hintText:
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                        'meqv0wba' /* Please select... */,
                                                      ),
                                                      searchHintText:
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                        'd8aeyzww' /* Search for a Country... */,
                                                      ),
                                                      icon: Icon(
                                                        Icons
                                                            .keyboard_arrow_down_rounded,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        size: 24.0,
                                                      ),
                                                      fillColor: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      elevation: 2.0,
                                                      borderColor:
                                                          Colors.transparent,
                                                      borderWidth: 2.0,
                                                      borderRadius: 8.0,
                                                      margin:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  16.0,
                                                                  4.0,
                                                                  16.0,
                                                                  4.0),
                                                      hidesUnderline: true,
                                                      isOverButton: true,
                                                      isSearchable: true,
                                                      isMultiSelect: false,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            if (_model.stateStatus == 'show')
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 16.0),
                                                child: Wrap(
                                                  spacing: 8.0,
                                                  runSpacing: 8.0,
                                                  alignment:
                                                      WrapAlignment.start,
                                                  crossAxisAlignment:
                                                      WrapCrossAlignment.start,
                                                  direction: Axis.horizontal,
                                                  runAlignment:
                                                      WrapAlignment.start,
                                                  verticalDirection:
                                                      VerticalDirection.down,
                                                  clipBehavior: Clip.none,
                                                  children: [
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              -1.0, -1.0),
                                                      child: RichText(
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
                                                                    if (onboardMain3PersonalTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Footer')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageDescription
                                                                            .en !=
                                                                        '') {
                                                                      return onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageDescription
                                                                          .en;
                                                                    } else if (onboardMain3PersonalTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Footer')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageDescription
                                                                            .en !=
                                                                        '') {
                                                                      return onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageDescription
                                                                          .en;
                                                                    } else {
                                                                      return onboardMain3PersonalTranslationRecordList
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
                                                                    if (onboardMain3PersonalTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Footer')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageDescription
                                                                            .ar !=
                                                                        '') {
                                                                      return onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageDescription
                                                                          .ar;
                                                                    } else if (onboardMain3PersonalTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Footer')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageDescription
                                                                            .ar !=
                                                                        '') {
                                                                      return onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageDescription
                                                                          .ar;
                                                                    } else {
                                                                      return onboardMain3PersonalTranslationRecordList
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
                                                                'Region ',
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodySmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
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
                                                                '8srvavgg' /*  * */,
                                                              ),
                                                              style: TextStyle(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                fontSize: 12.0,
                                                              ),
                                                            )
                                                          ],
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodySmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        border: Border.all(
                                                          color: _model.regionValue ==
                                                                      null ||
                                                                  _model.regionValue ==
                                                                      ''
                                                              ? FlutterFlowTheme
                                                                      .of(
                                                                          context)
                                                                  .error
                                                              : FlutterFlowTheme
                                                                      .of(context)
                                                                  .success,
                                                          width: 1.0,
                                                        ),
                                                      ),
                                                      child:
                                                          FlutterFlowDropDown<
                                                              String>(
                                                        controller: _model
                                                                .regionValueController ??=
                                                            FormFieldController<
                                                                String>(
                                                          _model.regionValue ??=
                                                              FFAppState()
                                                                  .UserCreation
                                                                  .userLocation
                                                                  .stateName,
                                                        ),
                                                        options: FFAppState()
                                                            .UserCreation
                                                            .userLocation
                                                            .locationList
                                                            .stateList,
                                                        onChanged: (val) async {
                                                          safeSetState(() =>
                                                              _model.regionValue =
                                                                  val);
                                                          _model.cityStatus =
                                                              'hide';
                                                          FFAppState()
                                                              .updateUserCreationStruct(
                                                            (e) => e
                                                              ..updateUserLocation(
                                                                (e) => e
                                                                  ..stateName =
                                                                      null
                                                                  ..stateISO =
                                                                      null
                                                                  ..cityName =
                                                                      null
                                                                  ..cityISO =
                                                                      null
                                                                  ..updateLocationList(
                                                                    (e) => e
                                                                      ..cityList =
                                                                          []
                                                                      ..cityISOList =
                                                                          [],
                                                                  ),
                                                              ),
                                                          );
                                                          _model.isoReturnState1 =
                                                              await actions
                                                                  .isoRetrun(
                                                            FFAppState()
                                                                .UserCreation
                                                                .userLocation
                                                                .locationList
                                                                .stateList
                                                                .toList(),
                                                            FFAppState()
                                                                .UserCreation
                                                                .userLocation
                                                                .locationList
                                                                .stateISOList
                                                                .toList(),
                                                            _model.regionValue,
                                                          );
                                                          FFAppState()
                                                              .updateUserCreationStruct(
                                                            (e) => e
                                                              ..updateUserLocation(
                                                                (e) => e
                                                                  ..stateName =
                                                                      _model
                                                                          .regionValue
                                                                  ..stateISO =
                                                                      _model
                                                                          .isoReturnState1,
                                                              ),
                                                          );
                                                          _model.cityListResult1 =
                                                              await CityListCall
                                                                  .call(
                                                            countryISO:
                                                                FFAppState()
                                                                    .UserCreation
                                                                    .userLocation
                                                                    .countryISO,
                                                            stateISO: _model
                                                                .isoReturnState1,
                                                            url: isWeb
                                                                ? 'https://proxy.vizsoft.in/https://api.countrystatecity.in/'
                                                                : 'https://api.countrystatecity.in/',
                                                          );

                                                          if ((_model
                                                                  .cityListResult1
                                                                  ?.succeeded ??
                                                              true)) {
                                                            FFAppState()
                                                                .updateUserCreationStruct(
                                                              (e) => e
                                                                ..updateUserLocation(
                                                                  (e) => e
                                                                    ..updateLocationList(
                                                                      (e) => e
                                                                        ..cityList =
                                                                            CityListCall.name(
                                                                          (_model.cityListResult1?.jsonBody ??
                                                                              ''),
                                                                        )!
                                                                                .toList(),
                                                                    ),
                                                                ),
                                                            );
                                                          }
                                                          _model.cityStatus =
                                                              'show';
                                                          safeSetState(() {});

                                                          safeSetState(() {});
                                                        },
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        height: 50.0,
                                                        maxHeight: 250.0,
                                                        searchHintTextStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                        searchTextStyle:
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
                                                        textStyle:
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
                                                        hintText:
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                          'gwioa9fm' /* Please select... */,
                                                        ),
                                                        searchHintText:
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                          '4gijrt97' /* Search for a Region... */,
                                                        ),
                                                        icon: Icon(
                                                          Icons
                                                              .keyboard_arrow_down_rounded,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          size: 24.0,
                                                        ),
                                                        fillColor: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                        elevation: 2.0,
                                                        borderColor:
                                                            Colors.transparent,
                                                        borderWidth: 0.0,
                                                        borderRadius: 8.0,
                                                        margin:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    16.0,
                                                                    4.0,
                                                                    16.0,
                                                                    4.0),
                                                        hidesUnderline: true,
                                                        isOverButton: true,
                                                        isSearchable: true,
                                                        isMultiSelect: false,
                                                        labelText: '',
                                                        labelTextStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            if (_model.cityStatus == 'show')
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 16.0),
                                                child: Wrap(
                                                  spacing: 8.0,
                                                  runSpacing: 8.0,
                                                  alignment:
                                                      WrapAlignment.start,
                                                  crossAxisAlignment:
                                                      WrapCrossAlignment.start,
                                                  direction: Axis.horizontal,
                                                  runAlignment:
                                                      WrapAlignment.start,
                                                  verticalDirection:
                                                      VerticalDirection.down,
                                                  clipBehavior: Clip.none,
                                                  children: [
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              -1.0, -1.0),
                                                      child: RichText(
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
                                                                    if (onboardMain3PersonalTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Footer')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .sectionTypeTitle
                                                                            .en !=
                                                                        '') {
                                                                      return onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionTypeTitle
                                                                          .en;
                                                                    } else if (onboardMain3PersonalTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Footer')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .sectionTypeTitle
                                                                            .en !=
                                                                        '') {
                                                                      return onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionTypeTitle
                                                                          .en;
                                                                    } else {
                                                                      return onboardMain3PersonalTranslationRecordList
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
                                                                    if (onboardMain3PersonalTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Footer')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .sectionTypeTitle
                                                                            .ar !=
                                                                        '') {
                                                                      return onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .sectionTypeTitle
                                                                          .ar;
                                                                    } else if (onboardMain3PersonalTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Footer')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .sectionTypeTitle
                                                                            .ar !=
                                                                        '') {
                                                                      return onboardMain3PersonalTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Footer')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .sectionTypeTitle
                                                                          .ar;
                                                                    } else {
                                                                      return onboardMain3PersonalTranslationRecordList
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
                                                                'City ',
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodySmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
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
                                                                '92mfcnhe' /*  * */,
                                                              ),
                                                              style: TextStyle(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                fontSize: 12.0,
                                                              ),
                                                            )
                                                          ],
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodySmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        border: Border.all(
                                                          color: _model.cityValue ==
                                                                      null ||
                                                                  _model.cityValue ==
                                                                      ''
                                                              ? FlutterFlowTheme
                                                                      .of(
                                                                          context)
                                                                  .error
                                                              : FlutterFlowTheme
                                                                      .of(context)
                                                                  .success,
                                                          width: 2.0,
                                                        ),
                                                      ),
                                                      child:
                                                          FlutterFlowDropDown<
                                                              String>(
                                                        controller: _model
                                                                .cityValueController ??=
                                                            FormFieldController<
                                                                String>(
                                                          _model.cityValue ??=
                                                              FFAppState()
                                                                  .UserCreation
                                                                  .userLocation
                                                                  .cityName,
                                                        ),
                                                        options: FFAppState()
                                                            .UserCreation
                                                            .userLocation
                                                            .locationList
                                                            .cityList,
                                                        onChanged: (val) async {
                                                          safeSetState(() =>
                                                              _model.cityValue =
                                                                  val);
                                                          FFAppState()
                                                              .updateUserCreationStruct(
                                                            (e) => e
                                                              ..updateUserLocation(
                                                                (e) => e
                                                                  ..cityName =
                                                                      _model
                                                                          .cityValue,
                                                              ),
                                                          );
                                                        },
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        height: 50.0,
                                                        maxHeight: 250.0,
                                                        searchHintTextStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                        searchTextStyle:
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
                                                        textStyle:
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
                                                        hintText: FFAppState()
                                                            .UserCreation
                                                            .userLocation
                                                            .locationList
                                                            .cityList
                                                            .firstOrNull,
                                                        searchHintText:
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                          'rwfvqkqk' /* Search for a City... */,
                                                        ),
                                                        icon: Icon(
                                                          Icons
                                                              .keyboard_arrow_down_rounded,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          size: 24.0,
                                                        ),
                                                        fillColor: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                        elevation: 2.0,
                                                        borderColor:
                                                            Colors.transparent,
                                                        borderWidth: 0.0,
                                                        borderRadius: 8.0,
                                                        margin:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    16.0,
                                                                    4.0,
                                                                    16.0,
                                                                    4.0),
                                                        hidesUnderline: true,
                                                        isOverButton: true,
                                                        isSearchable: true,
                                                        isMultiSelect: false,
                                                        labelText: '',
                                                        labelTextStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                          ],
                                        ),
                                        if (FFAppState()
                                                .UserCreation
                                                .langauges
                                                .length >
                                            0)
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 16.0),
                                            child: Wrap(
                                              spacing: 8.0,
                                              runSpacing: 8.0,
                                              alignment: WrapAlignment.start,
                                              crossAxisAlignment:
                                                  WrapCrossAlignment.start,
                                              direction: Axis.horizontal,
                                              runAlignment: WrapAlignment.start,
                                              verticalDirection:
                                                  VerticalDirection.down,
                                              clipBehavior: Clip.none,
                                              children: [
                                                Text(
                                                  valueOrDefault<String>(
                                                    FFLocalizations.of(context)
                                                        .getVariableText(
                                                      enText: () {
                                                        if (onboardMain3PersonalTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .sectionSubType
                                                                .en !=
                                                            '') {
                                                          return onboardMain3PersonalTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionSubType
                                                              .en;
                                                        } else if (onboardMain3PersonalTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .sectionSubType
                                                                .en !=
                                                            '') {
                                                          return onboardMain3PersonalTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionSubType
                                                              .en;
                                                        } else {
                                                          return onboardMain3PersonalTranslationRecordList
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
                                                        if (onboardMain3PersonalTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .sectionSubType
                                                                .ar !=
                                                            '') {
                                                          return onboardMain3PersonalTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionSubType
                                                              .ar;
                                                        } else if (onboardMain3PersonalTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .sectionSubType
                                                                .ar !=
                                                            '') {
                                                          return onboardMain3PersonalTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionSubType
                                                              .ar;
                                                        } else {
                                                          return onboardMain3PersonalTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContent
                                                              .sectionSubType;
                                                        }
                                                      }(),
                                                    ),
                                                    'Language',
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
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
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryBackground,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.all(16.0),
                                                    child: Builder(
                                                      builder: (context) {
                                                        final selectedLanguage =
                                                            FFAppState()
                                                                .UserCreation
                                                                .langauges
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
                                                              selectedLanguage
                                                                  .length,
                                                              (selectedLanguageIndex) {
                                                            final selectedLanguageItem =
                                                                selectedLanguage[
                                                                    selectedLanguageIndex];
                                                            return Stack(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      1.0, 0.0),
                                                              children: [
                                                                Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Text(
                                                                      valueOrDefault<
                                                                          String>(
                                                                        selectedLanguageItem
                                                                            .name,
                                                                        'English',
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
                                                                                FlutterFlowTheme.of(context).primaryText,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                    Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children:
                                                                          [
                                                                        FFButtonWidget(
                                                                          onPressed:
                                                                              () async {
                                                                            if (selectedLanguageItem.read ==
                                                                                true) {
                                                                              FFAppState().updateUserCreationStruct(
                                                                                (e) => e
                                                                                  ..updateLangauges(
                                                                                    (e) => ((e) => e..read = false)(e[selectedLanguageIndex]),
                                                                                  ),
                                                                              );
                                                                              safeSetState(() {});
                                                                            } else {
                                                                              FFAppState().updateUserCreationStruct(
                                                                                (e) => e
                                                                                  ..updateLangauges(
                                                                                    (e) => ((e) => e..read = true)(e[selectedLanguageIndex]),
                                                                                  ),
                                                                              );
                                                                              safeSetState(() {});
                                                                            }
                                                                          },
                                                                          text:
                                                                              valueOrDefault<String>(
                                                                            FFLocalizations.of(context).getVariableText(
                                                                              enText: () {
                                                                                if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.pageSubtitle.en != '') {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.pageSubtitle.en;
                                                                                } else if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.pageSubtitle.en != '') {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.pageSubtitle.en;
                                                                                } else {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContent.pageSubtitle;
                                                                                }
                                                                              }(),
                                                                              arText: () {
                                                                                if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.pageSubtitle.ar != '') {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.pageSubtitle.ar;
                                                                                } else if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.pageSubtitle.ar != '') {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.pageSubtitle.ar;
                                                                                } else {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContent.pageSubtitle;
                                                                                }
                                                                              }(),
                                                                            ),
                                                                            'Read',
                                                                          ),
                                                                          options:
                                                                              FFButtonOptions(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                12.0,
                                                                                0.0,
                                                                                12.0,
                                                                                0.0),
                                                                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                                0.0,
                                                                                0.0,
                                                                                0.0,
                                                                                0.0),
                                                                            color: selectedLanguageItem.read == true
                                                                                ? FlutterFlowTheme.of(context).primary
                                                                                : FlutterFlowTheme.of(context).alternate,
                                                                            textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                  ),
                                                                                  color: selectedLanguageItem.read == true ? FlutterFlowTheme.of(context).primaryBackground : FlutterFlowTheme.of(context).primaryText,
                                                                                  fontSize: 10.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                ),
                                                                            elevation:
                                                                                0.0,
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: Colors.transparent,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(100.0),
                                                                          ),
                                                                        ),
                                                                        FFButtonWidget(
                                                                          onPressed:
                                                                              () async {
                                                                            if (selectedLanguageItem.write ==
                                                                                true) {
                                                                              FFAppState().updateUserCreationStruct(
                                                                                (e) => e
                                                                                  ..updateLangauges(
                                                                                    (e) => ((e) => e..write = false)(e[selectedLanguageIndex]),
                                                                                  ),
                                                                              );
                                                                              safeSetState(() {});
                                                                            } else {
                                                                              FFAppState().updateUserCreationStruct(
                                                                                (e) => e
                                                                                  ..updateLangauges(
                                                                                    (e) => ((e) => e..write = true)(e[selectedLanguageIndex]),
                                                                                  ),
                                                                              );
                                                                              safeSetState(() {});
                                                                            }
                                                                          },
                                                                          text:
                                                                              valueOrDefault<String>(
                                                                            FFLocalizations.of(context).getVariableText(
                                                                              enText: () {
                                                                                if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.pageDescription.en != '') {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.pageDescription.en;
                                                                                } else if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.pageDescription.en != '') {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.pageDescription.en;
                                                                                } else {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContent.pageDescription;
                                                                                }
                                                                              }(),
                                                                              arText: () {
                                                                                if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.pageDescription.ar != '') {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.pageDescription.ar;
                                                                                } else if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.pageDescription.ar != '') {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.pageDescription.ar;
                                                                                } else {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContent.pageDescription;
                                                                                }
                                                                              }(),
                                                                            ),
                                                                            'Write',
                                                                          ),
                                                                          options:
                                                                              FFButtonOptions(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                12.0,
                                                                                0.0,
                                                                                12.0,
                                                                                0.0),
                                                                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                                0.0,
                                                                                0.0,
                                                                                0.0,
                                                                                0.0),
                                                                            color: selectedLanguageItem.write == true
                                                                                ? FlutterFlowTheme.of(context).primary
                                                                                : FlutterFlowTheme.of(context).alternate,
                                                                            textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                  ),
                                                                                  color: selectedLanguageItem.write == true ? FlutterFlowTheme.of(context).primaryBackground : FlutterFlowTheme.of(context).primaryText,
                                                                                  fontSize: 10.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                ),
                                                                            elevation:
                                                                                0.0,
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: Colors.transparent,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(100.0),
                                                                          ),
                                                                        ),
                                                                        FFButtonWidget(
                                                                          onPressed:
                                                                              () async {
                                                                            if (selectedLanguageItem.speak ==
                                                                                true) {
                                                                              FFAppState().updateUserCreationStruct(
                                                                                (e) => e
                                                                                  ..updateLangauges(
                                                                                    (e) => ((e) => e..speak = false)(e[selectedLanguageIndex]),
                                                                                  ),
                                                                              );
                                                                              safeSetState(() {});
                                                                            } else {
                                                                              FFAppState().updateUserCreationStruct(
                                                                                (e) => e
                                                                                  ..updateLangauges(
                                                                                    (e) => ((e) => e..speak = true)(e[selectedLanguageIndex]),
                                                                                  ),
                                                                              );
                                                                              safeSetState(() {});
                                                                            }
                                                                          },
                                                                          text:
                                                                              valueOrDefault<String>(
                                                                            FFLocalizations.of(context).getVariableText(
                                                                              enText: () {
                                                                                if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en != '') {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en;
                                                                                } else if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en != '') {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en;
                                                                                } else {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                                }
                                                                              }(),
                                                                              arText: () {
                                                                                if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar != '') {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar;
                                                                                } else if (onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar != '') {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar;
                                                                                } else {
                                                                                  return onboardMain3PersonalTranslationRecordList.where((e) => e.type == 'Extra').toList().firstOrNull?.translateContent.sectionTypeTitle;
                                                                                }
                                                                              }(),
                                                                            ),
                                                                            'Speak',
                                                                          ),
                                                                          options:
                                                                              FFButtonOptions(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                12.0,
                                                                                0.0,
                                                                                12.0,
                                                                                0.0),
                                                                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                                0.0,
                                                                                0.0,
                                                                                0.0,
                                                                                0.0),
                                                                            color: selectedLanguageItem.speak == true
                                                                                ? FlutterFlowTheme.of(context).primary
                                                                                : FlutterFlowTheme.of(context).alternate,
                                                                            textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                  ),
                                                                                  color: selectedLanguageItem.speak == true ? FlutterFlowTheme.of(context).primaryBackground : FlutterFlowTheme.of(context).primaryText,
                                                                                  fontSize: 10.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                ),
                                                                            elevation:
                                                                                0.0,
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: Colors.transparent,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(100.0),
                                                                          ),
                                                                        ),
                                                                      ].divide(SizedBox(
                                                                              width: 8.0)),
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      height:
                                                                          8.0)),
                                                                ),
                                                                InkWell(
                                                                  splashColor:
                                                                      Colors
                                                                          .transparent,
                                                                  focusColor: Colors
                                                                      .transparent,
                                                                  hoverColor: Colors
                                                                      .transparent,
                                                                  highlightColor:
                                                                      Colors
                                                                          .transparent,
                                                                  onTap:
                                                                      () async {
                                                                    FFAppState()
                                                                        .updateUserCreationStruct(
                                                                      (e) => e
                                                                        ..updateLangauges(
                                                                          (e) =>
                                                                              e.removeAt(selectedLanguageIndex),
                                                                        ),
                                                                    );
                                                                    safeSetState(
                                                                        () {});
                                                                    ScaffoldMessenger.of(
                                                                            context)
                                                                        .showSnackBar(
                                                                      SnackBar(
                                                                        content:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getVariableText(
                                                                            enText:
                                                                                'Deleted Successfully.',
                                                                            arText:
                                                                                'تم الحذف بنجاح.',
                                                                          ),
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .titleSmall
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                              ),
                                                                        ),
                                                                        duration:
                                                                            Duration(milliseconds: 4000),
                                                                        backgroundColor:
                                                                            FlutterFlowTheme.of(context).primary,
                                                                      ),
                                                                    );
                                                                  },
                                                                  child: Icon(
                                                                    FFIcons
                                                                        .kvector15,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .error,
                                                                    size: 18.0,
                                                                  ),
                                                                ),
                                                              ],
                                                            );
                                                          }),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        if (FFAppState()
                                                .UserCreation
                                                .skills
                                                .length >
                                            0)
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 16.0),
                                            child: Wrap(
                                              spacing: 8.0,
                                              runSpacing: 8.0,
                                              alignment: WrapAlignment.start,
                                              crossAxisAlignment:
                                                  WrapCrossAlignment.start,
                                              direction: Axis.horizontal,
                                              runAlignment: WrapAlignment.start,
                                              verticalDirection:
                                                  VerticalDirection.down,
                                              clipBehavior: Clip.none,
                                              children: [
                                                Text(
                                                  valueOrDefault<String>(
                                                    FFLocalizations.of(context)
                                                        .getVariableText(
                                                      enText: () {
                                                        if (onboardMain3PersonalTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Extra')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .sectionSubType
                                                                .en !=
                                                            '') {
                                                          return onboardMain3PersonalTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Extra')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionSubType
                                                              .en;
                                                        } else if (onboardMain3PersonalTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Extra')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .sectionSubType
                                                                .en !=
                                                            '') {
                                                          return onboardMain3PersonalTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Extra')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionSubType
                                                              .en;
                                                        } else {
                                                          return onboardMain3PersonalTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Extra')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContent
                                                              .sectionSubType;
                                                        }
                                                      }(),
                                                      arText: () {
                                                        if (onboardMain3PersonalTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Extra')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .sectionSubType
                                                                .ar !=
                                                            '') {
                                                          return onboardMain3PersonalTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Extra')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionSubType
                                                              .ar;
                                                        } else if (onboardMain3PersonalTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Extra')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .sectionSubType
                                                                .ar !=
                                                            '') {
                                                          return onboardMain3PersonalTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Extra')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionSubType
                                                              .ar;
                                                        } else {
                                                          return onboardMain3PersonalTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Extra')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContent
                                                              .sectionSubType;
                                                        }
                                                      }(),
                                                    ),
                                                    'Skills',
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
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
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
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryBackground,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.all(16.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Builder(
                                                          builder: (context) {
                                                            final skillList =
                                                                FFAppState()
                                                                    .UserCreation
                                                                    .skills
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
                                                              direction: Axis
                                                                  .horizontal,
                                                              runAlignment:
                                                                  WrapAlignment
                                                                      .start,
                                                              verticalDirection:
                                                                  VerticalDirection
                                                                      .down,
                                                              clipBehavior:
                                                                  Clip.none,
                                                              children: List.generate(
                                                                  skillList
                                                                      .length,
                                                                  (skillListIndex) {
                                                                final skillListItem =
                                                                    skillList[
                                                                        skillListIndex];
                                                                return Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        skillListItem
                                                                            .name,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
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
                                                                        FFAppState()
                                                                            .updateUserCreationStruct(
                                                                          (e) => e
                                                                            ..updateSkills(
                                                                              (e) => e.removeAt(skillListIndex),
                                                                            ),
                                                                        );
                                                                        safeSetState(
                                                                            () {});
                                                                        ScaffoldMessenger.of(context)
                                                                            .showSnackBar(
                                                                          SnackBar(
                                                                            content:
                                                                                Text(
                                                                              FFLocalizations.of(context).getVariableText(
                                                                                enText: 'Deleted Successfully.',
                                                                                arText: 'تم الحذف بنجاح.',
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                    ),
                                                                                    color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                  ),
                                                                            ),
                                                                            duration:
                                                                                Duration(milliseconds: 4000),
                                                                            backgroundColor:
                                                                                FlutterFlowTheme.of(context).primary,
                                                                          ),
                                                                        );
                                                                      },
                                                                      child:
                                                                          Icon(
                                                                        FFIcons
                                                                            .kvector15,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .error,
                                                                        size:
                                                                            18.0,
                                                                      ),
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      width:
                                                                          16.0)),
                                                                );
                                                              }),
                                                            );
                                                          },
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 16.0)),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        if (responsiveVisibility(
                                          context: context,
                                          phone: false,
                                          tablet: false,
                                          tabletLandscape: false,
                                          desktop: false,
                                        ))
                                          Wrap(
                                            spacing: 8.0,
                                            runSpacing: 8.0,
                                            alignment: WrapAlignment.start,
                                            crossAxisAlignment:
                                                WrapCrossAlignment.start,
                                            direction: Axis.horizontal,
                                            runAlignment: WrapAlignment.start,
                                            verticalDirection:
                                                VerticalDirection.down,
                                            clipBehavior: Clip.none,
                                            children: [
                                              Text(
                                                FFLocalizations.of(context)
                                                    .getText(
                                                  'sntvmbbk' /* Preferred Location */,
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
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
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
                                              if (FFAppState()
                                                      .UserCreation
                                                      .userPreferenceList
                                                      .length >
                                                  0)
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryBackground,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.all(16.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Builder(
                                                          builder: (context) {
                                                            final preferList =
                                                                FFAppState()
                                                                    .UserCreation
                                                                    .userPreferenceList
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
                                                              direction: Axis
                                                                  .horizontal,
                                                              runAlignment:
                                                                  WrapAlignment
                                                                      .start,
                                                              verticalDirection:
                                                                  VerticalDirection
                                                                      .down,
                                                              clipBehavior:
                                                                  Clip.none,
                                                              children: List.generate(
                                                                  preferList
                                                                      .length,
                                                                  (preferListIndex) {
                                                                final preferListItem =
                                                                    preferList[
                                                                        preferListIndex];
                                                                return Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        '${preferListItem.countryName} -> ${preferListItem.stateName}',
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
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
                                                                        FFAppState()
                                                                            .updateUserCreationStruct(
                                                                          (e) => e
                                                                            ..updateUserPreferenceList(
                                                                              (e) => e.removeAt(preferListIndex),
                                                                            ),
                                                                        );
                                                                        safeSetState(
                                                                            () {});
                                                                        ScaffoldMessenger.of(context)
                                                                            .showSnackBar(
                                                                          SnackBar(
                                                                            content:
                                                                                Text(
                                                                              FFLocalizations.of(context).getVariableText(
                                                                                enText: 'Deleted Successfully.',
                                                                                arText: 'تم الحذف بنجاح.',
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                    ),
                                                                                    color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                                                                                  ),
                                                                            ),
                                                                            duration:
                                                                                Duration(milliseconds: 4000),
                                                                            backgroundColor:
                                                                                FlutterFlowTheme.of(context).primary,
                                                                          ),
                                                                        );
                                                                      },
                                                                      child:
                                                                          Icon(
                                                                        FFIcons
                                                                            .kvector15,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .error,
                                                                        size:
                                                                            18.0,
                                                                      ),
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      width:
                                                                          16.0)),
                                                                );
                                                              }),
                                                            );
                                                          },
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 16.0)),
                                                    ),
                                                  ),
                                                ),
                                              if (_model.preCountryStatus ==
                                                  'show')
                                                Wrap(
                                                  spacing: 8.0,
                                                  runSpacing: 8.0,
                                                  alignment:
                                                      WrapAlignment.start,
                                                  crossAxisAlignment:
                                                      WrapCrossAlignment.start,
                                                  direction: Axis.horizontal,
                                                  runAlignment:
                                                      WrapAlignment.start,
                                                  verticalDirection:
                                                      VerticalDirection.down,
                                                  clipBehavior: Clip.none,
                                                  children: [
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              -1.0, -1.0),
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
                                                                'nzdkceon' /* Country */,
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodySmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                            TextSpan(
                                                              text: '',
                                                              style: TextStyle(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                fontSize: 12.0,
                                                              ),
                                                            )
                                                          ],
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodySmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                    FlutterFlowDropDown<String>(
                                                      controller: _model
                                                              .countryDropdownValueController ??=
                                                          FormFieldController<
                                                              String>(
                                                        _model.countryDropdownValue ??=
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                          '0y0nl3qm' /* Kuwait */,
                                                        ),
                                                      ),
                                                      options: FFAppState()
                                                          .Locationlist
                                                          .countryList,
                                                      onChanged: (val) async {
                                                        safeSetState(() => _model
                                                                .countryDropdownValue =
                                                            val);
                                                        _model.preStateStatus =
                                                            'hide';
                                                        _model.isoReturnCountry1 =
                                                            await actions
                                                                .isoRetrun(
                                                          FFAppState()
                                                              .Locationlist
                                                              .countryList
                                                              .toList(),
                                                          FFAppState()
                                                              .Locationlist
                                                              .countryISOList
                                                              .toList(),
                                                          valueOrDefault<
                                                              String>(
                                                            _model
                                                                .countryDropdownValue,
                                                            'Kuwait',
                                                          ),
                                                        );
                                                        _model.stateListResult1 =
                                                            await StateListCall
                                                                .call(
                                                          countryISO: _model
                                                              .isoReturnCountry1,
                                                          url: isWeb
                                                              ? 'https://proxy.vizsoft.in/https://api.countrystatecity.in/'
                                                              : 'https://api.countrystatecity.in/',
                                                        );

                                                        if ((_model
                                                                .stateListResult1
                                                                ?.succeeded ??
                                                            true)) {
                                                          FFAppState()
                                                              .updateLocationlistStruct(
                                                            (e) => e
                                                              ..stateList =
                                                                  StateListCall
                                                                          .name(
                                                                (_model.stateListResult1
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              )!
                                                                      .toList()
                                                              ..stateISOList =
                                                                  StateListCall
                                                                          .iso(
                                                                (_model.stateListResult1
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              )!
                                                                      .toList(),
                                                          );
                                                        }
                                                        _model.preStateStatus =
                                                            'show';
                                                        safeSetState(() {});

                                                        safeSetState(() {});
                                                      },
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          1.0,
                                                      height: 50.0,
                                                      searchHintTextStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                      searchTextStyle:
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
                                                      textStyle:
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
                                                                lineHeight: 1.0,
                                                              ),
                                                      hintText:
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                        '1xmll1d0' /* Please select.. */,
                                                      ),
                                                      searchHintText:
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                        'c8bq2pyh' /* Search for an item... */,
                                                      ),
                                                      icon: Icon(
                                                        Icons
                                                            .keyboard_arrow_down_rounded,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        size: 24.0,
                                                      ),
                                                      fillColor: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      elevation: 2.0,
                                                      borderColor:
                                                          Colors.transparent,
                                                      borderWidth: 0.0,
                                                      borderRadius: 8.0,
                                                      margin:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  16.0,
                                                                  0.0,
                                                                  16.0,
                                                                  4.0),
                                                      hidesUnderline: true,
                                                      isOverButton: true,
                                                      isSearchable: true,
                                                      isMultiSelect: false,
                                                    ),
                                                  ],
                                                ),
                                              if (_model.preStateStatus ==
                                                  'show')
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 0.0, 0.0, 8.0),
                                                  child: Wrap(
                                                    spacing: 16.0,
                                                    runSpacing: 8.0,
                                                    alignment:
                                                        WrapAlignment.start,
                                                    crossAxisAlignment:
                                                        WrapCrossAlignment
                                                            .start,
                                                    direction: Axis.horizontal,
                                                    runAlignment:
                                                        WrapAlignment.start,
                                                    verticalDirection:
                                                        VerticalDirection.down,
                                                    clipBehavior: Clip.none,
                                                    children: [
                                                      Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                -1.0, -1.0),
                                                        child: RichText(
                                                          textScaler:
                                                              MediaQuery.of(
                                                                      context)
                                                                  .textScaler,
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                                  '6536oef0' /* Region */,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodySmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodySmall
                                                                          .fontStyle,
                                                                    ),
                                                              ),
                                                              TextSpan(
                                                                text: FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                                  'a9fohlaj' /*  * */,
                                                                ),
                                                                style:
                                                                    TextStyle(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .error,
                                                                  fontSize:
                                                                      12.0,
                                                                ),
                                                              )
                                                            ],
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodySmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                      FlutterFlowDropDown<
                                                          String>(
                                                        controller: _model
                                                                .regionDropdownValueController ??=
                                                            FormFieldController<
                                                                String>(
                                                          _model.regionDropdownValue ??=
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getText(
                                                            'yuqxtf6g' /* Kuwait */,
                                                          ),
                                                        ),
                                                        options: FFAppState()
                                                            .Locationlist
                                                            .stateList,
                                                        onChanged: (val) =>
                                                            safeSetState(() =>
                                                                _model.regionDropdownValue =
                                                                    val),
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        height: 50.0,
                                                        searchHintTextStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                        searchTextStyle:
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
                                                        textStyle:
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
                                                                  lineHeight:
                                                                      1.0,
                                                                ),
                                                        hintText:
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                          'i4wdv3q9' /* Please select.. */,
                                                        ),
                                                        searchHintText:
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                          '4lvm4yin' /* Search for an item... */,
                                                        ),
                                                        icon: Icon(
                                                          Icons
                                                              .keyboard_arrow_down_rounded,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          size: 24.0,
                                                        ),
                                                        fillColor: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                        elevation: 2.0,
                                                        borderColor:
                                                            Colors.transparent,
                                                        borderWidth: 2.0,
                                                        borderRadius: 8.0,
                                                        margin:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    16.0,
                                                                    0.0,
                                                                    16.0,
                                                                    4.0),
                                                        hidesUnderline: true,
                                                        isOverButton: true,
                                                        isSearchable: true,
                                                        isMultiSelect: false,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              if (FFAppState()
                                                      .UserCreation
                                                      .userPreferenceList
                                                      .length <
                                                  4)
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: FFButtonWidget(
                                                    onPressed: () async {
                                                      _model.count = FFAppState()
                                                          .UserCreation
                                                          .userPreferenceList
                                                          .length;
                                                      while (
                                                          _model.count! > 0) {
                                                        if (FFAppState()
                                                                .UserCreation
                                                                .userPreferenceList
                                                                .where((e) =>
                                                                    e.stateName ==
                                                                    _model
                                                                        .regionDropdownValue)
                                                                .toList()
                                                                .length >
                                                            0) {
                                                          return;
                                                        }
                                                        _model.count =
                                                            (_model.count!) - 1;
                                                      }
                                                      if (FFAppState()
                                                              .UserCreation
                                                              .userPreferenceList
                                                              .length >
                                                          4) {
                                                        await showDialog(
                                                          context: context,
                                                          builder:
                                                              (alertDialogContext) {
                                                            return WebViewAware(
                                                              child:
                                                                  AlertDialog(
                                                                content: Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getVariableText(
                                                                  enText:
                                                                      'You can add 3 Preference locations only..',
                                                                  arText:
                                                                      'يمكنك إضافة 3 مواقع مفضلة فقط..',
                                                                )),
                                                                actions: [
                                                                  TextButton(
                                                                    onPressed: () =>
                                                                        Navigator.pop(
                                                                            alertDialogContext),
                                                                    child: Text(
                                                                        FFLocalizations.of(context)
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
                                                        return;
                                                      } else {
                                                        FFAppState()
                                                            .updateUserCreationStruct(
                                                          (e) => e
                                                            ..updateUserPreferenceList(
                                                              (e) => e.add(
                                                                  UserLocationsStruct(
                                                                countryName: _model
                                                                    .countryDropdownValue,
                                                                stateName: _model
                                                                    .regionDropdownValue,
                                                              )),
                                                            ),
                                                        );
                                                        FFAppState()
                                                            .update(() {});
                                                        safeSetState(() {
                                                          _model
                                                              .regionDropdownValueController
                                                              ?.reset();
                                                          _model.regionDropdownValue =
                                                              null;
                                                        });

                                                        context.goNamed(
                                                            OnboardMain3PersonalWidget
                                                                .routeName);

                                                        return;
                                                      }
                                                    },
                                                    text: FFLocalizations.of(
                                                            context)
                                                        .getText(
                                                      'tsr5no8d' /* Add */,
                                                    ),
                                                    icon: Icon(
                                                      Icons.add,
                                                      size: 15.0,
                                                    ),
                                                    options: FFButtonOptions(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          1.0,
                                                      height: 50.0,
                                                      padding:
                                                          EdgeInsetsDirectional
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
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondary,
                                                      textStyle:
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
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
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
                                                      elevation: 0.0,
                                                      borderSide: BorderSide(
                                                        color:
                                                            Colors.transparent,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                  ),
                                                ),
                                            ],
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
                                                  1.0, 0.0),
                                              end:
                                                  AlignmentDirectional(-1.0, 0),
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: FFButtonWidget(
                                            onPressed: () async {
                                              if (_model.formKey.currentState ==
                                                      null ||
                                                  !_model.formKey.currentState!
                                                      .validate()) {
                                                return;
                                              }
                                              if (_model.prefixValue == null) {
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
                                                              'Please select Prefix',
                                                          arText:
                                                              'يرجى تحديد بادئة',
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
                                                return;
                                              }
                                              if (_model.datePicked == null) {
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
                                                              'Please select DOB',
                                                          arText:
                                                              'الرجاء تحديد تاريخ الميلاد',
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
                                                return;
                                              }
                                              if (_model.genderValue == null) {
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
                                                              'Please select Gender',
                                                          arText:
                                                              'الرجاء تحديد الجنس',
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
                                                return;
                                              }
                                              if (_model.martialstatusValue ==
                                                  null) {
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
                                                              'Please select Marital Status',
                                                          arText:
                                                              'الرجاء تحديد الحالة الاجتماعية',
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
                                                return;
                                              }
                                              if (_model.nationalityValue ==
                                                  null) {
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
                                                              'Please select nationality',
                                                          arText:
                                                              'الرجاء تحديد الجنسية',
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
                                                return;
                                              }
                                              if (_model.regionValue == null) {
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
                                                              'Please select Region.',
                                                          arText:
                                                              'الرجاء تحديد المنطقة.',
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
                                                return;
                                              }
                                              if (_model.cityValue == null) {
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
                                                              'Please select Region and City',
                                                          arText:
                                                              'الرجاء تحديد المنطقة والمدينة',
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
                                                return;
                                              }
                                              if (_model.prefixValue == '') {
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
                                                              'Please select \"Prefix\".',
                                                          arText:
                                                              'الرجاء تحديد \"البادئة\".',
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
                                                              arText: 'تمام',
                                                            )),
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  },
                                                );
                                                return;
                                              } else {
                                                if (_model.genderValue == '') {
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
                                                                'Please select \"Gender\".',
                                                            arText:
                                                                'الرجاء تحديد \"الجنس\".',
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
                                                                arText: 'تمام',
                                                              )),
                                                            ),
                                                          ],
                                                        ),
                                                      );
                                                    },
                                                  );
                                                  return;
                                                } else {
                                                  if (_model
                                                          .martialstatusValue ==
                                                      '') {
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
                                                                  'Please select \"Marital Status\".',
                                                              arText:
                                                                  'الرجاء تحديد \"الحالة الاجتماعية\".',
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
                                                                  arText:
                                                                      'تمام',
                                                                )),
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      },
                                                    );
                                                    return;
                                                  } else {
                                                    if (_model
                                                            .nationalityValue ==
                                                        '') {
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
                                                                    'Please select \"Nationality\".',
                                                                arText:
                                                                    'الرجاء اختيار \"الجنسية\".',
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
                                                                        'تمام',
                                                                  )),
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        },
                                                      );
                                                      return;
                                                    }
                                                  }
                                                }
                                              }

                                              FFAppState()
                                                  .updateUserCreationStruct(
                                                (e) => e
                                                  ..personal = PersonalStruct(
                                                    fullName: _model
                                                        .fullnameTextController
                                                        .text,
                                                    dateofBirth:
                                                        _model.datePicked,
                                                    gender: _model.genderValue,
                                                    namePrefix:
                                                        _model.prefixValue,
                                                    marriedStatus: _model
                                                        .martialstatusValue,
                                                    age: functions.calculateAge(
                                                        _model.datePicked!),
                                                    bio: _model
                                                        .textController5.text,
                                                    email: _model
                                                        .emailTextController
                                                        .text,
                                                    linkedIn: _model
                                                        .linkedInTextController
                                                        .text,
                                                    nationality:
                                                        _model.nationalityValue,
                                                  ),
                                              );
                                              if (loggedIn == true) {
                                                await currentUserReference!
                                                    .update({
                                                  ...createUsersRecordData(
                                                    personal:
                                                        updatePersonalStruct(
                                                      PersonalStruct(
                                                        fullName: _model
                                                            .fullnameTextController
                                                            .text,
                                                        dateofBirth:
                                                            _model.datePicked,
                                                        gender:
                                                            _model.genderValue,
                                                        namePrefix:
                                                            _model.prefixValue,
                                                        marriedStatus: _model
                                                            .martialstatusValue,
                                                        age: functions
                                                            .calculateAge(_model
                                                                .datePicked!),
                                                        bio: _model
                                                            .textController5
                                                            .text,
                                                        linkedIn: _model
                                                            .linkedInTextController
                                                            .text,
                                                        email: _model
                                                            .emailTextController
                                                            .text,
                                                        nationality: _model
                                                            .nationalityValue,
                                                      ),
                                                      clearUnsetFields: false,
                                                    ),
                                                    userCurrentInfo:
                                                        updateUserLocationsStruct(
                                                      UserLocationsStruct(
                                                        countryName:
                                                            _model.countryValue,
                                                        stateName:
                                                            _model.regionValue,
                                                        cityName:
                                                            _model.cityValue,
                                                      ),
                                                      clearUnsetFields: false,
                                                    ),
                                                    displayName: _model
                                                        .fullnameTextController
                                                        .text,
                                                    phoneNumber: _model
                                                        .phoneTextController
                                                        .text,
                                                  ),
                                                  ...mapToFirestore(
                                                    {
                                                      'Skills':
                                                          getSkillsListFirestoreData(
                                                        FFAppState()
                                                            .UserCreation
                                                            .skills,
                                                      ),
                                                      'Langauge':
                                                          getLanguageListFirestoreData(
                                                        FFAppState()
                                                            .UserCreation
                                                            .langauges,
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
                                              }

                                              context.pushNamed(
                                                OnboardMain4EducationWidget
                                                    .routeName,
                                                extra: <String, dynamic>{
                                                  '__transition_info__':
                                                      TransitionInfo(
                                                    hasTransition: true,
                                                    transitionType:
                                                        PageTransitionType.fade,
                                                    duration: Duration(
                                                        milliseconds: 0),
                                                  ),
                                                },
                                              );
                                            },
                                            text: valueOrDefault<String>(
                                              FFLocalizations.of(context)
                                                  .getVariableText(
                                                enText: () {
                                                  if (onboardMain3PersonalTranslationRecordList
                                                          .where((e) =>
                                                              e.type == 'Extra')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageTitle
                                                          .en !=
                                                      '') {
                                                    return onboardMain3PersonalTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Extra')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageTitle
                                                        .en;
                                                  } else if (onboardMain3PersonalTranslationRecordList
                                                          .where((e) =>
                                                              e.type == 'Extra')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageTitle
                                                          .en !=
                                                      '') {
                                                    return onboardMain3PersonalTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Extra')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageTitle
                                                        .en;
                                                  } else {
                                                    return onboardMain3PersonalTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Extra')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContent
                                                        .pageTitle;
                                                  }
                                                }(),
                                                arText: () {
                                                  if (onboardMain3PersonalTranslationRecordList
                                                          .where((e) =>
                                                              e.type == 'Extra')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageTitle
                                                          .ar !=
                                                      '') {
                                                    return onboardMain3PersonalTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Extra')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentCustom
                                                        .pageTitle
                                                        .ar;
                                                  } else if (onboardMain3PersonalTranslationRecordList
                                                          .where((e) =>
                                                              e.type == 'Extra')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageTitle
                                                          .ar !=
                                                      '') {
                                                    return onboardMain3PersonalTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Extra')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContentAuto
                                                        .pageTitle
                                                        .ar;
                                                  } else {
                                                    return onboardMain3PersonalTranslationRecordList
                                                        .where((e) =>
                                                            e.type == 'Extra')
                                                        .toList()
                                                        .firstOrNull
                                                        ?.translateContent
                                                        .pageTitle;
                                                  }
                                                }(),
                                              ),
                                              'Next',
                                            ),
                                            options: FFButtonOptions(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              height: 50.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: Color(0x00202178),
                                              textStyle: FlutterFlowTheme.of(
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
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryBackground,
                                                    fontSize: 16.0,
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
                                      ].divide(SizedBox(height: 16.0)),
                                    ),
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
