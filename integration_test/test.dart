import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:integration_test/integration_test.dart';
import 'package:talent_tribe/flutter_flow/flutter_flow_drop_down.dart';
import 'package:talent_tribe/flutter_flow/flutter_flow_icon_button.dart';
import 'package:talent_tribe/flutter_flow/flutter_flow_radio_button.dart';
import 'package:talent_tribe/flutter_flow/flutter_flow_widgets.dart';
import 'package:talent_tribe/flutter_flow/flutter_flow_theme.dart';
import 'package:talent_tribe/index.dart';
import 'package:talent_tribe/main.dart';
import 'package:talent_tribe/flutter_flow/flutter_flow_util.dart';

import 'package:provider/provider.dart';
import 'package:talent_tribe/backend/firebase/firebase_config.dart';
import 'package:talent_tribe/auth/firebase_auth/auth_util.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await initFirebase();

    await FFLocalizations.initialize();
  });

  setUp(() async {
    await authManager.signOut();
    FFAppState.reset();
    final appState = FFAppState();
    await appState.initializePersistedState();
  });

  group('Login Module', () {
    testWidgets('Onboarding Login', (WidgetTester tester) async {
      _overrideOnError();

      await tester.pumpWidget(ChangeNotifierProvider(
        create: (context) => FFAppState(),
        child: MyApp(
          entryPage: WelcomeWidget(),
        ),
      ));
      await GoogleFonts.pendingFonts();

      await tester.pumpAndSettle(const Duration(milliseconds: 50));
      await tester.tap(find.byKey(const ValueKey('RichText_nm20')));
      expect(find.byKey(const ValueKey('RichText_3f7x')), findsOneWidget);
    });

    testWidgets('Login Positive Testing', (WidgetTester tester) async {
      _overrideOnError();

      await tester.pumpWidget(ChangeNotifierProvider(
        create: (context) => FFAppState(),
        child: MyApp(
          entryPage: SigninWidget(),
        ),
      ));
      await GoogleFonts.pendingFonts();

      await tester.enterText(
          find.byKey(const ValueKey('Email_wuoz')), 'vijay@vizsoft.in');
      await tester.enterText(
          find.byKey(const ValueKey('password_2jyk')), '12390@3123');
      await tester.tap(find.byKey(const ValueKey('Button_vvnr')));
      expect(find.byKey(const ValueKey('Container_wzho')), findsOneWidget);
    });
  });
}

// There are certain types of errors that can happen during tests but
// should not break the test.
void _overrideOnError() {
  final originalOnError = FlutterError.onError!;
  FlutterError.onError = (errorDetails) {
    if (_shouldIgnoreError(errorDetails.toString())) {
      return;
    }
    originalOnError(errorDetails);
  };
}

bool _shouldIgnoreError(String error) {
  // It can fail to decode some SVGs - this should not break the test.
  if (error.contains('ImageCodecException')) {
    return true;
  }
  // Overflows happen all over the place,
  // but they should not break tests.
  if (error.contains('overflowed by')) {
    return true;
  }
  // Sometimes some images fail to load, it generally does not break the test.
  if (error.contains('No host specified in URI') ||
      error.contains('EXCEPTION CAUGHT BY IMAGE RESOURCE SERVICE')) {
    return true;
  }
  // These errors should be avoided, but they should not break the test.
  if (error.contains('setState() called after dispose()')) {
    return true;
  }
  // Web-specific error when interacting with TextInputType.emailAddress
  if (error.contains('setSelectionRange') &&
      error.contains('HTMLInputElement')) {
    return true;
  }

  return false;
}
