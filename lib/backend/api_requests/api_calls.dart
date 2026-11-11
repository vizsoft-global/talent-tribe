import 'dart:convert';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start OTPless Group Code

class OTPlessGroup {
  static String getBaseUrl({
    String? url =
        'https://proxy.vizsoft.in/https://nocodeplayground.onrender.com/',
  }) =>
      '${url}';
  static Map<String, String> headers = {
    'Content-Type': 'application/json',
    'x-requested-with': 'https://proxy.vizsoft.in',
  };
  static SendCall sendCall = SendCall();
  static VerifyCall verifyCall = VerifyCall();
  static ResendCall resendCall = ResendCall();
}

class SendCall {
  Future<ApiCallResponse> call({
    String? phoneno = '',
    String? url =
        'https://proxy.vizsoft.in/https://nocodeplayground.onrender.com/',
  }) async {
    final baseUrl = OTPlessGroup.getBaseUrl(
      url: url,
    );

    final ffApiRequestBody = '''
{
  "phoneNumber": ${phoneno == null ? 'null' : '"${phoneno}"'},
  "otpLength": 6,
  "channel": "WHATSAPP",
  "expiry": 300
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Send',
      apiUrl: '${baseUrl}/send_opt_whatsapp',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'x-requested-with': 'https://proxy.vizsoft.in',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? orderId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.orderId''',
      ));
}

class VerifyCall {
  Future<ApiCallResponse> call({
    String? orderId = '',
    int? otp,
    String? phoneno = '',
    String? url =
        'https://proxy.vizsoft.in/https://nocodeplayground.onrender.com/',
  }) async {
    final baseUrl = OTPlessGroup.getBaseUrl(
      url: url,
    );

    final ffApiRequestBody = '''
{
  "orderId": ${orderId == null ? 'null' : '"${orderId}"'},
  "otp": ${otp == null ? 'null' : '"${otp}"'},
  "phoneNumber": ${phoneno == null ? 'null' : '"${phoneno}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Verify',
      apiUrl: '${baseUrl}/verify_opt_whatsapp',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'x-requested-with': 'https://proxy.vizsoft.in',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? result(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.isOTPVerified''',
      ));
}

class ResendCall {
  Future<ApiCallResponse> call({
    String? orderId = '',
    String? url =
        'https://proxy.vizsoft.in/https://nocodeplayground.onrender.com/',
  }) async {
    final baseUrl = OTPlessGroup.getBaseUrl(
      url: url,
    );

    final ffApiRequestBody = '''
{
  "orderId": ${orderId == null ? 'null' : '"${orderId}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Resend',
      apiUrl: '${baseUrl}resend_opt_whatsapp',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'x-requested-with': 'https://proxy.vizsoft.in',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? orderid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.orderId''',
      ));
  dynamic message(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
  dynamic error(dynamic response) => getJsonField(
        response,
        r'''$.error''',
      );
}

/// End OTPless Group Code

