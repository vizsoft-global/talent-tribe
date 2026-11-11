// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class TranslateContentStruct extends FFFirebaseStruct {
  TranslateContentStruct({
    String? sectionType,
    String? sectionTypeTitle,
    String? sectionSubType,
    String? pageTitle,
    String? pageSubtitle,
    String? pageDescription,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _sectionType = sectionType,
        _sectionTypeTitle = sectionTypeTitle,
        _sectionSubType = sectionSubType,
        _pageTitle = pageTitle,
        _pageSubtitle = pageSubtitle,
        _pageDescription = pageDescription,
        super(firestoreUtilData);

  // "Section_Type" field.
  String? _sectionType;
  String get sectionType => _sectionType ?? '';
  set sectionType(String? val) => _sectionType = val;

  bool hasSectionType() => _sectionType != null;

  // "Section_Type_Title" field.
  String? _sectionTypeTitle;
  String get sectionTypeTitle => _sectionTypeTitle ?? '';
  set sectionTypeTitle(String? val) => _sectionTypeTitle = val;

  bool hasSectionTypeTitle() => _sectionTypeTitle != null;

  // "Section_SubType" field.
  String? _sectionSubType;
  String get sectionSubType => _sectionSubType ?? '';
  set sectionSubType(String? val) => _sectionSubType = val;

  bool hasSectionSubType() => _sectionSubType != null;

  // "Page_Title" field.
  String? _pageTitle;
  String get pageTitle => _pageTitle ?? '';
  set pageTitle(String? val) => _pageTitle = val;

  bool hasPageTitle() => _pageTitle != null;

  // "Page_Subtitle" field.
  String? _pageSubtitle;
  String get pageSubtitle => _pageSubtitle ?? '';
  set pageSubtitle(String? val) => _pageSubtitle = val;

  bool hasPageSubtitle() => _pageSubtitle != null;

  // "Page_Description" field.
  String? _pageDescription;
  String get pageDescription => _pageDescription ?? '';
  set pageDescription(String? val) => _pageDescription = val;

  bool hasPageDescription() => _pageDescription != null;

  static TranslateContentStruct fromMap(Map<String, dynamic> data) =>
      TranslateContentStruct(
        sectionType: data['Section_Type'] as String?,
        sectionTypeTitle: data['Section_Type_Title'] as String?,
        sectionSubType: data['Section_SubType'] as String?,
        pageTitle: data['Page_Title'] as String?,
        pageSubtitle: data['Page_Subtitle'] as String?,
        pageDescription: data['Page_Description'] as String?,
      );

  static TranslateContentStruct? maybeFromMap(dynamic data) => data is Map
      ? TranslateContentStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Section_Type': _sectionType,
        'Section_Type_Title': _sectionTypeTitle,
        'Section_SubType': _sectionSubType,
        'Page_Title': _pageTitle,
        'Page_Subtitle': _pageSubtitle,
        'Page_Description': _pageDescription,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Section_Type': serializeParam(
          _sectionType,
          ParamType.String,
        ),
        'Section_Type_Title': serializeParam(
          _sectionTypeTitle,
          ParamType.String,
        ),
        'Section_SubType': serializeParam(
          _sectionSubType,
          ParamType.String,
        ),
        'Page_Title': serializeParam(
          _pageTitle,
          ParamType.String,
        ),
        'Page_Subtitle': serializeParam(
          _pageSubtitle,
          ParamType.String,
        ),
        'Page_Description': serializeParam(
          _pageDescription,
          ParamType.String,
        ),
      }.withoutNulls;

  static TranslateContentStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      TranslateContentStruct(
        sectionType: deserializeParam(
          data['Section_Type'],
          ParamType.String,
          false,
        ),
        sectionTypeTitle: deserializeParam(
          data['Section_Type_Title'],
          ParamType.String,
          false,
        ),
        sectionSubType: deserializeParam(
          data['Section_SubType'],
          ParamType.String,
          false,
        ),
        pageTitle: deserializeParam(
          data['Page_Title'],
          ParamType.String,
          false,
        ),
        pageSubtitle: deserializeParam(
          data['Page_Subtitle'],
          ParamType.String,
          false,
        ),
        pageDescription: deserializeParam(
          data['Page_Description'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'TranslateContentStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TranslateContentStruct &&
        sectionType == other.sectionType &&
        sectionTypeTitle == other.sectionTypeTitle &&
        sectionSubType == other.sectionSubType &&
        pageTitle == other.pageTitle &&
        pageSubtitle == other.pageSubtitle &&
        pageDescription == other.pageDescription;
  }

  @override
  int get hashCode => const ListEquality().hash([
        sectionType,
        sectionTypeTitle,
        sectionSubType,
        pageTitle,
        pageSubtitle,
        pageDescription
      ]);
}

TranslateContentStruct createTranslateContentStruct({
  String? sectionType,
  String? sectionTypeTitle,
  String? sectionSubType,
  String? pageTitle,
  String? pageSubtitle,
  String? pageDescription,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    TranslateContentStruct(
      sectionType: sectionType,
      sectionTypeTitle: sectionTypeTitle,
      sectionSubType: sectionSubType,
      pageTitle: pageTitle,
      pageSubtitle: pageSubtitle,
      pageDescription: pageDescription,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

TranslateContentStruct? updateTranslateContentStruct(
  TranslateContentStruct? translateContent, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    translateContent
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addTranslateContentStructData(
  Map<String, dynamic> firestoreData,
  TranslateContentStruct? translateContent,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (translateContent == null) {
    return;
  }
  if (translateContent.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && translateContent.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final translateContentData =
      getTranslateContentFirestoreData(translateContent, forFieldValue);
  final nestedData =
      translateContentData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = translateContent.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getTranslateContentFirestoreData(
  TranslateContentStruct? translateContent, [
  bool forFieldValue = false,
]) {
  if (translateContent == null) {
    return {};
  }
  final firestoreData = mapToFirestore(translateContent.toMap());

  // Add any Firestore field values
  mapToFirestore(translateContent.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getTranslateContentListFirestoreData(
  List<TranslateContentStruct>? translateContents,
) =>
    translateContents
        ?.map((e) => getTranslateContentFirestoreData(e, true))
        .toList() ??
    [];
