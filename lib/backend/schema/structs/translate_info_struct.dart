// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class TranslateInfoStruct extends FFFirebaseStruct {
  TranslateInfoStruct({
    String? en,
    String? ar,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _en = en,
        _ar = ar,
        super(firestoreUtilData);

  // "en" field.
  String? _en;
  String get en => _en ?? '';
  set en(String? val) => _en = val;

  bool hasEn() => _en != null;

  // "ar" field.
  String? _ar;
  String get ar => _ar ?? '';
  set ar(String? val) => _ar = val;

  bool hasAr() => _ar != null;

  static TranslateInfoStruct fromMap(Map<String, dynamic> data) =>
      TranslateInfoStruct(
        en: data['en'] as String?,
        ar: data['ar'] as String?,
      );

  static TranslateInfoStruct? maybeFromMap(dynamic data) => data is Map
      ? TranslateInfoStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'en': _en,
        'ar': _ar,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'en': serializeParam(
          _en,
          ParamType.String,
        ),
        'ar': serializeParam(
          _ar,
          ParamType.String,
        ),
      }.withoutNulls;

  static TranslateInfoStruct fromSerializableMap(Map<String, dynamic> data) =>
      TranslateInfoStruct(
        en: deserializeParam(
          data['en'],
          ParamType.String,
          false,
        ),
        ar: deserializeParam(
          data['ar'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'TranslateInfoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TranslateInfoStruct && en == other.en && ar == other.ar;
  }

  @override
  int get hashCode => const ListEquality().hash([en, ar]);
}

TranslateInfoStruct createTranslateInfoStruct({
  String? en,
  String? ar,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    TranslateInfoStruct(
      en: en,
      ar: ar,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

TranslateInfoStruct? updateTranslateInfoStruct(
  TranslateInfoStruct? translateInfo, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    translateInfo
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addTranslateInfoStructData(
  Map<String, dynamic> firestoreData,
  TranslateInfoStruct? translateInfo,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (translateInfo == null) {
    return;
  }
  if (translateInfo.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && translateInfo.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final translateInfoData =
      getTranslateInfoFirestoreData(translateInfo, forFieldValue);
  final nestedData =
      translateInfoData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = translateInfo.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getTranslateInfoFirestoreData(
  TranslateInfoStruct? translateInfo, [
  bool forFieldValue = false,
]) {
  if (translateInfo == null) {
    return {};
  }
  final firestoreData = mapToFirestore(translateInfo.toMap());

  // Add any Firestore field values
  mapToFirestore(translateInfo.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getTranslateInfoListFirestoreData(
  List<TranslateInfoStruct>? translateInfos,
) =>
    translateInfos
        ?.map((e) => getTranslateInfoFirestoreData(e, true))
        .toList() ??
    [];