class POSTMainTAPChargeAPICall {
  static Future<ApiCallResponse> call({
    double? amount,
    String? secreatKey = '',
    int? merchantid,
    String? clientname = '',
    String? clientphone = '',
    String? clientemail = '',
    String? postURL = '',
    String? redirectURL = '',
    String? url = 'https://proxy.vizsoft.in/https://api.tap.company/',
  }) async {
    final ffApiRequestBody = '''
{
  "amount": ${amount},
  "currency": "KWD",
  "threeDSecure": true,
  "save_card": false,
  "description": "SALspace Payment charge API",
  "statement_descriptor": "Sample",
  "metadata": {},
  "reference": {
    "transaction": "txn_0001",
    "order": "ord_0001"
  },
  "receipt": {
    "email": false,
    "sms": true
  },
  "customer": {
    "first_name": ${clientname == null ? 'null' : '"${clientname}"'},
    "middle_name": "",
    "last_name": "",
    "email": ${clientemail == null ? 'null' : '"${clientemail}"'},
    "phone": {
      "country_code": "",
      "number": ${clientphone == null ? 'null' : '"${clientphone}"'}
    }
  },
  "merchant": {
    "id": ${merchantid == null ? 'null' : '"${merchantid}"'}
  },
  "source": {
    "id": "src_all"
  },
  "post": {
    "url": ${postURL == null ? 'null' : '"${postURL}"'}
  },
  "redirect": {
    "url": ${redirectURL == null ? 'null' : '"${redirectURL}"'}
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'POST MainTAP ChargeAPI',
      apiUrl: '${url}v2/charges',
      callType: ApiCallType.POST,
      headers: {
        'x-requested-with': 'https://proxy.vizsoft.in',
        'Authorization': 'Bearer ${secreatKey}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? chargeId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.id''',
      ));
  static String? chargeUrl(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.transaction.url''',
      ));
  static String? changeRedirect(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.redirect.url''',
      ));
  static String? changePost(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.post.url''',
      ));
}

class GETMAINTAPChargeAPICall {
  static Future<ApiCallResponse> call({
    String? chargeid = '',
    String? secreatKey = '',
    String? url = 'https://proxy.vizsoft.in/https://api.tap.company/',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'GET MAINTAP ChargeAPI',
      apiUrl: '${url}v2/charges/${chargeid}',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
        'x-requested-with': 'https://proxy.vizsoft.in',
        'Authorization': 'Bearer ${secreatKey}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? chargeId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.id''',
      ));
  static String? amount(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.amount''',
      ));
  static String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  static String? merchantId(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.merchant.id''',
      ));
  static dynamic gatewayRef(dynamic response) => getJsonField(
        response,
        r'''$.reference.gateway''',
      );
  static dynamic paymentRef(dynamic response) => getJsonField(
        response,
        r'''$.reference.payment''',
      );
  static dynamic createdAt(dynamic response) => getJsonField(
        response,
        r'''$.transaction.created''',
      );
  static dynamic paymentMethod(dynamic response) => getJsonField(
        response,
        r'''$.source.payment_method''',
      );
  static dynamic paymentType(dynamic response) => getJsonField(
        response,
        r'''$.source.payment_type''',
      );
}

