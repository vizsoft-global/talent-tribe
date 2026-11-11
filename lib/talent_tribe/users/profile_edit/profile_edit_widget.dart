import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import '/talent_tribe/app_update/app_version_checker/app_version_checker_widget.dart';
import '/talent_tribe/users/user_status/user_status_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'profile_edit_model.dart';
export 'profile_edit_model.dart';

class ProfileEditWidget extends StatefulWidget {
  const ProfileEditWidget({super.key});

  static String routeName = 'Profile-Edit';
  static String routePath = '/profile-edit';

  @override
  State<ProfileEditWidget> createState() => _ProfileEditWidgetState();
}

class _ProfileEditWidgetState extends State<ProfileEditWidget> {
  late ProfileEditModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfileEditModel());

    _model.loginEmailTextController ??=
        TextEditingController(text: currentUserEmail);
    _model.loginEmailFocusNode ??= FocusNode();

    _model.fullnameTextController ??=
        TextEditingController(text: currentUserDocument?.personal.fullName);
    _model.fullnameFocusNode ??= FocusNode();

    _model.phonenumberTextController ??=
        TextEditingController(text: currentPhoneNumber);
    _model.phonenumberFocusNode ??= FocusNode();

    _model.textController4 ??=
        TextEditingController(text: currentUserDocument?.personal.email);
    _model.textFieldFocusNode ??= FocusNode();

    _model.linkedInTextController ??= TextEditingController(
        text: valueOrDefault<String>(
      currentUserDocument?.personal.linkedIn,
      'LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn ',
    ));
    _model.linkedInFocusNode ??= FocusNode();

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
          isEqualTo: 'profileedit',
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
        List<TranslationRecord> profileEditTranslationRecordList =
            snapshot.data!;

        return Title(
            title: 'Profile-Edit',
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
                        flex: 3,
                        child: Text(
                          FFLocalizations.of(context).getVariableText(
                            enText: () {
                              if (profileEditTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentCustom
                                      .sectionType
                                      .en !=
                                  '') {
                                return profileEditTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentCustom
                                    .sectionType
                                    .en;
                              } else if (profileEditTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentAuto
                                      .sectionType
                                      .en !=
                                  '') {
                                return profileEditTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentAuto
                                    .sectionType
                                    .en;
                              } else {
                                return profileEditTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContent
                                    .sectionType;
                              }
                            }(),
                            arText: () {
                              if (profileEditTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentCustom
                                      .sectionType
                                      .ar !=
                                  '') {
                                return profileEditTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentCustom
                                    .sectionType
                                    .ar;
                              } else if (profileEditTranslationRecordList
                                      .where((e) => e.type == 'Header')
                                      .toList()
                                      .firstOrNull
                                      ?.translateContentAuto
                                      .sectionType
                                      .ar !=
                                  '') {
                                return profileEditTranslationRecordList
                                    .where((e) => e.type == 'Header')
                                    .toList()
                                    .firstOrNull
                                    ?.translateContentAuto
                                    .sectionType
                                    .ar;
                              } else {
                                return profileEditTranslationRecordList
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
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 24.0),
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
                        Form(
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
                                        ? 24.0
                                        : 48.0,
                                    0.0,
                                  )),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 16.0),
                                        child: Stack(
                                          children: [
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        1.0,
                                                decoration: BoxDecoration(
                                                  image: DecorationImage(
                                                    fit: BoxFit.cover,
                                                    alignment:
                                                        AlignmentDirectional(
                                                            0.0, 0.0),
                                                    image: Image.asset(
                                                      'assets/images/Mask_group.jpg',
                                                    ).image,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          24.0),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.all(16.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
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
                                                                    0.0, 0.0),
                                                            child: Container(
                                                              width: 100.0,
                                                              height: 100.0,
                                                              child: Stack(
                                                                children: [
                                                                  AuthUserStreamWidget(
                                                                    builder:
                                                                        (context) =>
                                                                            Container(
                                                                      width:
                                                                          100.0,
                                                                      height:
                                                                          100.0,
                                                                      clipBehavior:
                                                                          Clip.antiAlias,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        shape: BoxShape
                                                                            .circle,
                                                                      ),
                                                                      child: Image
                                                                          .network(
                                                                        valueOrDefault<
                                                                            String>(
                                                                          () {
                                                                            if (_model.uploadedFileUrl_uploadDataAvf !=
                                                                                '') {
                                                                              return _model.uploadedFileUrl_uploadDataAvf;
                                                                            } else if (currentUserPhoto !=
                                                                                '') {
                                                                              return currentUserPhoto;
                                                                            } else {
                                                                              return (currentUserDocument?.personal.gender == 'Male' ? 'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/talent-tribe-bmgk15/assets/xjhyg3zy1ojt/Male_Icon.jpg' : 'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/talent-tribe-bmgk15/assets/eg4m6v7y2iis/image_(7).png');
                                                                            }
                                                                          }(),
                                                                          'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/salspace-ownels/assets/lmdtpi68hdcr/mobile_(1).png',
                                                                        ),
                                                                        fit: BoxFit
                                                                            .cover,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  if (_model
                                                                      .isDataUploading_uploadDataAvf)
                                                                    Align(
                                                                      alignment:
                                                                          AlignmentDirectional(
                                                                              0.0,
                                                                              0.0),
                                                                      child: Lottie
                                                                          .asset(
                                                                        'assets/jsons/SAL_uploading.json',
                                                                        width:
                                                                            100.0,
                                                                        height:
                                                                            100.0,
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
                                                              final selectedMedia =
                                                                  await selectMediaWithSourceBottomSheet(
                                                                context:
                                                                    context,
                                                                allowPhoto:
                                                                    true,
                                                              );
                                                              if (selectedMedia !=
                                                                      null &&
                                                                  selectedMedia.every((m) =>
                                                                      validateFileFormat(
                                                                          m.storagePath,
                                                                          context))) {
                                                                safeSetState(() =>
                                                                    _model.isDataUploading_uploadDataAvf =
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
                                                                                name: m.storagePath.split('/').last,
                                                                                bytes: m.bytes,
                                                                                height: m.dimensions?.height,
                                                                                width: m.dimensions?.width,
                                                                                blurHash: m.blurHash,
                                                                                originalFilename: m.originalFilename,
                                                                              ))
                                                                          .toList();

                                                                  downloadUrls = (await Future
                                                                          .wait(
                                                                    selectedMedia
                                                                        .map(
                                                                      (m) async => await uploadData(
                                                                          m.storagePath,
                                                                          m.bytes),
                                                                    ),
                                                                  ))
                                                                      .where((u) =>
                                                                          u !=
                                                                          null)
                                                                      .map((u) =>
                                                                          u!)
                                                                      .toList();
                                                                } finally {
                                                                  _model.isDataUploading_uploadDataAvf =
                                                                      false;
                                                                }
                                                                if (selectedUploadedFiles
                                                                            .length ==
                                                                        selectedMedia
                                                                            .length &&
                                                                    downloadUrls
                                                                            .length ==
                                                                        selectedMedia
                                                                            .length) {
                                                                  safeSetState(
                                                                      () {
                                                                    _model.uploadedLocalFile_uploadDataAvf =
                                                                        selectedUploadedFiles
                                                                            .first;
                                                                    _model.uploadedFileUrl_uploadDataAvf =
                                                                        downloadUrls
                                                                            .first;
                                                                  });
                                                                } else {
                                                                  safeSetState(
                                                                      () {});
                                                                  return;
                                                                }
                                                              }
                                                            },
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Color(
                                                                    0x1EFFFFFF),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.0),
                                                              ),
                                                              child: Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        0.0),
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          16.0,
                                                                          8.0,
                                                                          16.0,
                                                                          8.0),
                                                                  child: Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getVariableText(
                                                                      enText:
                                                                          () {
                                                                        if (profileEditTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.en !=
                                                                            '') {
                                                                          return profileEditTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentCustom
                                                                              .sectionTypeTitle
                                                                              .en;
                                                                        } else if (profileEditTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.en !=
                                                                            '') {
                                                                          return profileEditTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentAuto
                                                                              .sectionTypeTitle
                                                                              .en;
                                                                        } else {
                                                                          return profileEditTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContent
                                                                              .sectionTypeTitle;
                                                                        }
                                                                      }(),
                                                                      arText:
                                                                          () {
                                                                        if (profileEditTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentCustom.sectionTypeTitle.ar !=
                                                                            '') {
                                                                          return profileEditTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentCustom
                                                                              .sectionTypeTitle
                                                                              .ar;
                                                                        } else if (profileEditTranslationRecordList.where((e) => e.type == 'Header').toList().firstOrNull?.translateContentAuto.sectionTypeTitle.ar !=
                                                                            '') {
                                                                          return profileEditTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContentAuto
                                                                              .sectionTypeTitle
                                                                              .ar;
                                                                        } else {
                                                                          return profileEditTranslationRecordList
                                                                              .where((e) => e.type == 'Header')
                                                                              .toList()
                                                                              .firstOrNull
                                                                              ?.translateContent
                                                                              .sectionTypeTitle;
                                                                        }
                                                                      }(),
                                                                    ),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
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
                                                              ),
                                                            ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            width: 24.0)),
                                                      ),
                                                      AuthUserStreamWidget(
                                                        builder: (context) =>
                                                            Text(
                                                          currentUserDisplayName,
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
                                                                    .secondaryBackground,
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
                                                                  fontSize:
                                                                      14.0,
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
                                                    ].divide(
                                                        SizedBox(height: 10.0)),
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
                                                      context.pushNamed(
                                                          SettingsWidget
                                                              .routeName);
                                                    },
                                                    child: Icon(
                                                      Icons.settings_sharp,
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      size: 24.0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 8.0),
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
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, -1.0),
                                              child: Text(
                                                FFLocalizations.of(context)
                                                    .getVariableText(
                                                  enText: () {
                                                    if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionSubType
                                                            .en !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .sectionSubType
                                                          .en;
                                                    } else if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionSubType
                                                            .en !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .sectionSubType
                                                          .en;
                                                    } else {
                                                      return profileEditTranslationRecordList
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
                                                    if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionSubType
                                                            .ar !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .sectionSubType
                                                          .ar;
                                                    } else if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Header')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionSubType
                                                            .ar !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Header')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .sectionSubType
                                                          .ar;
                                                    } else {
                                                      return profileEditTranslationRecordList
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
                                                style:
                                                    FlutterFlowTheme.of(context)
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
                                            Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              child: TextFormField(
                                                controller: _model
                                                    .loginEmailTextController,
                                                focusNode:
                                                    _model.loginEmailFocusNode,
                                                autofocus: false,
                                                readOnly: true,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  labelStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                  hintStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: Color(0x00000000),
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
                                                  fillColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondaryBackground,
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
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
                                                keyboardType:
                                                    TextInputType.emailAddress,
                                                validator: _model
                                                    .loginEmailTextControllerValidator
                                                    .asValidator(context),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 8.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          -1.0, -1.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getVariableText(
                                                      enText: () {
                                                        if (profileEditTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Header')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageTitle
                                                                .en !=
                                                            '') {
                                                          return profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageTitle
                                                              .en;
                                                        } else if (profileEditTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Header')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageTitle
                                                                .en !=
                                                            '') {
                                                          return profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageTitle
                                                              .en;
                                                        } else {
                                                          return profileEditTranslationRecordList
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
                                                        if (profileEditTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Header')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageTitle
                                                                .ar !=
                                                            '') {
                                                          return profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageTitle
                                                              .ar;
                                                        } else if (profileEditTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Header')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageTitle
                                                                .ar !=
                                                            '') {
                                                          return profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Header')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageTitle
                                                              .ar;
                                                        } else {
                                                          return profileEditTranslationRecordList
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
                                                AuthUserStreamWidget(
                                                  builder: (context) =>
                                                      FlutterFlowDropDown<
                                                          String>(
                                                    controller: _model
                                                            .prefixValueController ??=
                                                        FormFieldController<
                                                            String>(
                                                      _model.prefixValue ??=
                                                          currentUserDocument
                                                              ?.personal
                                                              .namePrefix,
                                                    ),
                                                    options: [
                                                      FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                        'tzs4ye6i' /* Mr. */,
                                                      ),
                                                      FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                        'umt7uvev' /* Mrs. */,
                                                      ),
                                                      FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                        'ubujxlft' /* Ms. */,
                                                      ),
                                                      FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                        '4iqg20yf' /* Dr. */,
                                                      )
                                                    ],
                                                    onChanged: (val) =>
                                                        safeSetState(() =>
                                                            _model.prefixValue =
                                                                val),
                                                    width: 85.0,
                                                    height: 50.0,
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
                                                            .fromSTEB(16.0, 4.0,
                                                                16.0, 4.0),
                                                    hidesUnderline: true,
                                                    isOverButton: true,
                                                    isSearchable: false,
                                                    isMultiSelect: false,
                                                  ),
                                                ),
                                              ].divide(SizedBox(height: 8.0)),
                                            ),
                                            Expanded(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            -1.0, -1.0),
                                                    child: Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        enText: () {
                                                          if (profileEditTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageSubtitle
                                                                  .en !=
                                                              '') {
                                                            return profileEditTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Header')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageSubtitle
                                                                .en;
                                                          } else if (profileEditTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageSubtitle
                                                                  .en !=
                                                              '') {
                                                            return profileEditTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Header')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageSubtitle
                                                                .en;
                                                          } else {
                                                            return profileEditTranslationRecordList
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
                                                          if (profileEditTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .pageSubtitle
                                                                  .ar !=
                                                              '') {
                                                            return profileEditTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Header')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageSubtitle
                                                                .ar;
                                                          } else if (profileEditTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Header')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .pageSubtitle
                                                                  .ar !=
                                                              '') {
                                                            return profileEditTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Header')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageSubtitle
                                                                .ar;
                                                          } else {
                                                            return profileEditTranslationRecordList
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
                                                  AuthUserStreamWidget(
                                                    builder: (context) =>
                                                        Container(
                                                      width: MediaQuery.sizeOf(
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
                                                          labelStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .override(
                                                                    font: GoogleFonts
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
                                                                    font: GoogleFonts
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
                                                              color: Color(
                                                                  0x00000000),
                                                              width: 1.0,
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
                                                              width: 1.0,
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
                                                              width: 1.0,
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
                                                              width: 1.0,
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
                                                        maxLength: 100,
                                                        maxLengthEnforcement:
                                                            MaxLengthEnforcement
                                                                .enforced,
                                                        buildCounter: (context,
                                                                {required currentLength,
                                                                required isFocused,
                                                                maxLength}) =>
                                                            null,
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
                                                  ),
                                                ].divide(SizedBox(height: 8.0)),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 16.0)),
                                        ),
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(-1.0, -1.0),
                                        child: Text(
                                          FFLocalizations.of(context)
                                              .getVariableText(
                                            enText: () {
                                              if (profileEditTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageDescription
                                                      .en !=
                                                  '') {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageDescription
                                                    .en;
                                              } else if (profileEditTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageDescription
                                                      .en !=
                                                  '') {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageDescription
                                                    .en;
                                              } else {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContent
                                                    .pageDescription;
                                              }
                                            }(),
                                            arText: () {
                                              if (profileEditTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageDescription
                                                      .ar !=
                                                  '') {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageDescription
                                                    .ar;
                                              } else if (profileEditTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Header')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageDescription
                                                      .ar !=
                                                  '') {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageDescription
                                                    .ar;
                                              } else {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Header')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContent
                                                    .pageDescription;
                                              }
                                            }(),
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
                                                fontSize: 12.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 8.0),
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            final _datePickedDate =
                                                await showDatePicker(
                                              context: context,
                                              initialDate: (currentUserDocument
                                                      ?.personal.dateofBirth ??
                                                  DateTime.now()),
                                              firstDate: DateTime(1900),
                                              lastDate: (currentUserDocument
                                                      ?.personal.dateofBirth ??
                                                  DateTime.now()),
                                              builder: (context, child) {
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
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle: FlutterFlowTheme
                                                                      .of(context)
                                                                  .headlineLarge
                                                                  .fontStyle,
                                                            ),
                                                            fontSize: 32.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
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

                                            if (_datePickedDate != null) {
                                              safeSetState(() {
                                                _model.datePicked = DateTime(
                                                  _datePickedDate.year,
                                                  _datePickedDate.month,
                                                  _datePickedDate.day,
                                                );
                                              });
                                            } else if (_model.datePicked !=
                                                null) {
                                              safeSetState(() {
                                                _model.datePicked =
                                                    currentUserDocument
                                                        ?.personal.dateofBirth;
                                              });
                                            }
                                            _model.dobDate = _model.datePicked;
                                            safeSetState(() {});
                                          },
                                          child: Container(
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                1.0,
                                            height: 50.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      12.0, 0.0, 12.0, 0.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Expanded(
                                                    child: Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              -1.0, 0.0),
                                                      child:
                                                          AuthUserStreamWidget(
                                                        builder: (context) =>
                                                            Text(
                                                          valueOrDefault<
                                                              String>(
                                                            _model.datePicked !=
                                                                    null
                                                                ? dateTimeFormat(
                                                                    "yMMMd",
                                                                    _model
                                                                        .datePicked,
                                                                    locale: FFLocalizations.of(
                                                                            context)
                                                                        .languageCode,
                                                                  )
                                                                : dateTimeFormat(
                                                                    "yMMMd",
                                                                    currentUserDocument
                                                                        ?.personal
                                                                        .dateofBirth,
                                                                    locale: FFLocalizations.of(
                                                                            context)
                                                                        .languageCode,
                                                                  ),
                                                            '20/07/1990',
                                                          ),
                                                          textAlign:
                                                              TextAlign.start,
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
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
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
                                                    ),
                                                  ),
                                                  Icon(
                                                    Icons.calendar_month,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    size: 18.0,
                                                  ),
                                                ].divide(SizedBox(width: 12.0)),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(-1.0, -1.0),
                                        child: Text(
                                          FFLocalizations.of(context)
                                              .getVariableText(
                                            enText: () {
                                              if (profileEditTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .sectionType
                                                      .en !=
                                                  '') {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .sectionType
                                                    .en;
                                              } else if (profileEditTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .sectionType
                                                      .en !=
                                                  '') {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .sectionType
                                                    .en;
                                              } else {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContent
                                                    .sectionType;
                                              }
                                            }(),
                                            arText: () {
                                              if (profileEditTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .sectionType
                                                      .ar !=
                                                  '') {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .sectionType
                                                    .ar;
                                              } else if (profileEditTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .sectionType
                                                      .ar !=
                                                  '') {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .sectionType
                                                    .ar;
                                              } else {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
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
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                fontSize: 12.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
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
                                          height: 50.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          child: Align(
                                            alignment:
                                                AlignmentDirectional(-1.0, 0.0),
                                            child: AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FlutterFlowRadioButton(
                                                options: [
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionTypeTitle
                                                              .en !=
                                                          '') {
                                                        return profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .en;
                                                      } else if (profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionTypeTitle
                                                              .en !=
                                                          '') {
                                                        return profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .en;
                                                      } else {
                                                        return profileEditTranslationRecordList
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
                                                      if (profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionTypeTitle
                                                              .ar !=
                                                          '') {
                                                        return profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .ar;
                                                      } else if (profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionTypeTitle
                                                              .ar !=
                                                          '') {
                                                        return profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .ar;
                                                      } else {
                                                        return profileEditTranslationRecordList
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
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionSubType
                                                              .en !=
                                                          '') {
                                                        return profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionSubType
                                                            .en;
                                                      } else if (profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionSubType
                                                              .en !=
                                                          '') {
                                                        return profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionSubType
                                                            .en;
                                                      } else {
                                                        return profileEditTranslationRecordList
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
                                                      if (profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionSubType
                                                              .ar !=
                                                          '') {
                                                        return profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionSubType
                                                            .ar;
                                                      } else if (profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Content')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionSubType
                                                              .ar !=
                                                          '') {
                                                        return profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionSubType
                                                            .ar;
                                                      } else {
                                                        return profileEditTranslationRecordList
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
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    'av7mmfiy' /* Other */,
                                                  )
                                                ].toList(),
                                                onChanged: (val) =>
                                                    safeSetState(() {}),
                                                controller: _model
                                                        .genderValueController ??=
                                                    FormFieldController<String>(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getVariableText(
                                                  enText: currentUserDocument
                                                      ?.personal.gender,
                                                  arText: currentUserDocument
                                                              ?.personal
                                                              .gender ==
                                                          'Male'
                                                      ? 'ذكر'
                                                      : 'أنثى',
                                                )),
                                                optionHeight: 32.0,
                                                textStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                selectedTextStyle:
                                                    FlutterFlowTheme.of(context)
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
                                                buttonPosition:
                                                    RadioButtonPosition.left,
                                                direction: Axis.horizontal,
                                                radioButtonColor:
                                                    Color(0xFFFF4C9F),
                                                inactiveRadioButtonColor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                toggleable: false,
                                                horizontalAlignment:
                                                    WrapAlignment.start,
                                                verticalAlignment:
                                                    WrapCrossAlignment.start,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(-1.0, -1.0),
                                        child: Text(
                                          FFLocalizations.of(context)
                                              .getVariableText(
                                            enText: () {
                                              if (profileEditTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageTitle
                                                      .en !=
                                                  '') {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageTitle
                                                    .en;
                                              } else if (profileEditTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageTitle
                                                      .en !=
                                                  '') {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageTitle
                                                    .en;
                                              } else {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContent
                                                    .pageTitle;
                                              }
                                            }(),
                                            arText: () {
                                              if (profileEditTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentCustom
                                                      .pageTitle
                                                      .ar !=
                                                  '') {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentCustom
                                                    .pageTitle
                                                    .ar;
                                              } else if (profileEditTranslationRecordList
                                                      .where((e) =>
                                                          e.type == 'Content')
                                                      .toList()
                                                      .firstOrNull
                                                      ?.translateContentAuto
                                                      .pageTitle
                                                      .ar !=
                                                  '') {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
                                                    .toList()
                                                    .firstOrNull
                                                    ?.translateContentAuto
                                                    .pageTitle
                                                    .ar;
                                              } else {
                                                return profileEditTranslationRecordList
                                                    .where((e) =>
                                                        e.type == 'Content')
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
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                fontSize: 12.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(0.0, -1.0),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 8.0),
                                          child: Stack(
                                            alignment:
                                                AlignmentDirectional(-1.0, 0.0),
                                            children: [
                                              Align(
                                                alignment: AlignmentDirectional(
                                                    0.0, 0.0),
                                                child: AuthUserStreamWidget(
                                                  builder: (context) =>
                                                      TextFormField(
                                                    controller: _model
                                                        .phonenumberTextController,
                                                    focusNode: _model
                                                        .phonenumberFocusNode,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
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
                                                        '8s7tq5yz' /* 619 3456 7890 */,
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
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0x00000000),
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primary,
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      errorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .error,
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      focusedErrorBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .error,
                                                          width: 1.0,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      filled: true,
                                                      fillColor: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      contentPadding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  15.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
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
                                                    textAlign: TextAlign.start,
                                                    maxLength: 11,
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
                                                    validator: _model
                                                        .phonenumberTextControllerValidator
                                                        .asValidator(context),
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
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              -1.0, -1.0),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    14.0,
                                                                    14.0,
                                                                    10.0,
                                                                    14.0),
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            '8oavgwtr' /* +965 */,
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
                                                    Icon(
                                                      Icons
                                                          .keyboard_arrow_down_outlined,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                      size: 24.0,
                                                    ),
                                                    SizedBox(
                                                      height: 30.0,
                                                      child: VerticalDivider(
                                                        thickness: 2.0,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .alternate,
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 0.0)),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 8.0),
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
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, -1.0),
                                              child: Text(
                                                FFLocalizations.of(context)
                                                    .getVariableText(
                                                  enText: () {
                                                    if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageSubtitle
                                                            .en !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageSubtitle
                                                          .en;
                                                    } else if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageSubtitle
                                                            .en !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageSubtitle
                                                          .en;
                                                    } else {
                                                      return profileEditTranslationRecordList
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
                                                    if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageSubtitle
                                                            .ar !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageSubtitle
                                                          .ar;
                                                    } else if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageSubtitle
                                                            .ar !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageSubtitle
                                                          .ar;
                                                    } else {
                                                      return profileEditTranslationRecordList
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
                                                style:
                                                    FlutterFlowTheme.of(context)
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
                                            AuthUserStreamWidget(
                                              builder: (context) => Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        1.0,
                                                child: TextFormField(
                                                  controller:
                                                      _model.textController4,
                                                  focusNode:
                                                      _model.textFieldFocusNode,
                                                  autofocus: false,
                                                  obscureText: false,
                                                  decoration: InputDecoration(
                                                    labelStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                    hintStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0x00000000),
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
                                                            Color(0x00000000),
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
                                                  keyboardType: TextInputType
                                                      .emailAddress,
                                                  validator: _model
                                                      .textController4Validator
                                                      .asValidator(context),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 8.0),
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
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, -1.0),
                                              child: Text(
                                                FFLocalizations.of(context)
                                                    .getVariableText(
                                                  enText: () {
                                                    if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageDescription
                                                            .en !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageDescription
                                                          .en;
                                                    } else if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageDescription
                                                            .en !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageDescription
                                                          .en;
                                                    } else {
                                                      return profileEditTranslationRecordList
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
                                                    if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageDescription
                                                            .ar !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageDescription
                                                          .ar;
                                                    } else if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Content')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageDescription
                                                            .ar !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Content')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageDescription
                                                          .ar;
                                                    } else {
                                                      return profileEditTranslationRecordList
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
                                                style:
                                                    FlutterFlowTheme.of(context)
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
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Expanded(
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    child: AuthUserStreamWidget(
                                                      builder: (context) =>
                                                          Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                0.6,
                                                        child: TextFormField(
                                                          controller: _model
                                                              .linkedInTextController,
                                                          focusNode: _model
                                                              .linkedInFocusNode,
                                                          autofocus: false,
                                                          obscureText: false,
                                                          decoration:
                                                              InputDecoration(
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
                                                                color: Color(
                                                                    0x00000000),
                                                                width: 1.0,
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
                                                                color: Color(
                                                                    0x00000000),
                                                                width: 1.0,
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
                                                                width: 1.0,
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
                                                                width: 1.0,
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
                                                              .linkedInTextControllerValidator
                                                              .asValidator(
                                                                  context),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  child: Visibility(
                                                    visible:
                                                        valueOrDefault<String>(
                                                              currentUserDocument
                                                                  ?.personal
                                                                  .linkedIn,
                                                              'LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn LinkedIn ',
                                                            ) !=
                                                            'N/A',
                                                    child: AuthUserStreamWidget(
                                                      builder: (context) =>
                                                          FFButtonWidget(
                                                        onPressed: () async {
                                                          if ((currentUserDocument
                                                                      ?.personal
                                                                      .linkedIn !=
                                                                  'N/A') &&
                                                              (currentUserDocument
                                                                      ?.personal
                                                                      .linkedIn !=
                                                                  '')) {
                                                            await launchURL(functions
                                                                .validateURL(_model
                                                                    .linkedInTextController
                                                                    .text));
                                                          }
                                                        },
                                                        text: FFLocalizations
                                                                .of(context)
                                                            .getVariableText(
                                                          enText: () {
                                                            if (profileEditTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .sectionType
                                                                    .en !=
                                                                '') {
                                                              return profileEditTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .sectionType
                                                                  .en;
                                                            } else if (profileEditTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .sectionType
                                                                    .en !=
                                                                '') {
                                                              return profileEditTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .sectionType
                                                                  .en;
                                                            } else {
                                                              return profileEditTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContent
                                                                  .sectionType;
                                                            }
                                                          }(),
                                                          arText: () {
                                                            if (profileEditTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentCustom
                                                                    .sectionType
                                                                    .ar !=
                                                                '') {
                                                              return profileEditTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentCustom
                                                                  .sectionType
                                                                  .ar;
                                                            } else if (profileEditTranslationRecordList
                                                                    .where((e) =>
                                                                        e.type ==
                                                                        'Footer')
                                                                    .toList()
                                                                    .firstOrNull
                                                                    ?.translateContentAuto
                                                                    .sectionType
                                                                    .ar !=
                                                                '') {
                                                              return profileEditTranslationRecordList
                                                                  .where((e) =>
                                                                      e.type ==
                                                                      'Footer')
                                                                  .toList()
                                                                  .firstOrNull
                                                                  ?.translateContentAuto
                                                                  .sectionType
                                                                  .ar;
                                                            } else {
                                                              return profileEditTranslationRecordList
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
                                                        options:
                                                            FFButtonOptions(
                                                          height: 49.0,
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      0.0,
                                                                      0.0,
                                                                      0.0),
                                                          iconPadding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      0.0,
                                                                      0.0,
                                                                      0.0),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .tertiary,
                                                          textStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .override(
                                                                    font: GoogleFonts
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
                                                                    fontSize:
                                                                        14.0,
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
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ].divide(SizedBox(width: 8.0)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 16.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, -1.0),
                                              child: Text(
                                                FFLocalizations.of(context)
                                                    .getVariableText(
                                                  enText: () {
                                                    if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .en !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .sectionTypeTitle
                                                          .en;
                                                    } else if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .en !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .sectionTypeTitle
                                                          .en;
                                                    } else {
                                                      return profileEditTranslationRecordList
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
                                                    if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionSubType
                                                            .ar !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .sectionSubType
                                                          .ar;
                                                    } else if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionSubType
                                                            .ar !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .sectionSubType
                                                          .ar;
                                                    } else {
                                                      return profileEditTranslationRecordList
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
                                                style: FlutterFlowTheme.of(
                                                        context)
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
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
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
                                            AuthUserStreamWidget(
                                              builder: (context) =>
                                                  FlutterFlowDropDown<String>(
                                                controller: _model
                                                        .nationalityValueController ??=
                                                    FormFieldController<String>(
                                                  _model.nationalityValue ??=
                                                      currentUserDocument
                                                          ?.personal
                                                          .nationality,
                                                ),
                                                options: FFAppState()
                                                    .UserCreation
                                                    .userLocation
                                                    .locationList
                                                    .countryList,
                                                onChanged: (val) async {
                                                  safeSetState(() => _model
                                                      .nationalityValue = val);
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
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        1.0,
                                                height: 50.0,
                                                maxHeight: 250.0,
                                                searchHintTextStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                searchTextStyle:
                                                    FlutterFlowTheme.of(context)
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
                                                textStyle:
                                                    FlutterFlowTheme.of(context)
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
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  'txv5rmmn' /* Please select nationality. */,
                                                ),
                                                searchHintText:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  'kvf6l6nh' /* Please select nationality. */,
                                                ),
                                                icon: Icon(
                                                  Icons
                                                      .keyboard_arrow_down_rounded,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryText,
                                                  size: 24.0,
                                                ),
                                                fillColor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                elevation: 2.0,
                                                borderColor: Colors.transparent,
                                                borderWidth: 2.0,
                                                borderRadius: 8.0,
                                                margin: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 4.0, 16.0, 4.0),
                                                hidesUnderline: true,
                                                isOverButton: true,
                                                isSearchable: true,
                                                isMultiSelect: false,
                                                labelText: '',
                                                labelTextStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                              ),
                                            ),
                                          ].divide(SizedBox(height: 8.0)),
                                        ),
                                      ),
                                      if (_model.countryStatus == 'show')
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 8.0),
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
                                              Align(
                                                alignment: AlignmentDirectional(
                                                    -1.0, -1.0),
                                                child: Text(
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionSubType
                                                              .en !=
                                                          '') {
                                                        return profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionSubType
                                                            .en;
                                                      } else if (profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionSubType
                                                              .en !=
                                                          '') {
                                                        return profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionSubType
                                                            .en;
                                                      } else {
                                                        return profileEditTranslationRecordList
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
                                                      if (profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .sectionTypeTitle
                                                              .ar !=
                                                          '') {
                                                        return profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .sectionTypeTitle
                                                            .ar;
                                                      } else if (profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .sectionTypeTitle
                                                              .ar !=
                                                          '') {
                                                        return profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .sectionTypeTitle
                                                            .ar;
                                                      } else {
                                                        return profileEditTranslationRecordList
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
                                                  style: FlutterFlowTheme.of(
                                                          context)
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
                                              AuthUserStreamWidget(
                                                builder: (context) =>
                                                    FlutterFlowDropDown<String>(
                                                  controller: _model
                                                          .countryValueController ??=
                                                      FormFieldController<
                                                          String>(
                                                    _model.countryValue ??=
                                                        currentUserDocument
                                                            ?.userCurrentInfo
                                                            .countryName,
                                                  ),
                                                  options: FFAppState()
                                                      .UserCreation
                                                      .userLocation
                                                      .locationList
                                                      .countryList,
                                                  onChanged: (val) async {
                                                    safeSetState(() => _model
                                                        .countryValue = val);
                                                    _model.stateStatus = 'hide';
                                                    _model.cityStatus = 'hide';
                                                    FFAppState()
                                                        .updateUserCreationStruct(
                                                      (e) => e
                                                        ..updateUserLocation(
                                                          (e) => e
                                                            ..countryName = null
                                                            ..countryISO = null
                                                            ..stateName = null
                                                            ..stateISO = null
                                                            ..cityName = null
                                                            ..cityISO = null
                                                            ..updateLocationList(
                                                              (e) => e
                                                                ..stateList = []
                                                                ..stateISOList =
                                                                    []
                                                                ..cityList = []
                                                                ..cityISOList =
                                                                    [],
                                                            ),
                                                        ),
                                                    );
                                                    FFAppState()
                                                        .updateLocationlistStruct(
                                                      (e) => e
                                                        ..stateList = []
                                                        ..stateISOList = []
                                                        ..cityList = []
                                                        ..cityISOList = [],
                                                    );
                                                    _model.isoReturn21 =
                                                        await actions.isoRetrun(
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
                                                            ..countryISO = _model
                                                                .isoReturn21,
                                                        ),
                                                    );
                                                    _model.countryListResult1 =
                                                        await StateListCall
                                                            .call(
                                                      countryISO:
                                                          _model.isoReturn21,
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
                                                                      StateListCall
                                                                              .name(
                                                                    (_model.countryListResult1
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  )!
                                                                          .toList()
                                                                  ..stateISOList =
                                                                      StateListCall
                                                                              .iso(
                                                                    (_model.countryListResult1
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  )!
                                                                          .toList(),
                                                              ),
                                                          ),
                                                      );
                                                      _model.stateStatus =
                                                          'show';
                                                      _model.cityStatus =
                                                          'hide';
                                                      safeSetState(() {});
                                                    }

                                                    safeSetState(() {});
                                                  },
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 50.0,
                                                  maxHeight: 250.0,
                                                  searchHintTextStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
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
                                                  searchTextStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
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
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                  hintText: FFLocalizations.of(
                                                          context)
                                                      .getText(
                                                    '8d59pwuv' /* Please select.. */,
                                                  ),
                                                  searchHintText:
                                                      FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                    'phvut2v4' /* Search for a Country... */,
                                                  ),
                                                  icon: Icon(
                                                    Icons
                                                        .keyboard_arrow_down_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    size: 24.0,
                                                  ),
                                                  fillColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondaryBackground,
                                                  elevation: 2.0,
                                                  borderColor:
                                                      Colors.transparent,
                                                  borderWidth: 2.0,
                                                  borderRadius: 8.0,
                                                  margin: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 4.0, 16.0, 4.0),
                                                  hidesUnderline: true,
                                                  isOverButton: true,
                                                  isSearchable: true,
                                                  isMultiSelect: false,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      if (_model.stateStatus == 'show')
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 8.0),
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
                                              Align(
                                                alignment: AlignmentDirectional(
                                                    -1.0, -1.0),
                                                child: Text(
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                    enText: () {
                                                      if (profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageTitle
                                                              .en !=
                                                          '') {
                                                        return profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageTitle
                                                            .en;
                                                      } else if (profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageTitle
                                                              .en !=
                                                          '') {
                                                        return profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageTitle
                                                            .en;
                                                      } else {
                                                        return profileEditTranslationRecordList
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
                                                      if (profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageTitle
                                                              .ar !=
                                                          '') {
                                                        return profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageTitle
                                                            .ar;
                                                      } else if (profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageTitle
                                                              .ar !=
                                                          '') {
                                                        return profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageTitle
                                                            .ar;
                                                      } else {
                                                        return profileEditTranslationRecordList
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
                                                  style: FlutterFlowTheme.of(
                                                          context)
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
                                              AuthUserStreamWidget(
                                                builder: (context) =>
                                                    FlutterFlowDropDown<String>(
                                                  controller: _model
                                                          .regionValueController ??=
                                                      FormFieldController<
                                                          String>(
                                                    _model.regionValue ??=
                                                        currentUserDocument
                                                            ?.userCurrentInfo
                                                            .stateName,
                                                  ),
                                                  options: FFAppState()
                                                      .UserCreation
                                                      .userLocation
                                                      .locationList
                                                      .stateList,
                                                  onChanged: (val) async {
                                                    safeSetState(() => _model
                                                        .regionValue = val);
                                                    _model.cityStatus = 'hide';
                                                    FFAppState()
                                                        .updateUserCreationStruct(
                                                      (e) => e
                                                        ..updateUserLocation(
                                                          (e) => e
                                                            ..stateName = null
                                                            ..stateISO = null
                                                            ..cityName = null
                                                            ..cityISO = null
                                                            ..updateLocationList(
                                                              (e) => e
                                                                ..cityList = []
                                                                ..cityISOList =
                                                                    [],
                                                            ),
                                                        ),
                                                    );
                                                    _model.isoReturnState1 =
                                                        await actions.isoRetrun(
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
                                                            ..stateName = _model
                                                                .regionValue
                                                            ..stateISO = _model
                                                                .isoReturnState1,
                                                        ),
                                                    );
                                                    _model.cityListResult1 =
                                                        await CityListCall.call(
                                                      countryISO: FFAppState()
                                                          .UserCreation
                                                          .userLocation
                                                          .countryISO,
                                                      stateISO: _model
                                                          .isoReturnState1,
                                                      url: isWeb
                                                          ? 'https://proxy.vizsoft.in/https://api.countrystatecity.in/'
                                                          : 'https://api.countrystatecity.in/',
                                                    );

                                                    if ((_model.cityListResult1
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
                                                                      CityListCall
                                                                              .name(
                                                                    (_model.cityListResult1
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  )!
                                                                          .toList(),
                                                              ),
                                                          ),
                                                      );
                                                      _model.cityStatus =
                                                          'show';
                                                      safeSetState(() {});
                                                    }

                                                    safeSetState(() {});
                                                  },
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 50.0,
                                                  maxHeight: 250.0,
                                                  searchHintTextStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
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
                                                  searchTextStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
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
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                  hintText: FFLocalizations.of(
                                                          context)
                                                      .getText(
                                                    'b7chg0vm' /* Please select Region... */,
                                                  ),
                                                  searchHintText:
                                                      FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                    'izqr49mr' /* Search for a Region... */,
                                                  ),
                                                  icon: Icon(
                                                    Icons
                                                        .keyboard_arrow_down_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    size: 24.0,
                                                  ),
                                                  fillColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondaryBackground,
                                                  elevation: 2.0,
                                                  borderColor:
                                                      Colors.transparent,
                                                  borderWidth: 2.0,
                                                  borderRadius: 8.0,
                                                  margin: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 4.0, 16.0, 4.0),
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
                                                            font: GoogleFonts
                                                                .inter(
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
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      if ((_model.cityStatus != 'hide') &&
                                          responsiveVisibility(
                                            context: context,
                                            phone: false,
                                            tablet: false,
                                            tabletLandscape: false,
                                            desktop: false,
                                          ))
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 24.0),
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
                                              Align(
                                                alignment: AlignmentDirectional(
                                                    -1.0, -1.0),
                                                child: Text(
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    'eim7b92w' /* City */,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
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
                                              AuthUserStreamWidget(
                                                builder: (context) =>
                                                    FlutterFlowDropDown<String>(
                                                  controller: _model
                                                          .cityValueController ??=
                                                      FormFieldController<
                                                          String>(
                                                    _model.cityValue ??=
                                                        currentUserDocument
                                                            ?.userCurrentInfo
                                                            .cityName,
                                                  ),
                                                  options: FFAppState()
                                                      .UserCreation
                                                      .userLocation
                                                      .locationList
                                                      .cityList,
                                                  onChanged: (val) async {
                                                    safeSetState(() =>
                                                        _model.cityValue = val);
                                                    FFAppState()
                                                        .updateUserCreationStruct(
                                                      (e) => e
                                                        ..updateUserLocation(
                                                          (e) => e
                                                            ..cityName = _model
                                                                .cityValue,
                                                        ),
                                                    );
                                                    _model.cityChangedStatus =
                                                        _model.cityChangedStatus +
                                                            1;
                                                    _model.cityStatus = 'done';
                                                    safeSetState(() {});
                                                  },
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          1.0,
                                                  height: 50.0,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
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
                                                  icon: Icon(
                                                    Icons
                                                        .keyboard_arrow_down_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    size: 24.0,
                                                  ),
                                                  fillColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondaryBackground,
                                                  elevation: 2.0,
                                                  borderColor:
                                                      Colors.transparent,
                                                  borderWidth: 2.0,
                                                  borderRadius: 8.0,
                                                  margin: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 4.0, 16.0, 4.0),
                                                  hidesUnderline: true,
                                                  isOverButton: true,
                                                  isSearchable: false,
                                                  isMultiSelect: false,
                                                  labelText: '',
                                                  labelTextStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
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
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          if (_model
                                                  .isDataUploading_uploadDataAvf ==
                                              false)
                                            Expanded(
                                              flex: 1,
                                              child: FFButtonWidget(
                                                onPressed: () async {
                                                  if (_model.formKey
                                                              .currentState ==
                                                          null ||
                                                      !_model
                                                          .formKey.currentState!
                                                          .validate()) {
                                                    return;
                                                  }
                                                  if (_model.dobDate != null) {
                                                    await currentUserReference!
                                                        .update(
                                                            createUsersRecordData(
                                                      displayName: _model
                                                          .fullnameTextController
                                                          .text,
                                                      personal:
                                                          createPersonalStruct(
                                                        dateofBirth:
                                                            _model.datePicked,
                                                        gender:
                                                            _model.genderValue,
                                                        phone1: _model
                                                            .phonenumberTextController
                                                            .text,
                                                        fullName: _model
                                                            .fullnameTextController
                                                            .text,
                                                        namePrefix:
                                                            _model.prefixValue,
                                                        linkedIn: _model
                                                            .linkedInTextController
                                                            .text,
                                                        nationality: _model
                                                            .nationalityValue,
                                                        email: _model
                                                            .textController4
                                                            .text,
                                                        age: functions
                                                            .calculateAge(_model
                                                                .datePicked!),
                                                        clearUnsetFields: false,
                                                      ),
                                                      phoneNumber: _model
                                                          .phonenumberTextController
                                                          .text,
                                                      photoUrl: _model
                                                                  .uploadedFileUrl_uploadDataAvf !=
                                                              ''
                                                          ? _model
                                                              .uploadedFileUrl_uploadDataAvf
                                                          : currentUserPhoto,
                                                    ));
                                                  } else {
                                                    await currentUserReference!
                                                        .update(
                                                            createUsersRecordData(
                                                      displayName: _model
                                                          .fullnameTextController
                                                          .text,
                                                      personal:
                                                          createPersonalStruct(
                                                        gender:
                                                            _model.genderValue,
                                                        phone1: _model
                                                            .phonenumberTextController
                                                            .text,
                                                        fullName: _model
                                                            .fullnameTextController
                                                            .text,
                                                        namePrefix:
                                                            _model.prefixValue,
                                                        linkedIn: _model
                                                            .linkedInTextController
                                                            .text,
                                                        nationality: _model
                                                            .nationalityValue,
                                                        email: _model
                                                            .textController4
                                                            .text,
                                                        clearUnsetFields: false,
                                                      ),
                                                      phoneNumber: _model
                                                          .phonenumberTextController
                                                          .text,
                                                      photoUrl: _model
                                                                  .uploadedFileUrl_uploadDataAvf !=
                                                              ''
                                                          ? _model
                                                              .uploadedFileUrl_uploadDataAvf
                                                          : currentUserPhoto,
                                                    ));
                                                  }

                                                  if ((_model.cityChangedStatus >
                                                          0) &&
                                                      (_model.cityStatus ==
                                                          'done')) {
                                                    await currentUserReference!
                                                        .update(
                                                            createUsersRecordData(
                                                      userCurrentInfo:
                                                          createUserLocationsStruct(
                                                        countryName:
                                                            FFAppState()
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
                                                    ));
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getVariableText(
                                                            enText:
                                                                'Saved Successfully.',
                                                            arText:
                                                                'تم الحفظ بنجاح.',
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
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
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                      ),
                                                    );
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
                                                                'Saved Successfully.',
                                                            arText:
                                                                'تم الحفظ بنجاح.',
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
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
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                      ),
                                                    );
                                                  }

                                                  context.goNamed(
                                                      ProfileWidget.routeName);
                                                },
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getVariableText(
                                                  enText: () {
                                                    if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageSubtitle
                                                            .en !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageSubtitle
                                                          .en;
                                                    } else if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageSubtitle
                                                            .en !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageSubtitle
                                                          .en;
                                                    } else {
                                                      return profileEditTranslationRecordList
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
                                                    if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentCustom
                                                            .pageSubtitle
                                                            .ar !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentCustom
                                                          .pageSubtitle
                                                          .ar;
                                                    } else if (profileEditTranslationRecordList
                                                            .where((e) =>
                                                                e.type ==
                                                                'Footer')
                                                            .toList()
                                                            .firstOrNull
                                                            ?.translateContentAuto
                                                            .pageSubtitle
                                                            .ar !=
                                                        '') {
                                                      return profileEditTranslationRecordList
                                                          .where((e) =>
                                                              e.type ==
                                                              'Footer')
                                                          .toList()
                                                          .firstOrNull
                                                          ?.translateContentAuto
                                                          .pageSubtitle
                                                          .ar;
                                                    } else {
                                                      return profileEditTranslationRecordList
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
                                                options: FFButtonOptions(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.5,
                                                  height: 50.0,
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          24.0, 0.0, 24.0, 0.0),
                                                  iconPadding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .tertiary,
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
                                                        color: Colors.white,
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
                                                  borderSide: BorderSide(
                                                    color: Colors.transparent,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                              ),
                                            ),
                                          if (isiOS)
                                            Expanded(
                                              child: Align(
                                                alignment: AlignmentDirectional(
                                                    0.0, 1.0),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 0.0, 0.0),
                                                  child: FFButtonWidget(
                                                    onPressed: () async {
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
                                                                      title: Text(
                                                                          FFLocalizations.of(context)
                                                                              .getVariableText(
                                                                        enText:
                                                                            'Are you sure you want to delete your account?',
                                                                        arText:
                                                                            'هل أنت متأكد أنك تريد حذف حسابك؟',
                                                                      )),
                                                                      content: Text(
                                                                          FFLocalizations.of(context)
                                                                              .getVariableText(
                                                                        enText:
                                                                            'This will permanently erase your account.',
                                                                        arText:
                                                                            'سيؤدي هذا إلى مسح حسابك نهائيًا.',
                                                                      )),
                                                                      actions: [
                                                                        TextButton(
                                                                          onPressed: () => Navigator.pop(
                                                                              alertDialogContext,
                                                                              false),
                                                                          child:
                                                                              Text(FFLocalizations.of(context).getVariableText(
                                                                            enText:
                                                                                'Cancel',
                                                                            arText:
                                                                                'يلغي',
                                                                          )),
                                                                        ),
                                                                        TextButton(
                                                                          onPressed: () => Navigator.pop(
                                                                              alertDialogContext,
                                                                              true),
                                                                          child:
                                                                              Text(FFLocalizations.of(context).getVariableText(
                                                                            enText:
                                                                                'Confirm',
                                                                            arText:
                                                                                'يتأكد',
                                                                          )),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  );
                                                                },
                                                              ) ??
                                                              false;
                                                      if (confirmDialogResponse) {
                                                        await authManager
                                                            .deleteUser(
                                                                context);
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getVariableText(
                                                                enText:
                                                                    'Deleted Successfully.',
                                                                arText:
                                                                    'تم الحذف بنجاح.',
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleSmall
                                                                  .override(
                                                                    font: GoogleFonts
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

                                                        context.goNamed(
                                                          SigninWidget
                                                              .routeName,
                                                          extra: <String,
                                                              dynamic>{
                                                            '__transition_info__':
                                                                TransitionInfo(
                                                              hasTransition:
                                                                  true,
                                                              transitionType:
                                                                  PageTransitionType
                                                                      .fade,
                                                              duration: Duration(
                                                                  milliseconds:
                                                                      0),
                                                            ),
                                                          },
                                                        );
                                                      }
                                                    },
                                                    text: FFLocalizations.of(
                                                            context)
                                                        .getVariableText(
                                                      enText: () {
                                                        if (profileEditTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageDescription
                                                                .en !=
                                                            '') {
                                                          return profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageDescription
                                                              .en;
                                                        } else if (profileEditTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageDescription
                                                                .en !=
                                                            '') {
                                                          return profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageDescription
                                                              .en;
                                                        } else {
                                                          return profileEditTranslationRecordList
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
                                                        if (profileEditTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentCustom
                                                                .pageDescription
                                                                .ar !=
                                                            '') {
                                                          return profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentCustom
                                                              .pageDescription
                                                              .ar;
                                                        } else if (profileEditTranslationRecordList
                                                                .where((e) =>
                                                                    e.type ==
                                                                    'Footer')
                                                                .toList()
                                                                .firstOrNull
                                                                ?.translateContentAuto
                                                                .pageDescription
                                                                .ar !=
                                                            '') {
                                                          return profileEditTranslationRecordList
                                                              .where((e) =>
                                                                  e.type ==
                                                                  'Footer')
                                                              .toList()
                                                              .firstOrNull
                                                              ?.translateContentAuto
                                                              .pageDescription
                                                              .ar;
                                                        } else {
                                                          return profileEditTranslationRecordList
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
                                                    options: FFButtonOptions(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          0.5,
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
                                                              .error,
                                                      textStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                                fontSize: 16.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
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
                                              ),
                                            ),
                                        ],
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
                                              AlignmentDirectional(-1.0, -1.0),
                                          child: AuthUserStreamWidget(
                                            builder: (context) => Text(
                                              '${currentUserDocument?.userCurrentInfo.cityName}, ${currentUserDocument?.userCurrentInfo.stateName}',
                                              style:
                                                  FlutterFlowTheme.of(context)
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
                                        ),
                                    ].divide(SizedBox(height: 8.0)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ));
      },
    );
  }
}
