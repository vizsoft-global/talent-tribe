// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert'; // Import this for JSON parsing

Future<dynamic> result(String? inppput) async {
  // Check if input is null
  if (inppput == null) {
    return {'error': 'Input is null'};
  }

  try {
    // Remove backticks and newlines from the input
    String cleanedInput = inppput
        .replaceAll(RegExp(r'```json'), '')
        .replaceAll(RegExp(r'```'), '')
        .trim();

    // Parsing the cleaned input string to JSON
    Map<String, dynamic> jsonData = jsonDecode(cleanedInput);
    return jsonData;
  } catch (e) {
    // Return an error message in case of invalid JSON format
    return {'error': 'Invalid JSON format: $e'};
  }

  // Add your function code here!
}
