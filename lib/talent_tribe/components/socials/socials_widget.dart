import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'socials_model.dart';
export 'socials_model.dart';

class SocialsWidget extends StatefulWidget {
  const SocialsWidget({super.key});

  @override
  State<SocialsWidget> createState() => _SocialsWidgetState();
}

class _SocialsWidgetState extends State<SocialsWidget> {
  late SocialsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SocialsModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return StreamBuilder<List<SettingRecord>>(
      stream: querySettingRecord(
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
        List<SettingRecord> rowSettingRecordList = snapshot.data!;
        final rowSettingRecord =
            rowSettingRecordList.isNotEmpty ? rowSettingRecordList.first : null;

        return Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (rowSettingRecord?.socialGoogle == true)
              Expanded(
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    GoRouter.of(context).prepareAuthEvent();
                    final user = await authManager.signInWithGoogle(context);
                    if (user == null) {
                      return;
                    }
                    _model.googleStatus = 'start';
                    safeSetState(() {});
                    FFAppState().currentUserRef = currentUserReference;
                    FFAppState().loginUserStatus = 'Phone';
                    if (valueOrDefault(currentUserDocument?.status, '') ==
                        'Publish') {
                      await currentUserReference!.update(createUsersRecordData(
                        status: 'Publish',
                      ));

                      context.goNamedAuth(
                          HomeWidget.routeName, context.mounted);

                      return;
                    } else {
                      if (valueOrDefault(currentUserDocument?.status, '') !=
                          'Block') {
                        await currentUserReference!.update({
                          ...createUsersRecordData(
                            displayName:
                                FFAppState().UserCreation.personal.fullName,
                            personal: updatePersonalStruct(
                              FFAppState().UserCreation.personal,
                              clearUnsetFields: false,
                            ),
                            status: 'Publish',
                            userRole: 'User',
                            userCurrentInfo: createUserLocationsStruct(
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
                            profileCompletedStatus: false,
                          ),
                          ...mapToFirestore(
                            {
                              'Langauge': getLanguageListFirestoreData(
                                FFAppState().UserCreation.langauges,
                              ),
                              'Skills': getSkillsListFirestoreData(
                                FFAppState().UserCreation.skills,
                              ),
                              'Education': getEducationListFirestoreData(
                                FFAppState().UserCreation.education,
                              ),
                              'Experince': getExperinceListFirestoreData(
                                FFAppState().UserCreation.experinces,
                              ),
                              'user_prefer_location_list':
                                  getUserLocationsListFirestoreData(
                                FFAppState().UserCreation.userPreferenceList,
                              ),
                            },
                          ),
                        });

                        context.goNamedAuth(OnboardMain1UploadWidget.routeName,
                            context.mounted);

                        return;
                      } else {
                        FFAppState().currentUserRef = null;
                        GoRouter.of(context).prepareAuthEvent();
                        await authManager.signOut();
                        GoRouter.of(context).clearRedirectLocation();

                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                title: Text('Account Not found'),
                                content: Text(
                                    'Account not found, Please register or contact our support.'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                        _model.googleStatus = 'idle';

                        context.goNamedAuth(
                            SigninWidget.routeName, context.mounted);

                        return;
                      }
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      borderRadius: BorderRadius.circular(12.0),
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).alternate,
                        width: 1.0,
                      ),
                    ),
                    child: Stack(
                      children: [
                        if (_model.googleStatus == 'idle')
                          Padding(
                            padding: EdgeInsets.all(12.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8.0),
                                  child: SvgPicture.asset(
                                    'assets/images/google.svg',
                                    width: 24.0,
                                    height: 24.0,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'phhyemxd' /* Google */,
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
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ].divide(SizedBox(width: 12.0)),
                            ),
                          ),
                        if (_model.googleStatus != 'idle')
                          Lottie.asset(
                            'assets/jsons/google-login.json',
                            width: 200.0,
                            height: 200.0,
                            fit: BoxFit.contain,
                            animate: true,
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            if (isiOS && (rowSettingRecord?.socialApple == true))
              Expanded(
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    GoRouter.of(context).prepareAuthEvent();
                    final user = await authManager.signInWithApple(context);
                    if (user == null) {
                      return;
                    }
                    _model.appleStatus = 'start';
                    safeSetState(() {});
                    FFAppState().currentUserRef = currentUserReference;
                    FFAppState().loginUserStatus = 'Phone';
                    if (valueOrDefault(currentUserDocument?.status, '') ==
                        'Publish') {
                      await currentUserReference!.update(createUsersRecordData(
                        status: 'Publish',
                      ));

                      context.goNamedAuth(
                          HomeWidget.routeName, context.mounted);

                      return;
                    } else {
                      if (valueOrDefault(currentUserDocument?.status, '') !=
                          'Block') {
                        await currentUserReference!.update({
                          ...createUsersRecordData(
                            displayName:
                                FFAppState().UserCreation.personal.fullName,
                            personal: updatePersonalStruct(
                              FFAppState().UserCreation.personal,
                              clearUnsetFields: false,
                            ),
                            status: 'Publish',
                            userRole: 'User',
                            userCurrentInfo: createUserLocationsStruct(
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
                            profileCompletedStatus: false,
                          ),
                          ...mapToFirestore(
                            {
                              'Langauge': getLanguageListFirestoreData(
                                FFAppState().UserCreation.langauges,
                              ),
                              'Skills': getSkillsListFirestoreData(
                                FFAppState().UserCreation.skills,
                              ),
                              'Education': getEducationListFirestoreData(
                                FFAppState().UserCreation.education,
                              ),
                              'Experince': getExperinceListFirestoreData(
                                FFAppState().UserCreation.experinces,
                              ),
                              'user_prefer_location_list':
                                  getUserLocationsListFirestoreData(
                                FFAppState().UserCreation.userPreferenceList,
                              ),
                            },
                          ),
                        });

                        context.goNamedAuth(OnboardMain1UploadWidget.routeName,
                            context.mounted);

                        return;
                      } else {
                        FFAppState().currentUserRef = null;
                        GoRouter.of(context).prepareAuthEvent();
                        await authManager.signOut();
                        GoRouter.of(context).clearRedirectLocation();

                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                title: Text('Account Not found'),
                                content: Text(
                                    'Account not found, Please register or contact our support.'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );

                        context.goNamedAuth(
                            SigninWidget.routeName, context.mounted);

                        return;
                      }
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      borderRadius: BorderRadius.circular(12.0),
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).alternate,
                        width: 1.0,
                      ),
                    ),
                    child: Stack(
                      children: [
                        if (_model.appleStatus == 'idle')
                          Padding(
                            padding: EdgeInsets.all(12.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8.0),
                                  child: SvgPicture.asset(
                                    'assets/images/Vector_(5).svg',
                                    width: 24.0,
                                    height: 24.0,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                Text(
                                  FFLocalizations.of(context).getText(
                                    'sq8uhfaz' /* Apple */,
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
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ].divide(SizedBox(width: 12.0)),
                            ),
                          ),
                        if (_model.appleStatus != 'idle')
                          Lottie.asset(
                            'assets/jsons/apple_login.json',
                            width: 200.0,
                            height: 200.0,
                            fit: BoxFit.contain,
                            animate: true,
                          ),
                      ],
                    ),
                  ),
                ),
              ),
          ].divide(SizedBox(width: 16.0)),
        );
      },
    );
  }
}
