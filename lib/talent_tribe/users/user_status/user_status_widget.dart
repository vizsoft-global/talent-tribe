import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'user_status_model.dart';
export 'user_status_model.dart';

class UserStatusWidget extends StatefulWidget {
  const UserStatusWidget({super.key});

  @override
  State<UserStatusWidget> createState() => _UserStatusWidgetState();
}

class _UserStatusWidgetState extends State<UserStatusWidget> {
  late UserStatusModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => UserStatusModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if ((loggedIn == true) &&
          (FFAppState().loginUserStatus == 'Phone') &&
          (valueOrDefault(currentUserDocument?.status, '') != '')) {
        FFAppState().currentUserRef = currentUserReference;
        if (FFAppState().currentUserRef?.id != '') {
          if ((FFAppState()
                      .UserCreation
                      .userLocation
                      .locationList
                      .countryList
                      .length ==
                  0) ||
              (FFAppState()
                      .UserCreation
                      .userLocation
                      .locationList
                      .stateList
                      .length ==
                  0)) {
            _model.countryRslt1 = await CountryListCall.call(
              url: isWeb
                  ? 'https://proxy.vizsoft.in/https://api.countrystatecity.in/'
                  : 'https://api.countrystatecity.in/',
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
              FFAppState().updateUserCreationStruct(
                (e) => e
                  ..updateUserLocation(
                    (e) => e
                      ..updateLocationList(
                        (e) => e
                          ..countryList = CountryListCall.name(
                            (_model.countryRslt1?.jsonBody ?? ''),
                          )!
                              .toList()
                          ..countryISOList = CountryListCall.iso(
                            (_model.countryRslt1?.jsonBody ?? ''),
                          )!
                              .toList(),
                      )
                      ..countryName = 'Kuwait'
                      ..countryISO = _model.isoInitialRslt1,
                  ),
              );
              _model.sateResult1 = await StateListCall.call(
                countryISO: _model.isoInitialRslt1,
                url: isWeb
                    ? 'https://proxy.vizsoft.in/https://api.countrystatecity.in/'
                    : 'https://api.countrystatecity.in/',
              );

              if ((_model.sateResult1?.succeeded ?? true)) {
                FFAppState().updateUserCreationStruct(
                  (e) => e
                    ..updateUserLocation(
                      (e) => e
                        ..updateLocationList(
                          (e) => e
                            ..stateList = StateListCall.name(
                              (_model.sateResult1?.jsonBody ?? ''),
                            )!
                                .toList()
                            ..stateISOList = StateListCall.iso(
                              (_model.sateResult1?.jsonBody ?? ''),
                            )!
                                .toList(),
                        ),
                    )
                    ..userLocationPreferenceList = LocationListStruct(
                      stateList: StateListCall.name(
                        (_model.sateResult1?.jsonBody ?? ''),
                      ),
                      stateISOList: StateListCall.iso(
                        (_model.sateResult1?.jsonBody ?? ''),
                      ),
                      countryList: CountryListCall.name(
                        (_model.countryRslt1?.jsonBody ?? ''),
                      ),
                      countryISOList: CountryListCall.iso(
                        (_model.countryRslt1?.jsonBody ?? ''),
                      ),
                    ),
                );
              } else {
                await showDialog(
                  context: context,
                  builder: (alertDialogContext) {
                    return WebViewAware(
                      child: AlertDialog(
                        content: Text('State api error..'),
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
                return;
              }
            } else {
              await showDialog(
                context: context,
                builder: (alertDialogContext) {
                  return WebViewAware(
                    child: AlertDialog(
                      content: Text('country api error'),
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
              return;
            }
          }
        } else {
          _model.refresh = (_model.refresh!) + 1;
          safeSetState(() {});
          return;
        }

        _model.currentUserResult1 =
            await UsersRecord.getDocumentOnce(FFAppState().currentUserRef!);
        if (_model.currentUserResult1?.status == 'Publish') {
          if (_model.currentUserResult1?.profileCompletedStatus != true) {
            context.goNamedAuth(
              OnboardMain1UploadWidget.routeName,
              context.mounted,
              extra: <String, dynamic>{
                '__transition_info__': TransitionInfo(
                  hasTransition: true,
                  transitionType: PageTransitionType.fade,
                  duration: Duration(milliseconds: 0),
                ),
              },
            );
          }
        } else {
          context.goNamedAuth(
            SigninWidget.routeName,
            context.mounted,
            extra: <String, dynamic>{
              '__transition_info__': TransitionInfo(
                hasTransition: true,
                transitionType: PageTransitionType.fade,
                duration: Duration(milliseconds: 0),
              ),
            },
          );
        }
      } else {
        FFAppState().UserCreation = UsercreationStruct();
        GoRouter.of(context).prepareAuthEvent();
        await authManager.signOut();
        GoRouter.of(context).clearRedirectLocation();

        context.goNamedAuth(
          SigninWidget.routeName,
          context.mounted,
          extra: <String, dynamic>{
            '__transition_info__': TransitionInfo(
              hasTransition: true,
              transitionType: PageTransitionType.fade,
              duration: Duration(milliseconds: 0),
            ),
          },
        );

        return;
      }
    });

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

    return Container();
  }
}
