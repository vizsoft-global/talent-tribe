// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class PaymentInfoStruct extends FFFirebaseStruct {
  PaymentInfoStruct({
    bool? paymentPresentStatus,
    String? testSecreatKey,
    String? productionSecreatKey,
    int? merchentId,
    String? paymentApiKey,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _paymentPresentStatus = paymentPresentStatus,
        _testSecreatKey = testSecreatKey,
        _productionSecreatKey = productionSecreatKey,
        _merchentId = merchentId,
        _paymentApiKey = paymentApiKey,
        super(firestoreUtilData);

  // "payment_present_status" field.
  bool? _paymentPresentStatus;
  bool get paymentPresentStatus => _paymentPresentStatus ?? false;
  set paymentPresentStatus(bool? val) => _paymentPresentStatus = val;

  bool hasPaymentPresentStatus() => _paymentPresentStatus != null;

  // "test_secreat_key" field.
  String? _testSecreatKey;
  String get testSecreatKey => _testSecreatKey ?? '';
  set testSecreatKey(String? val) => _testSecreatKey = val;

  bool hasTestSecreatKey() => _testSecreatKey != null;

  // "production_secreat_key" field.
  String? _productionSecreatKey;
  String get productionSecreatKey => _productionSecreatKey ?? '';
  set productionSecreatKey(String? val) => _productionSecreatKey = val;

  bool hasProductionSecreatKey() => _productionSecreatKey != null;

  // "merchent_id" field.
  int? _merchentId;
  int get merchentId => _merchentId ?? 0;
  set merchentId(int? val) => _merchentId = val;

  void incrementMerchentId(int amount) => merchentId = merchentId + amount;

  bool hasMerchentId() => _merchentId != null;

  // "payment_api_key" field.
  String? _paymentApiKey;
  String get paymentApiKey => _paymentApiKey ?? '';
  set paymentApiKey(String? val) => _paymentApiKey = val;

  bool hasPaymentApiKey() => _paymentApiKey != null;

  static PaymentInfoStruct fromMap(Map<String, dynamic> data) =>
      PaymentInfoStruct(
        paymentPresentStatus: data['payment_present_status'] as bool?,
        testSecreatKey: data['test_secreat_key'] as String?,
        productionSecreatKey: data['production_secreat_key'] as String?,
        merchentId: castToType<int>(data['merchent_id']),
        paymentApiKey: data['payment_api_key'] as String?,
      );

  static PaymentInfoStruct? maybeFromMap(dynamic data) => data is Map
      ? PaymentInfoStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'payment_present_status': _paymentPresentStatus,
        'test_secreat_key': _testSecreatKey,
        'production_secreat_key': _productionSecreatKey,
        'merchent_id': _merchentId,
        'payment_api_key': _paymentApiKey,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'payment_present_status': serializeParam(
          _paymentPresentStatus,
          ParamType.bool,
        ),
        'test_secreat_key': serializeParam(
          _testSecreatKey,
          ParamType.String,
        ),
        'production_secreat_key': serializeParam(
          _productionSecreatKey,
          ParamType.String,
        ),
        'merchent_id': serializeParam(
          _merchentId,
          ParamType.int,
        ),
        'payment_api_key': serializeParam(
          _paymentApiKey,
          ParamType.String,
        ),
      }.withoutNulls;

  static PaymentInfoStruct fromSerializableMap(Map<String, dynamic> data) =>
      PaymentInfoStruct(
        paymentPresentStatus: deserializeParam(
          data['payment_present_status'],
          ParamType.bool,
          false,
        ),
        testSecreatKey: deserializeParam(
          data['test_secreat_key'],
          ParamType.String,
          false,
        ),
        productionSecreatKey: deserializeParam(
          data['production_secreat_key'],
          ParamType.String,
          false,
        ),
        merchentId: deserializeParam(
          data['merchent_id'],
          ParamType.int,
          false,
        ),
        paymentApiKey: deserializeParam(
          data['payment_api_key'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PaymentInfoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PaymentInfoStruct &&
        paymentPresentStatus == other.paymentPresentStatus &&
        testSecreatKey == other.testSecreatKey &&
        productionSecreatKey == other.productionSecreatKey &&
        merchentId == other.merchentId &&
        paymentApiKey == other.paymentApiKey;
  }

  @override
  int get hashCode => const ListEquality().hash([
        paymentPresentStatus,
        testSecreatKey,
        productionSecreatKey,
        merchentId,
        paymentApiKey
      ]);
}

PaymentInfoStruct createPaymentInfoStruct({
  bool? paymentPresentStatus,
  String? testSecreatKey,
  String? productionSecreatKey,
  int? merchentId,
  String? paymentApiKey,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PaymentInfoStruct(
      paymentPresentStatus: paymentPresentStatus,
      testSecreatKey: testSecreatKey,
      productionSecreatKey: productionSecreatKey,
      merchentId: merchentId,
      paymentApiKey: paymentApiKey,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PaymentInfoStruct? updatePaymentInfoStruct(
  PaymentInfoStruct? paymentInfo, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    paymentInfo
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPaymentInfoStructData(
  Map<String, dynamic> firestoreData,
  PaymentInfoStruct? paymentInfo,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (paymentInfo == null) {
    return;
  }
  if (paymentInfo.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && paymentInfo.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final paymentInfoData =
      getPaymentInfoFirestoreData(paymentInfo, forFieldValue);
  final nestedData =
      paymentInfoData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = paymentInfo.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPaymentInfoFirestoreData(
  PaymentInfoStruct? paymentInfo, [
  bool forFieldValue = false,
]) {
  if (paymentInfo == null) {
    return {};
  }
  final firestoreData = mapToFirestore(paymentInfo.toMap());

  // Add any Firestore field values
  mapToFirestore(paymentInfo.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPaymentInfoListFirestoreData(
  List<PaymentInfoStruct>? paymentInfos,
) =>
    paymentInfos?.map((e) => getPaymentInfoFirestoreData(e, true)).toList() ??
    [];
