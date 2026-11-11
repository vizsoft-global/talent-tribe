import 'dart:async';

import 'serialization_util.dart';

import '../../flutter_flow/flutter_flow_util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


final _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({Key? key, required this.child})
      : super(key: key);

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    await _handlePushNotificationData(message.data);
  }

  Future _handlePushNotificationData(Map<String, dynamic> messageData) async {
    safeSetState(() => _loading = true);
    try {
      final initialPageName = messageData['initialPageName'] as String;
      final initialParameterData = getInitialParameterData(messageData);
      final parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final parameterData = await parametersBuilder(initialParameterData);
        if (mounted) {
          context.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        } else {
          appNavigatorKey.currentContext?.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      safeSetState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      handleOpenedPushNotification();
    });
  }

  @override
  Widget build(BuildContext context) => _loading
      ? Container(
          color: Color(0xFF080952),
          child: Image.asset(
            'assets/images/App_Icon.jpg',
            fit: BoxFit.contain,
          ),
        )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const {}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (data) async => ParameterData();
}

final parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'Signin': ParameterData.none(),
  'Welcome': ParameterData.none(),
  'Languages-old': ParameterData.none(),
  'Onboard1-Personal': ParameterData.none(),
  'Forgot1-Password': ParameterData.none(),
  'Onboard3-Education': ParameterData.none(),
  'Forgot2-CheckMail': (data) async => ParameterData(
        allParams: {
          'email': getParameter<String>(data, 'email'),
        },
      ),
  'Onboard5-WorkExperience': ParameterData.none(),
  'Location-old': ParameterData.none(),
  'Onboard8-Bio': ParameterData.none(),
  'Signup': ParameterData.none(),
  'Forgot3-Successfull': ParameterData.none(),
  'Add-Resume': ParameterData.none(),
  'Contactus': ParameterData.none(),
  'Profile': ParameterData.none(),
  'MembershipPurchase': ParameterData.none(),
  'Profile-Edit': ParameterData.none(),
  'Notification': ParameterData.none(),
  'Settings': ParameterData.none(),
  'UpdatePassword': ParameterData.none(),
  'Onboard7-Location': ParameterData.none(),
  'Onboard2-Languages': ParameterData.none(),
  'Checkout': ParameterData.none(),
  'Success': (data) async => ParameterData(
        allParams: {
          'dateExp': getParameter<DateTime>(data, 'dateExp'),
        },
      ),
  'MyOrders': ParameterData.none(),
  'MyMembership': ParameterData.none(),
  'Onboard4-WorkExperienceInitial': (data) async => ParameterData(
        allParams: {
          'status': getParameter<String>(data, 'status'),
        },
      ),
  'Failed': (data) async => ParameterData(
        allParams: {
          'status': getParameter<String>(data, 'status'),
        },
      ),
  'Onboard6-Skills': ParameterData.none(),
  'VerifyPayment': ParameterData.none(),
  'Home': ParameterData.none(),
  'test': ParameterData.none(),
  'Onboard-Main1_Upload': (data) async => ParameterData(
        allParams: {
          'navigation': getParameter<String>(data, 'navigation'),
        },
      ),
  'Onboard-Main2_Processes': ParameterData.none(),
  'Parsed-Details': ParameterData.none(),
  'Onboard-Main3_Personal': ParameterData.none(),
  'Onboard-Main4_Education': ParameterData.none(),
  'Onboard-Main6_Work': ParameterData.none(),
  'Edit-Languages': ParameterData.none(),
  'Edit-Education': ParameterData.none(),
  'Edit-Work': ParameterData.none(),
  'Edit-Skills': ParameterData.none(),
  'Edit-Location-Pref': ParameterData.none(),
  'Edit-Bio': ParameterData.none(),
  'Onboard-Main5_WorkInitial': (data) async => ParameterData(
        allParams: {
          'status': getParameter<String>(data, 'status'),
        },
      ),
  'Signin-Verification': (data) async => ParameterData(
        allParams: {
          'phone': getParameter<String>(data, 'phone'),
        },
      ),
  'AboutUs': ParameterData.none(),
  'Terms': ParameterData.none(),
  'Privacy_policy': ParameterData.none(),
  'User-PDF': (data) async => ParameterData(
        allParams: {
          'pdfURL': getParameter<String>(data, 'pdfURL'),
        },
      ),
  'Main': ParameterData.none(),
  'SignupVerification': ParameterData.none(),
  'phone': ParameterData.none(),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    print('Error parsing parameter data: $e');
    return {};
  }
}
