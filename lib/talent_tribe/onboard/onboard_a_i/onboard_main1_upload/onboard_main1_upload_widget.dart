import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/gemini/gemini.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import '/talent_tribe/components/confirmation_popup/confirmation_popup_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'onboard_main1_upload_model.dart';
export 'onboard_main1_upload_model.dart';

class OnboardMain1UploadWidget extends StatefulWidget {
  const OnboardMain1UploadWidget({
    super.key,
    String? navigation,
  }) : this.navigation = navigation ?? 'default';

  final String navigation;

  static String routeName = 'Onboard-Main1_Upload';
  static String routePath = '/onoard-upload-resume';

  @override
  State<OnboardMain1UploadWidget> createState() =>
      _OnboardMain1UploadWidgetState();
}

class _OnboardMain1UploadWidgetState extends State<OnboardMain1UploadWidget> {
  late OnboardMain1UploadModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OnboardMain1UploadModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (FFAppState().UserCreation.uploadResumePDFInfo == '') {
        _model.uploadstatus = 'hide';
        safeSetState(() {});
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
          isEqualTo: 'onboardupload',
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
        List<TranslationRecord> onboardMain1UploadTranslationRecordList =
            snapshot.data!;

        return Title(
            title: 'Onboard-Main1_Upload',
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
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                if (widget.navigation == 'profile')
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      FFAppState().UserCreation =
                                          FFAppState().backupUserCreation;
                                      safeSetState(() {});

                                      context.goNamed(ProfileWidget.routeName);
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
                                          if (onboardMain1UploadTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageTitle
                                                  .en !=
                                              '') {
                                            return onboardMain1UploadTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageTitle
                                                .en;
                                          } else if (onboardMain1UploadTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageTitle
                                                  .en !=
                                              '') {
                                            return onboardMain1UploadTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageTitle
                                                .en;
                                          } else {
                                            return onboardMain1UploadTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageTitle;
                                          }
                                        }(),
                                        arText: () {
                                          if (onboardMain1UploadTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentCustom
                                                  .pageTitle
                                                  .ar !=
                                              '') {
                                            return onboardMain1UploadTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentCustom
                                                .pageTitle
                                                .ar;
                                          } else if (onboardMain1UploadTranslationRecordList
                                                  .where(
                                                      (e) => e.type == 'Header')
                                                  .toList()
                                                  .firstOrNull
                                                  ?.translateContentAuto
                                                  .pageTitle
                                                  .ar !=
                                              '') {
                                            return onboardMain1UploadTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContentAuto
                                                .pageTitle
                                                .ar;
                                          } else {
                                            return onboardMain1UploadTranslationRecordList
                                                .where(
                                                    (e) => e.type == 'Header')
                                                .toList()
                                                .firstOrNull
                                                ?.translateContent
                                                .pageTitle;
                                          }
                                        }(),
                                      ),
                                      'Upload Your Resume',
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
                          child: Stack(
                            children: [
                              Form(
                                key: _model.formKey,
                                autovalidateMode: AutovalidateMode.disabled,
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding:
                                          EdgeInsets.all(valueOrDefault<double>(
                                        MediaQuery.sizeOf(context).width <
                                                kBreakpointMedium
                                            ? 16.0
                                            : 24.0,
                                        24.0,
                                      )),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              if (_model.uploadstatus == 'hide')
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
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
                                                      final selectedFiles =
                                                          await selectFiles(
                                                        allowedExtensions: [
                                                          'pdf'
                                                        ],
                                                        multiFile: false,
                                                      );
                                                      if (selectedFiles !=
                                                          null) {
                                                        safeSetState(() => _model
                                                                .isDataUploading_userCreationTimePDFfile1 =
                                                            true);
                                                        var selectedUploadedFiles =
                                                            <FFUploadedFile>[];

                                                        try {
                                                          selectedUploadedFiles =
                                                              selectedFiles
                                                                  .map((m) =>
                                                                      FFUploadedFile(
                                                                        name: m
                                                                            .storagePath
                                                                            .split('/')
                                                                            .last,
                                                                        bytes: m
                                                                            .bytes,
                                                                        originalFilename:
                                                                            m.originalFilename,
                                                                      ))
                                                                  .toList();
                                                        } finally {
                                                          _model.isDataUploading_userCreationTimePDFfile1 =
                                                              false;
                                                        }
                                                        if (selectedUploadedFiles
                                                                .length ==
                                                            selectedFiles
                                                                .length) {
                                                          safeSetState(() {
                                                            _model.uploadedLocalFile_userCreationTimePDFfile1 =
                                                                selectedUploadedFiles
                                                                    .first;
                                                          });
                                                        } else {
                                                          safeSetState(() {});
                                                          return;
                                                        }
                                                      }

                                                      if ((_model
                                                                  .uploadedLocalFile_userCreationTimePDFfile1
                                                                  .bytes
                                                                  ?.isNotEmpty ??
                                                              false)) {
                                                        _model.uploadstatus =
                                                            'uploading';
                                                        _model.message =
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getVariableText(
                                                          enText:
                                                              'Your file is being uploaded...',
                                                          arText:
                                                              'جاري تحميل ملفك ',
                                                        );
                                                        safeSetState(() {});
                                                        _model.userCreationTimePDFtoIMG =
                                                            await PDFtoImgConverterNewCall
                                                                .call(
                                                          file: _model
                                                              .uploadedLocalFile_userCreationTimePDFfile1,
                                                        );

                                                        _shouldSetState = true;
                                                        if ((_model
                                                                .userCreationTimePDFtoIMG
                                                                ?.succeeded ??
                                                            true)) {
                                                          _model.uploadstatus =
                                                              'show';
                                                          _model.message = '';
                                                          await geminiTextFromImage(
                                                            context,
                                                            'Analyze the content of the image, detect common elements of resumes (e.g., name, contact information, work experience, education, skills, etc.). If the image does not contain a resume or CV then return the output in Json format:{\"response\": \"Not resume\"}. If its resume or CV return the output in Json format:{\"response\": \"Resume\"}. Make sure it is not Cover letter if it is Cover Letter return the output in Json format:{\"response\": \"Not resume\"}.',
                                                            imageNetworkUrl:
                                                                getJsonField(
                                                              (_model.userCreationTimePDFtoIMG
                                                                      ?.jsonBody ??
                                                                  ''),
                                                              r'''$.public_link''',
                                                            ).toString(),
                                                          ).then(
                                                              (generatedText) {
                                                            safeSetState(() =>
                                                                _model.result =
                                                                    generatedText);
                                                          });

                                                          _shouldSetState =
                                                              true;
                                                          _model.usercreationJsonResult1 =
                                                              await actions
                                                                  .result(
                                                            _model.result,
                                                          );
                                                          _shouldSetState =
                                                              true;
                                                          _model.aiResponse =
                                                              getJsonField(
                                                            _model
                                                                .usercreationJsonResult1,
                                                            r'''$.response''',
                                                          ).toString();
                                                          if (_model
                                                                  .aiResponse !=
                                                              'Resume') {
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .showSnackBar(
                                                              SnackBar(
                                                                content: Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getVariableText(
                                                                    enText:
                                                                        'Uploaded file is not Resume or CV...',
                                                                    arText:
                                                                        'الملف الذي تم تحميله ليس سيرة ذاتية أو سيرة ذاتية...',
                                                                  ),
                                                                  style:
                                                                      TextStyle(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                  ),
                                                                ),
                                                                duration: Duration(
                                                                    milliseconds:
                                                                        4000),
                                                                backgroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primary,
                                                              ),
                                                            );
                                                            _model.uploadstatus =
                                                                'hide';
                                                            _model.message =
                                                                '     ';
                                                            _model.aiResponse =
                                                                null;
                                                            safeSetState(() {});
                                                            if (_shouldSetState)
                                                              safeSetState(
                                                                  () {});
                                                            return;
                                                          }
                                                          FFAppState()
                                                              .updateUserCreationStruct(
                                                            (e) => e
                                                              ..uploadResumePDFInfo =
                                                                  getJsonField(
                                                                (_model.userCreationTimePDFtoIMG
                                                                        ?.jsonBody ??
                                                                    ''),
                                                                r'''$.public_link''',
                                                              ).toString()
                                                              ..uploadResumePDFtime =
                                                                  getCurrentTimestamp
                                                              ..uploadResumeOriginalUrl =
                                                                  getJsonField(
                                                                (_model.userCreationTimePDFtoIMG
                                                                        ?.jsonBody ??
                                                                    ''),
                                                                r'''$.original_file_link''',
                                                              ).toString(),
                                                          );
                                                          safeSetState(() {});
                                                          await Future.delayed(
                                                            Duration(
                                                              milliseconds:
                                                                  2000,
                                                            ),
                                                          );
                                                          if ((loggedIn ==
                                                                  true) &&
                                                              (widget.navigation ==
                                                                  'default')) {
                                                            await currentUserReference!
                                                                .update({
                                                              ...createUsersRecordData(
                                                                personal:
                                                                    createPersonalStruct(
                                                                        delete:
                                                                            true),
                                                              ),
                                                              ...mapToFirestore(
                                                                {
                                                                  'Documents':
                                                                      FieldValue
                                                                          .delete(),
                                                                  'Langauge':
                                                                      FieldValue
                                                                          .delete(),
                                                                  'Skills':
                                                                      FieldValue
                                                                          .delete(),
                                                                  'Education':
                                                                      FieldValue
                                                                          .delete(),
                                                                  'Experince':
                                                                      FieldValue
                                                                          .delete(),
                                                                  'Address':
                                                                      FieldValue
                                                                          .delete(),
                                                                  'Certificates':
                                                                      FieldValue
                                                                          .delete(),
                                                                },
                                                              ),
                                                            });

                                                            await currentUserReference!
                                                                .update({
                                                              ...mapToFirestore(
                                                                {
                                                                  'Documents':
                                                                      FieldValue
                                                                          .arrayUnion([
                                                                    getDocumentsFirestoreData(
                                                                      updateDocumentsStruct(
                                                                        DocumentsStruct(
                                                                          status:
                                                                              'active',
                                                                          createdAt:
                                                                              getCurrentTimestamp,
                                                                          name: currentUserDocument
                                                                              ?.personal
                                                                              .fullName,
                                                                          fileName:
                                                                              valueOrDefault<String>(
                                                                            functions.filename(getJsonField(
                                                                              (_model.userCreationTimePDFtoIMG?.jsonBody ?? ''),
                                                                              r'''$.original_file_link''',
                                                                            ).toString()),
                                                                            'Resume',
                                                                          ),
                                                                          fileURL:
                                                                              getJsonField(
                                                                            (_model.userCreationTimePDFtoIMG?.jsonBody ??
                                                                                ''),
                                                                            r'''$.public_link''',
                                                                          ).toString(),
                                                                          originalFileURL: FFAppState()
                                                                              .UserCreation
                                                                              .uploadResumeOriginalUrl,
                                                                        ),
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
                                                          FFAppState().Refresh =
                                                              FFAppState()
                                                                      .Refresh +
                                                                  1;
                                                          FFAppState()
                                                              .update(() {});
                                                        } else {
                                                          await Future.delayed(
                                                            Duration(
                                                              milliseconds:
                                                                  2000,
                                                            ),
                                                          );
                                                          await showDialog(
                                                            context: context,
                                                            builder:
                                                                (alertDialogContext) {
                                                              return WebViewAware(
                                                                child:
                                                                    AlertDialog(
                                                                  title: Text(FFLocalizations.of(
                                                                          context)
                                                                      .getVariableText(
                                                                    enText:
                                                                        'API Error',
                                                                    arText:
                                                                        'خطأ في واجهة برمجة التطبيقات',
                                                                  )),
                                                                  content: Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getVariableText(
                                                                    enText:
                                                                        'Resume is not uploaded.',
                                                                    arText:
                                                                        'لم يتم تحميل السيرة الذاتية.',
                                                                  )),
                                                                  actions: [
                                                                    TextButton(
                                                                      onPressed:
                                                                          () =>
                                                                              Navigator.pop(alertDialogContext),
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
                                                          if (_shouldSetState)
                                                            safeSetState(() {});
                                                          return;
                                                        }
                                                      } else {
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getVariableText(
                                                                enText:
                                                                    'Please select the file to upload',
                                                                arText:
                                                                    'الرجاء تحديد الملف للتحميل',
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .labelMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                            duration: Duration(
                                                                milliseconds:
                                                                    4000),
                                                            backgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                          ),
                                                        );
                                                        if (_shouldSetState)
                                                          safeSetState(() {});
                                                        return;
                                                      }

                                                      if (_shouldSetState)
                                                        safeSetState(() {});
                                                    },
                                                    child: Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          1.0,
                                                      height: 180.0,
                                                      decoration: BoxDecoration(
                                                        image: DecorationImage(
                                                          fit: BoxFit.fill,
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          image: Image.asset(
                                                            'assets/images/upload1.png',
                                                          ).image,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(0.0),
                                                      ),
                                                      child: Visibility(
                                                        visible: _model
                                                                .uploadstatus !=
                                                            'uploading',
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Icon(
                                                              FFIcons.kvector16,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryText,
                                                              size: 24.0,
                                                            ),
                                                            Text(
                                                              valueOrDefault<
                                                                  String>(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                                  enText: () {
                                                                    if (onboardMain1UploadTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Uploadtime')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageTitle
                                                                            .en !=
                                                                        '') {
                                                                      return onboardMain1UploadTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Uploadtime')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageTitle
                                                                          .en;
                                                                    } else if (onboardMain1UploadTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Uploadtime')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageTitle
                                                                            .en !=
                                                                        '') {
                                                                      return onboardMain1UploadTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Uploadtime')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageTitle
                                                                          .en;
                                                                    } else {
                                                                      return onboardMain1UploadTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContent
                                                                          .pageTitle;
                                                                    }
                                                                  }(),
                                                                  arText: () {
                                                                    if (onboardMain1UploadTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Uploadtime')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageTitle
                                                                            .ar !=
                                                                        '') {
                                                                      return onboardMain1UploadTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Uploadtime')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageTitle
                                                                          .ar;
                                                                    } else if (onboardMain1UploadTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Uploadtime')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageTitle
                                                                            .ar !=
                                                                        '') {
                                                                      return onboardMain1UploadTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Uploadtime')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageTitle
                                                                          .ar;
                                                                    } else {
                                                                      return onboardMain1UploadTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Header')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContent
                                                                          .pageTitle;
                                                                    }
                                                                  }(),
                                                                ),
                                                                'Choose file',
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
                                                            Text(
                                                              valueOrDefault<
                                                                  String>(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                                  enText: () {
                                                                    if (onboardMain1UploadTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Uploadtime')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageDescription
                                                                            .en !=
                                                                        '') {
                                                                      return onboardMain1UploadTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Uploadtime')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageDescription
                                                                          .en;
                                                                    } else if (onboardMain1UploadTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Uploadtime')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageDescription
                                                                            .en !=
                                                                        '') {
                                                                      return onboardMain1UploadTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Uploadtime')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageDescription
                                                                          .en;
                                                                    } else {
                                                                      return onboardMain1UploadTranslationRecordList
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
                                                                    if (onboardMain1UploadTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Uploadtime')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentCustom
                                                                            .pageDescription
                                                                            .ar !=
                                                                        '') {
                                                                      return onboardMain1UploadTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Uploadtime')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageDescription
                                                                          .ar;
                                                                    } else if (onboardMain1UploadTranslationRecordList
                                                                            .where((e) =>
                                                                                e.type ==
                                                                                'Uploadtime')
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.translateContentAuto
                                                                            .pageDescription
                                                                            .ar !=
                                                                        '') {
                                                                      return onboardMain1UploadTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Uploadtime')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageDescription
                                                                          .ar;
                                                                    } else {
                                                                      return onboardMain1UploadTranslationRecordList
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
                                                                'Only Resume/CV in PDF format',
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
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText,
                                                                    fontSize:
                                                                        12.0,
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
                                                          ].divide(SizedBox(
                                                              height: 8.0)),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              if (_model.uploadstatus ==
                                                  'uploading')
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Wrap(
                                                    spacing: 0.0,
                                                    runSpacing: 0.0,
                                                    alignment:
                                                        WrapAlignment.center,
                                                    crossAxisAlignment:
                                                        WrapCrossAlignment
                                                            .center,
                                                    direction: Axis.horizontal,
                                                    runAlignment:
                                                        WrapAlignment.center,
                                                    verticalDirection:
                                                        VerticalDirection.down,
                                                    clipBehavior: Clip.none,
                                                    children: [
                                                      ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                        child: Image.asset(
                                                          'assets/images/upload.gif',
                                                          width: 70.0,
                                                          height: 70.0,
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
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
                                                                      0.0,
                                                                      18.0),
                                                          child: Text(
                                                            valueOrDefault<
                                                                String>(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getVariableText(
                                                                enText: () {
                                                                  if (onboardMain1UploadTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Uploading')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageTitle
                                                                          .en !=
                                                                      '') {
                                                                    return onboardMain1UploadTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Uploading')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .pageTitle
                                                                        .en;
                                                                  } else if (onboardMain1UploadTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Uploading')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageTitle
                                                                          .en !=
                                                                      '') {
                                                                    return onboardMain1UploadTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Uploading')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .pageTitle
                                                                        .en;
                                                                  } else {
                                                                    return onboardMain1UploadTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContent
                                                                        .pageTitle;
                                                                  }
                                                                }(),
                                                                arText: () {
                                                                  if (onboardMain1UploadTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Uploading')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentCustom
                                                                          .pageTitle
                                                                          .ar !=
                                                                      '') {
                                                                    return onboardMain1UploadTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Uploading')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentCustom
                                                                        .pageTitle
                                                                        .ar;
                                                                  } else if (onboardMain1UploadTranslationRecordList
                                                                          .where((e) =>
                                                                              e.type ==
                                                                              'Uploading')
                                                                          .toList()
                                                                          .firstOrNull
                                                                          ?.translateContentAuto
                                                                          .pageTitle
                                                                          .ar !=
                                                                      '') {
                                                                    return onboardMain1UploadTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Uploading')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContentAuto
                                                                        .pageTitle
                                                                        .ar;
                                                                  } else {
                                                                    return onboardMain1UploadTranslationRecordList
                                                                        .where((e) =>
                                                                            e.type ==
                                                                            'Header')
                                                                        .toList()
                                                                        .firstOrNull
                                                                        ?.translateContent
                                                                        .pageTitle;
                                                                  }
                                                                }(),
                                                              ),
                                                              'Uploading...',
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
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              if (_model.uploadstatus == 'show')
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: Color(0x1A21237E),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .alternate,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.all(16.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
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
                                                                context
                                                                    .pushNamed(
                                                                  UserPDFWidget
                                                                      .routeName,
                                                                  queryParameters:
                                                                      {
                                                                    'pdfURL':
                                                                        serializeParam(
                                                                      getJsonField(
                                                                        (_model.userCreationTimePDFtoIMG?.jsonBody ??
                                                                            ''),
                                                                        r'''$.original_file_link''',
                                                                      ).toString(),
                                                                      ParamType
                                                                          .String,
                                                                    ),
                                                                  }.withoutNulls,
                                                                );
                                                              },
                                                              child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  ClipRRect(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                    child: Image
                                                                        .network(
                                                                      'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/talent-tribe-bmgk15/assets/hduk24aecvcy/pdf.png',
                                                                      height:
                                                                          40.0,
                                                                      fit: BoxFit
                                                                          .cover,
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
                                                                      Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          '5nq1s3h7' /* Resume */,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w500,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              fontSize: 12.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w500,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                      Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        children: [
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
                                                                            Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                'm0vw7ycr' /* 60 KB of 12O KB •  */,
                                                                              ),
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    color: FlutterFlowTheme.of(context).secondaryText,
                                                                                    fontSize: 12.0,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          FaIcon(
                                                                            FaIconData(const IconData(/* at */ 0x40,
                                                                                fontFamily: 'FontAwesomeSolid',
                                                                                fontPackage: 'font_awesome_flutter')),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondaryText,
                                                                            size:
                                                                                14.0,
                                                                          ),
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                4.0,
                                                                                0.0,
                                                                                0.0,
                                                                                0.0),
                                                                            child:
                                                                                RichText(
                                                                              textScaler: MediaQuery.of(context).textScaler,
                                                                              text: TextSpan(
                                                                                children: [
                                                                                  TextSpan(
                                                                                    text: dateTimeFormat(
                                                                                      "yMMMd",
                                                                                      FFAppState().UserCreation.uploadResumePDFtime!,
                                                                                      locale: FFLocalizations.of(context).languageCode,
                                                                                    ),
                                                                                    style: TextStyle(
                                                                                      color: FlutterFlowTheme.of(context).secondaryText,
                                                                                      fontSize: 14.0,
                                                                                    ),
                                                                                  ),
                                                                                  TextSpan(
                                                                                    text: FFLocalizations.of(context).getText(
                                                                                      '5yzh844e' /*  at  */,
                                                                                    ),
                                                                                    style: TextStyle(
                                                                                      color: FlutterFlowTheme.of(context).secondaryText,
                                                                                      fontSize: 14.0,
                                                                                    ),
                                                                                  ),
                                                                                  TextSpan(
                                                                                    text: dateTimeFormat(
                                                                                      "jm",
                                                                                      FFAppState().UserCreation.uploadResumePDFtime!,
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
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        height:
                                                                            8.0)),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    width:
                                                                        14.0)),
                                                              ),
                                                            ),
                                                            Stack(
                                                              children: [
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
                                                                    _model.uploadstatus =
                                                                        'hide';
                                                                    FFAppState()
                                                                        .updateUserCreationStruct(
                                                                      (e) => e
                                                                        ..uploadResumePDFInfo =
                                                                            null
                                                                        ..uploadResumePDFtime =
                                                                            null,
                                                                    );
                                                                    FFAppState()
                                                                        .update(
                                                                            () {});
                                                                  },
                                                                  child: Icon(
                                                                    Icons
                                                                        .delete_outline_rounded,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                    size: 20.0,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 8.0)),
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 24.0)),
                                                    ),
                                                  ),
                                                ),
                                            ].divide(SizedBox(height: 16.0)),
                                          ),
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 25.0, 0.0, 18.0),
                                              child: Text(
                                                _model.message,
                                                textAlign: TextAlign.start,
                                                style:
                                                    FlutterFlowTheme.of(context)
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
                                                          fontSize: 15.0,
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
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding:
                                          EdgeInsets.all(valueOrDefault<double>(
                                        MediaQuery.sizeOf(context).width <
                                                kBreakpointMedium
                                            ? 16.0
                                            : 24.0,
                                        24.0,
                                      )),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          if (_model.uploadstatus == 'show')
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 1.0),
                                              child: Padding(
                                                padding: EdgeInsets.all(
                                                    valueOrDefault<double>(
                                                  MediaQuery.sizeOf(context)
                                                              .width <
                                                          kBreakpointMedium
                                                      ? 24.0
                                                      : 48.0,
                                                  0.0,
                                                )),
                                                child: Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 50.0,
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        Color(0xFF202178),
                                                        Color(0xFF2426A3)
                                                      ],
                                                      stops: [0.3, 0.7],
                                                      begin:
                                                          AlignmentDirectional(
                                                              1.0, 0.0),
                                                      end: AlignmentDirectional(
                                                          -1.0, 0),
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Builder(
                                                    builder: (context) =>
                                                        FFButtonWidget(
                                                      onPressed: () async {
                                                        if (loggedIn == true) {
                                                          if (widget
                                                                  .navigation ==
                                                              'profile') {
                                                            await showDialog(
                                                              barrierDismissible:
                                                                  false,
                                                              context: context,
                                                              builder:
                                                                  (dialogContext) {
                                                                return Dialog(
                                                                  elevation: 0,
                                                                  insetPadding:
                                                                      EdgeInsets
                                                                          .zero,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .transparent,
                                                                  alignment: AlignmentDirectional(
                                                                          0.0,
                                                                          0.0)
                                                                      .resolve(
                                                                          Directionality.of(
                                                                              context)),
                                                                  child:
                                                                      WebViewAware(
                                                                    child:
                                                                        GestureDetector(
                                                                      onTap:
                                                                          () {
                                                                        FocusScope.of(dialogContext)
                                                                            .unfocus();
                                                                        FocusManager
                                                                            .instance
                                                                            .primaryFocus
                                                                            ?.unfocus();
                                                                      },
                                                                      child:
                                                                          Container(
                                                                        width: MediaQuery.sizeOf(context).width *
                                                                            0.8,
                                                                        child:
                                                                            ConfirmationPopupWidget(),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            );

                                                            if (FFAppState()
                                                                    .ClearData ==
                                                                'yes') {
                                                              await currentUserReference!
                                                                  .update({
                                                                ...createUsersRecordData(
                                                                  personal:
                                                                      createPersonalStruct(
                                                                          delete:
                                                                              true),
                                                                  photoUrl: '',
                                                                  workingStatus:
                                                                      createWorkingStatusStruct(
                                                                          delete:
                                                                              true),
                                                                  higherEducation:
                                                                      createEducationStruct(
                                                                          delete:
                                                                              true),
                                                                ),
                                                                ...mapToFirestore(
                                                                  {
                                                                    'Documents':
                                                                        FieldValue
                                                                            .delete(),
                                                                    'Langauge':
                                                                        FieldValue
                                                                            .delete(),
                                                                    'Skills':
                                                                        FieldValue
                                                                            .delete(),
                                                                    'Education':
                                                                        FieldValue
                                                                            .delete(),
                                                                    'Experince':
                                                                        FieldValue
                                                                            .delete(),
                                                                    'Address':
                                                                        FieldValue
                                                                            .delete(),
                                                                    'Certificates':
                                                                        FieldValue
                                                                            .delete(),
                                                                  },
                                                                ),
                                                              });

                                                              await currentUserReference!
                                                                  .update({
                                                                ...mapToFirestore(
                                                                  {
                                                                    'Documents':
                                                                        FieldValue
                                                                            .arrayUnion([
                                                                      getDocumentsFirestoreData(
                                                                        updateDocumentsStruct(
                                                                          DocumentsStruct(
                                                                            status:
                                                                                'active',
                                                                            createdAt:
                                                                                getCurrentTimestamp,
                                                                            name:
                                                                                currentUserDocument?.personal.fullName,
                                                                            fileName:
                                                                                getJsonField(
                                                                              (_model.userCreationTimePDFtoIMG?.jsonBody ?? ''),
                                                                              r'''$.backblaze_response.fileName''',
                                                                            ).toString(),
                                                                            fileURL:
                                                                                getJsonField(
                                                                              (_model.userCreationTimePDFtoIMG?.jsonBody ?? ''),
                                                                              r'''$.public_link''',
                                                                            ).toString(),
                                                                            originalFileURL:
                                                                                getJsonField(
                                                                              (_model.userCreationTimePDFtoIMG?.jsonBody ?? ''),
                                                                              r'''$.original_file_link''',
                                                                            ).toString(),
                                                                          ),
                                                                          clearUnsetFields:
                                                                              false,
                                                                        ),
                                                                        true,
                                                                      )
                                                                    ]),
                                                                  },
                                                                ),
                                                              });
                                                              FFAppState()
                                                                      .ClearData =
                                                                  'clear';
                                                              FFAppState()
                                                                  .updateUserCreationStruct(
                                                                (e) => e
                                                                  ..personal =
                                                                      null
                                                                  ..education =
                                                                      []
                                                                  ..experinces =
                                                                      []
                                                                  ..langauges =
                                                                      []
                                                                  ..skills = []
                                                                  ..address =
                                                                      null
                                                                  ..workingStatus =
                                                                      null
                                                                  ..highestEducation =
                                                                      null
                                                                  ..userPreferenceList =
                                                                      []
                                                                  ..updateUserLocationPreferenceList(
                                                                    (e) => e
                                                                      ..stateList =
                                                                          []
                                                                      ..stateISOList =
                                                                          []
                                                                      ..cityList =
                                                                          []
                                                                      ..cityISOList =
                                                                          [],
                                                                  )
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
                                                                      ..cityISO =
                                                                          null,
                                                                  ),
                                                              );
                                                            } else {
                                                              FFAppState()
                                                                      .ClearData =
                                                                  'clear';
                                                              return;
                                                            }
                                                          } else {
                                                            await currentUserReference!
                                                                .update({
                                                              ...createUsersRecordData(
                                                                personal:
                                                                    createPersonalStruct(
                                                                        delete:
                                                                            true),
                                                                workingStatus:
                                                                    createWorkingStatusStruct(
                                                                        delete:
                                                                            true),
                                                                higherEducation:
                                                                    createEducationStruct(
                                                                        delete:
                                                                            true),
                                                              ),
                                                              ...mapToFirestore(
                                                                {
                                                                  'Documents':
                                                                      FieldValue
                                                                          .delete(),
                                                                  'Langauge':
                                                                      FieldValue
                                                                          .delete(),
                                                                  'Skills':
                                                                      FieldValue
                                                                          .delete(),
                                                                  'Education':
                                                                      FieldValue
                                                                          .delete(),
                                                                  'Experince':
                                                                      FieldValue
                                                                          .delete(),
                                                                  'Address':
                                                                      FieldValue
                                                                          .delete(),
                                                                  'Certificates':
                                                                      FieldValue
                                                                          .delete(),
                                                                },
                                                              ),
                                                            });

                                                            await currentUserReference!
                                                                .update({
                                                              ...mapToFirestore(
                                                                {
                                                                  'Documents':
                                                                      FieldValue
                                                                          .arrayUnion([
                                                                    getDocumentsFirestoreData(
                                                                      updateDocumentsStruct(
                                                                        DocumentsStruct(
                                                                          status:
                                                                              'active',
                                                                          createdAt:
                                                                              getCurrentTimestamp,
                                                                          name: currentUserDocument
                                                                              ?.personal
                                                                              .fullName,
                                                                          fileName:
                                                                              getJsonField(
                                                                            (_model.userCreationTimePDFtoIMG?.jsonBody ??
                                                                                ''),
                                                                            r'''$.backblaze_response.fileName''',
                                                                          ).toString(),
                                                                          fileURL:
                                                                              getJsonField(
                                                                            (_model.userCreationTimePDFtoIMG?.jsonBody ??
                                                                                ''),
                                                                            r'''$.public_link''',
                                                                          ).toString(),
                                                                          originalFileURL:
                                                                              getJsonField(
                                                                            (_model.userCreationTimePDFtoIMG?.jsonBody ??
                                                                                ''),
                                                                            r'''$.original_file_link''',
                                                                          ).toString(),
                                                                        ),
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
                                                        }

                                                        context.pushNamed(
                                                            OnboardMain2ProcessesWidget
                                                                .routeName);
                                                      },
                                                      text: valueOrDefault<
                                                          String>(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getVariableText(
                                                          enText: () {
                                                            if (onboardMain1UploadTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Submitbutton')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageTitle
                                                                    .en !=
                                                                '') {
                                                              return onboardMain1UploadTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Submitbutton')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageTitle
                                                                  .en;
                                                            } else if (onboardMain1UploadTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Submitbutton')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageTitle
                                                                    .en !=
                                                                '') {
                                                              return onboardMain1UploadTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Submitbutton')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageTitle
                                                                  .en;
                                                            } else {
                                                              return onboardMain1UploadTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContent
                                                                  .pageTitle;
                                                            }
                                                          }(),
                                                          arText: () {
                                                            if (onboardMain1UploadTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Submitbutton')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .pageTitle
                                                                    .ar !=
                                                                '') {
                                                              return onboardMain1UploadTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Submitbutton')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageTitle
                                                                  .ar;
                                                            } else if (onboardMain1UploadTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Submitbutton')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .pageTitle
                                                                    .ar !=
                                                                '') {
                                                              return onboardMain1UploadTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Submitbutton')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageTitle
                                                                  .ar;
                                                            } else {
                                                              return onboardMain1UploadTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContent
                                                                  .pageTitle;
                                                            }
                                                          }(),
                                                        ),
                                                        'Get Details',
                                                      ),
                                                      options: FFButtonOptions(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        height: 50.0,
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
                                                            Color(0x00202178),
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
                                                                            .w500,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                  fontSize:
                                                                      16.0,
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
                                                        elevation: 0.0,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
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
                            ],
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
