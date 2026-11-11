// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SiteDataStruct extends FFFirebaseStruct {
  SiteDataStruct({
    List<String>? languageList,
    List<String>? currencyList,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _languageList = languageList,
        _currencyList = currencyList,
        super(firestoreUtilData);

  // "language_list" field.
  List<String>? _languageList;
  List<String> get languageList => _languageList ?? const [];
  set languageList(List<String>? val) => _languageList = val;

  void updateLanguageList(Function(List<String>) updateFn) {
    updateFn(_languageList ??= []);
  }

  bool hasLanguageList() => _languageList != null;

  // "currency_list" field.
  List<String>? _currencyList;
  List<String> get currencyList => _currencyList ?? const [];
  set currencyList(List<String>? val) => _currencyList = val;

  void updateCurrencyList(Function(List<String>) updateFn) {
    updateFn(_currencyList ??= []);
  }

  bool hasCurrencyList() => _currencyList != null;

  static SiteDataStruct fromMap(Map<String, dynamic> data) => SiteDataStruct(
        languageList: getDataList(data['language_list']),
        currencyList: getDataList(data['currency_list']),
      );

  static SiteDataStruct? maybeFromMap(dynamic data) =>
      data is Map ? SiteDataStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'language_list': _languageList,
        'currency_list': _currencyList,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'language_list': serializeParam(
          _languageList,
          ParamType.String,
          isList: true,
        ),
        'currency_list': serializeParam(
          _currencyList,
          ParamType.String,
          isList: true,
        ),
      }.withoutNulls;

  static SiteDataStruct fromSerializableMap(Map<String, dynamic> data) =>
      SiteDataStruct(
        languageList: deserializeParam<String>(
          data['language_list'],
          ParamType.String,
          true,
        ),
        currencyList: deserializeParam<String>(
          data['currency_list'],
          ParamType.String,
          true,
        ),
      );

  @override
  String toString() => 'SiteDataStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is SiteDataStruct &&
        listEquality.equals(languageList, other.languageList) &&
        listEquality.equals(currencyList, other.currencyList);
  }

  @override
  int get hashCode => const ListEquality().hash([
        const ListEquality().hash(languageList),
        const ListEquality().hash(currencyList)
      ]);
}

SiteDataStruct createSiteDataStruct({
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    SiteDataStruct(
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

SiteDataStruct? updateSiteDataStruct(
  SiteDataStruct? siteData, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    siteData
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addSiteDataStructData(
  Map<String, dynamic> firestoreData,
  SiteDataStruct? siteData,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (siteData == null) {
    return;
  }
  if (siteData.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && siteData.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final siteDataData = getSiteDataFirestoreData(siteData, forFieldValue);
  final nestedData = siteDataData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = siteData.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getSiteDataFirestoreData(
  SiteDataStruct? siteData, [
  bool forFieldValue = false,
]) {
  if (siteData == null) {
    return {};
  }
  final firestoreData = mapToFirestore(siteData.toMap());

  // Add any Firestore field values
  mapToFirestore(siteData.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getSiteDataListFirestoreData(
  List<SiteDataStruct>? siteDatas,
) =>
    siteDatas?.map((e) => getSiteDataFirestoreData(e, true)).toList() ?? [];
