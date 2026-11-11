import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';

import '/auth/base_auth_user_provider.dart';

import '/backend/push_notifications/push_notifications_handler.dart'
    show PushNotificationsHandler;
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier, [Widget? entryPage]) =>
    GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => appStateNotifier.loggedIn
          ? entryPage ?? HomeWidget()
          : WelcomeWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => appStateNotifier.loggedIn
              ? entryPage ?? HomeWidget()
              : WelcomeWidget(),
        ),
        FFRoute(
          name: SigninWidget.routeName,
          path: SigninWidget.routePath,
          builder: (context, params) => SigninWidget(),
        ),
        FFRoute(
          name: WelcomeWidget.routeName,
          path: WelcomeWidget.routePath,
          builder: (context, params) => WelcomeWidget(),
        ),
        FFRoute(
          name: LanguagesOldWidget.routeName,
          path: LanguagesOldWidget.routePath,
          requireAuth: true,
          builder: (context, params) => LanguagesOldWidget(),
        ),
        FFRoute(
          name: Onboard1PersonalWidget.routeName,
          path: Onboard1PersonalWidget.routePath,
          builder: (context, params) => Onboard1PersonalWidget(),
        ),
        FFRoute(
          name: Forgot1PasswordWidget.routeName,
          path: Forgot1PasswordWidget.routePath,
          builder: (context, params) => Forgot1PasswordWidget(),
        ),
        FFRoute(
          name: Onboard3EducationWidget.routeName,
          path: Onboard3EducationWidget.routePath,
          builder: (context, params) => Onboard3EducationWidget(),
        ),
        FFRoute(
          name: Forgot2CheckMailWidget.routeName,
          path: Forgot2CheckMailWidget.routePath,
          builder: (context, params) => Forgot2CheckMailWidget(
            email: params.getParam(
              'email',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: Onboard5WorkExperienceWidget.routeName,
          path: Onboard5WorkExperienceWidget.routePath,
          builder: (context, params) => Onboard5WorkExperienceWidget(),
        ),
        FFRoute(
          name: LocationOldWidget.routeName,
          path: LocationOldWidget.routePath,
          requireAuth: true,
          builder: (context, params) => LocationOldWidget(),
        ),
        FFRoute(
          name: Onboard8BioWidget.routeName,
          path: Onboard8BioWidget.routePath,
          builder: (context, params) => Onboard8BioWidget(),
        ),
        FFRoute(
          name: SignupWidget.routeName,
          path: SignupWidget.routePath,
          builder: (context, params) => SignupWidget(),
        ),
        FFRoute(
          name: Forgot3SuccessfullWidget.routeName,
          path: Forgot3SuccessfullWidget.routePath,
          builder: (context, params) => Forgot3SuccessfullWidget(),
        ),
        FFRoute(
          name: AddResumeWidget.routeName,
          path: AddResumeWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AddResumeWidget(),
        ),
        FFRoute(
          name: ContactusWidget.routeName,
          path: ContactusWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ContactusWidget(),
        ),
        FFRoute(
          name: ProfileWidget.routeName,
          path: ProfileWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ProfileWidget(),
        ),
        FFRoute(
          name: MembershipPurchaseWidget.routeName,
          path: MembershipPurchaseWidget.routePath,
          requireAuth: true,
          builder: (context, params) => MembershipPurchaseWidget(),
        ),
        FFRoute(
          name: ProfileEditWidget.routeName,
          path: ProfileEditWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ProfileEditWidget(),
        ),
        FFRoute(
          name: NotificationWidget.routeName,
          path: NotificationWidget.routePath,
          requireAuth: true,
          builder: (context, params) => NotificationWidget(),
        ),
        FFRoute(
          name: SettingsWidget.routeName,
          path: SettingsWidget.routePath,
          requireAuth: true,
          builder: (context, params) => SettingsWidget(),
        ),
        FFRoute(
          name: UpdatePasswordWidget.routeName,
          path: UpdatePasswordWidget.routePath,
          requireAuth: true,
          builder: (context, params) => UpdatePasswordWidget(),
        ),
        FFRoute(
          name: Onboard7LocationWidget.routeName,
          path: Onboard7LocationWidget.routePath,
          builder: (context, params) => Onboard7LocationWidget(),
        ),
        FFRoute(
          name: Onboard2LanguagesWidget.routeName,
          path: Onboard2LanguagesWidget.routePath,
          builder: (context, params) => Onboard2LanguagesWidget(),
        ),
        FFRoute(
          name: CheckoutWidget.routeName,
          path: CheckoutWidget.routePath,
          requireAuth: true,
          builder: (context, params) => CheckoutWidget(),
        ),
        FFRoute(
          name: SuccessWidget.routeName,
          path: SuccessWidget.routePath,
          requireAuth: true,
          builder: (context, params) => SuccessWidget(
            dateExp: params.getParam(
              'dateExp',
              ParamType.DateTime,
            ),
          ),
        ),
        FFRoute(
          name: MyOrdersWidget.routeName,
          path: MyOrdersWidget.routePath,
          requireAuth: true,
          builder: (context, params) => MyOrdersWidget(),
        ),
        FFRoute(
          name: MyMembershipWidget.routeName,
          path: MyMembershipWidget.routePath,
          requireAuth: true,
          builder: (context, params) => MyMembershipWidget(),
        ),
        FFRoute(
          name: Onboard4WorkExperienceInitialWidget.routeName,
          path: Onboard4WorkExperienceInitialWidget.routePath,
          builder: (context, params) => Onboard4WorkExperienceInitialWidget(
            status: params.getParam(
              'status',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: FailedWidget.routeName,
          path: FailedWidget.routePath,
          requireAuth: true,
          builder: (context, params) => FailedWidget(
            status: params.getParam(
              'status',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: Onboard6SkillsWidget.routeName,
          path: Onboard6SkillsWidget.routePath,
          builder: (context, params) => Onboard6SkillsWidget(),
        ),
        FFRoute(
          name: VerifyPaymentWidget.routeName,
          path: VerifyPaymentWidget.routePath,
          builder: (context, params) => VerifyPaymentWidget(),
        ),
        FFRoute(
          name: HomeWidget.routeName,
          path: HomeWidget.routePath,
          builder: (context, params) => HomeWidget(),
        ),
        FFRoute(
          name: TestWidget.routeName,
          path: TestWidget.routePath,
          builder: (context, params) => TestWidget(),
        ),
        FFRoute(
          name: OnboardMain1UploadWidget.routeName,
          path: OnboardMain1UploadWidget.routePath,
          builder: (context, params) => OnboardMain1UploadWidget(
            navigation: params.getParam(
              'navigation',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: OnboardMain2ProcessesWidget.routeName,
          path: OnboardMain2ProcessesWidget.routePath,
          builder: (context, params) => OnboardMain2ProcessesWidget(),
        ),
        FFRoute(
          name: ParsedDetailsWidget.routeName,
          path: ParsedDetailsWidget.routePath,
          builder: (context, params) => ParsedDetailsWidget(),
        ),
        FFRoute(
          name: OnboardMain3PersonalWidget.routeName,
          path: OnboardMain3PersonalWidget.routePath,
          builder: (context, params) => OnboardMain3PersonalWidget(),
        ),
        FFRoute(
          name: OnboardMain4EducationWidget.routeName,
          path: OnboardMain4EducationWidget.routePath,
          builder: (context, params) => OnboardMain4EducationWidget(),
        ),
        FFRoute(
          name: OnboardMain6WorkWidget.routeName,
          path: OnboardMain6WorkWidget.routePath,
          builder: (context, params) => OnboardMain6WorkWidget(),
        ),
        FFRoute(
          name: EditLanguagesWidget.routeName,
          path: EditLanguagesWidget.routePath,
          builder: (context, params) => EditLanguagesWidget(),
        ),
        FFRoute(
          name: EditEducationWidget.routeName,
          path: EditEducationWidget.routePath,
          builder: (context, params) => EditEducationWidget(),
        ),
        FFRoute(
          name: EditWorkWidget.routeName,
          path: EditWorkWidget.routePath,
          builder: (context, params) => EditWorkWidget(),
        ),
        FFRoute(
          name: EditSkillsWidget.routeName,
          path: EditSkillsWidget.routePath,
          builder: (context, params) => EditSkillsWidget(),
        ),
        FFRoute(
          name: EditLocationPrefWidget.routeName,
          path: EditLocationPrefWidget.routePath,
          builder: (context, params) => EditLocationPrefWidget(),
        ),
        FFRoute(
          name: EditBioWidget.routeName,
          path: EditBioWidget.routePath,
          builder: (context, params) => EditBioWidget(),
        ),
        FFRoute(
          name: OnboardMain5WorkInitialWidget.routeName,
          path: OnboardMain5WorkInitialWidget.routePath,
          builder: (context, params) => OnboardMain5WorkInitialWidget(
            status: params.getParam(
              'status',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: SigninVerificationWidget.routeName,
          path: SigninVerificationWidget.routePath,
          builder: (context, params) => SigninVerificationWidget(
            phone: params.getParam(
              'phone',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: AboutUsWidget.routeName,
          path: AboutUsWidget.routePath,
          requireAuth: true,
          builder: (context, params) => AboutUsWidget(),
        ),
        FFRoute(
          name: TermsWidget.routeName,
          path: TermsWidget.routePath,
          builder: (context, params) => TermsWidget(),
        ),
        FFRoute(
          name: PrivacyPolicyWidget.routeName,
          path: PrivacyPolicyWidget.routePath,
          builder: (context, params) => PrivacyPolicyWidget(),
        ),
        FFRoute(
          name: UserPDFWidget.routeName,
          path: UserPDFWidget.routePath,
          builder: (context, params) => UserPDFWidget(
            pdfURL: params.getParam(
              'pdfURL',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: MainWidget.routeName,
          path: MainWidget.routePath,
          builder: (context, params) => MainWidget(),
        ),
        FFRoute(
          name: SignupVerificationWidget.routeName,
          path: SignupVerificationWidget.routePath,
          requireAuth: true,
          builder: (context, params) => SignupVerificationWidget(),
        ),
        FFRoute(
          name: PhoneWidget.routeName,
          path: PhoneWidget.routePath,
          requireAuth: true,
          builder: (context, params) => PhoneWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/welcome';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Color(0xFF080952),
                  child: Image.asset(
                    'assets/images/App_Icon.jpg',
                    fit: BoxFit.contain,
                  ),
                )
              : PushNotificationsHandler(child: page);

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    curve: transitionInfo.transitionType ==
                            PageTransitionType.scale
                        ? const Interval(0.0, 0.5)
                        : Curves.linear,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