class CountryListCall {
  static Future<ApiCallResponse> call({
    String? url = 'https://api.countrystatecity.in/',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'CountryList',
      apiUrl: '${url}v1/countries',
      callType: ApiCallType.GET,
      headers: {
        'X-CSCAPI-KEY':
            'Wm5ISURXWG9LMThjV1ZmVFhwWHNBT0RuQ2ZjMkplTW9Za3RtZGY3cA==',
        'origin': 'https://api.countrystatecity.in',
        'x-requested-with': 'https://proxy.vizsoft.in',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? iso(dynamic response) => (getJsonField(
        response,
        r'''$[:].iso2''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class StateListCall {
  static Future<ApiCallResponse> call({
    String? countryISO = '',
    String? url = 'https://api.countrystatecity.in/',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'StateList',
      apiUrl: '${url}v1/countries/${countryISO}/states',
      callType: ApiCallType.GET,
      headers: {
        'X-CSCAPI-KEY':
            'Wm5ISURXWG9LMThjV1ZmVFhwWHNBT0RuQ2ZjMkplTW9Za3RtZGY3cA==',
        'x-requested-with': 'https://proxy.vizsoft.in',
        'origin': 'https://api.countrystatecity.in',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? iso(dynamic response) => (getJsonField(
        response,
        r'''$[:].iso2''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class CityListCall {
  static Future<ApiCallResponse> call({
    String? countryISO = '',
    String? stateISO = '',
    String? url = 'https://api.countrystatecity.in/',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'CityList',
      apiUrl: '${url}v1/countries/${countryISO}/states/${stateISO}/cities',
      callType: ApiCallType.GET,
      headers: {
        'X-CSCAPI-KEY':
            'Wm5ISURXWG9LMThjV1ZmVFhwWHNBT0RuQ2ZjMkplTW9Za3RtZGY3cA==',
        'x-requested-with': 'https://proxy.vizsoft.in',
        'origin': 'https://api.countrystatecity.in',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class PDFtoImgConverterCall {
  static Future<ApiCallResponse> call({
    FFUploadedFile? file,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'PDFtoImgConverter',
      apiUrl:
          'https://proxy.vizsoft.in/https://standalone-5vgm.onrender.com/process_file',
      callType: ApiCallType.POST,
      headers: {
        'x-requested-with': 'https://proxy.vizsoft.in',
        'origin': 'https://proxy.vizsoft.in',
      },
      params: {
        'file': file,
        'process': 3,
        'format': "jpeg",
      },
      bodyType: BodyType.MULTIPART,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PDFtoImgConverterNewCall {
  static Future<ApiCallResponse> call({
    FFUploadedFile? file,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'PDFtoImgConverter New',
      apiUrl:
          'https://proxy.vizsoft.in/https://nocodeplayground.onrender.com/convert_to_images',
      callType: ApiCallType.POST,
      headers: {
        'x-requested-with': 'https://proxy.vizsoft.in',
        'origin': 'https://proxy.vizsoft.in',
      },
      params: {
        'file': file,
      },
      bodyType: BodyType.MULTIPART,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic error(dynamic response) => getJsonField(
        response,
        r'''$.Error''',
      );
}

class ResumeReaderCall {
  static Future<ApiCallResponse> call({
    FFUploadedFile? file,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'ResumeReader',
      apiUrl:
          'https://proxy.vizsoft.in/https://standalone-5vgm.onrender.com/process_file',
      callType: ApiCallType.POST,
      headers: {
        'x-requested-with': 'https://proxy.vizsoft.in',
        'origin': 'https://proxy.vizsoft.in',
      },
      params: {
        'file': file,
        'process': 3,
        'format': "jpeg",
      },
      bodyType: BodyType.MULTIPART,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetProfileImageCall {
  static Future<ApiCallResponse> call({
    String? image = '',
  }) async {
    final ffApiRequestBody = '''
{
  "version": "23ef97b1c72422837f0b25aacad4ec5fa8e2423e2660bc4599347287e14cf94d",
  "input": {
    "padding": 0.5,
    "image": ${image == null ? 'null' : '"${image}"'}
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'GetProfileImage',
      apiUrl:
          'https://proxy.vizsoft.in/https://api.replicate.com/v1/predictions',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer r8_ZraVWcXJXcXQssH75UYoFkdeaeKucOT4JtBrr',
        'Content-Type': 'application/json',
        'x-requested-with': 'https://proxy.vizsoft.in',
        'origin': 'https://proxy.vizsoft.in',
        'Prefer': 'wait',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? resumePhotoURL(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.output''',
      ));
}

class GetDataFromImageGPTCall {
  static Future<ApiCallResponse> call({
    String? prompt = '',
    String? imageUrl = '',
    String? apiKey =
        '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',
  }) async {
    final ffApiRequestBody = '''
{
  "api_key": ${apiKey == null ? 'null' : '"${apiKey}"'},
  "prompt": ${prompt == null ? 'null' : '"${prompt}"'},
  "image_url": ${imageUrl == null ? 'null' : '"${imageUrl}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'GetDataFromImageGPT',
      apiUrl:
          'https://proxy.vizsoft.in/https://nocodeplayground.onrender.com/extract_data_from_image',
      callType: ApiCallType.POST,
      headers: {
        'x-requested-with': 'https://proxy.vizsoft.in',
        'origin': 'https://proxy.vizsoft.in',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic body(dynamic response) => getJsonField(
        response,
        r'''$''',
      );
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}
