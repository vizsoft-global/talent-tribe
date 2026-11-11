// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TranslateContentAutoStruct extends FFFirebaseStruct {
  TranslateContentAutoStruct({
    TranslateInfoStruct? sectionType,
    TranslateInfoStruct? sectionTypeTitle,
    TranslateInfoStruct? sectionSubType,
    TranslateInfoStruct? pageTitle,
    TranslateInfoStruct? pageSubtitle,
    TranslateInfoStruct? pageDescription,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _sectionType = sectionType,
        _sectionTypeTitle = sectionTypeTitle,
        _sectionSubType = sectionSubType,
        _pageTitle = pageTitle,
        _pageSubtitle = pageSubtitle,
        _pageDescription = pageDescription,
        super(firestoreUtilData);

  // "Section_Type" field.
  TranslateInfoStruct? _sectionType;
  TranslateInfoStruct get sectionType => _sectionType ?? TranslateInfoStruct();
  set sectionType(TranslateInfoStruct? val) => _sectionType = val;

  void updateSectionType(Function(TranslateInfoStruct) updateFn) {
    updateFn(_sectionType ??= TranslateInfoStruct());
  }

  bool hasSectionType() => _sectionType != null;

  // "Section_Type_Title" field.
  TranslateInfoStruct? _sectionTypeTitle;
  TranslateInfoStruct get sectionTypeTitle =>
      _sectionTypeTitle ?? TranslateInfoStruct();
  set sectionTypeTitle(TranslateInfoStruct? val) => _sectionTypeTitle = val;

  void updateSectionTypeTitle(Function(TranslateInfoStruct) updateFn) {
    updateFn(_sectionTypeTitle ??= TranslateInfoStruct());
  }

  bool hasSectionTypeTitle() => _sectionTypeTitle != null;

  // "Section_SubType" field.
  TranslateInfoStruct? _sectionSubType;
  TranslateInfoStruct get sectionSubType =>
      _sectionSubType ?? TranslateInfoStruct();
  set sectionSubType(TranslateInfoStruct? val) => _sectionSubType = val;

  void updateSectionSubType(Function(TranslateInfoStruct) updateFn) {
    updateFn(_sectionSubType ??= TranslateInfoStruct());
  }

  bool hasSectionSubType() => _sectionSubType != null;

  // "Page_Title" field.
  TranslateInfoStruct? _pageTitle;
  TranslateInfoStruct get pageTitle => _pageTitle ?? TranslateInfoStruct();
  set pageTitle(TranslateInfoStruct? val) => _pageTitle = val;

  void updatePageTitle(Function(TranslateInfoStruct) updateFn) {
    updateFn(_pageTitle ??= TranslateInfoStruct());
  }

  bool hasPageTitle() => _pageTitle != null;

  // "Page_Subtitle" field.
  TranslateInfoStruct? _pageSubtitle;
  TranslateInfoStruct get pageSubtitle =>
      _pageSubtitle ?? TranslateInfoStruct();
  set pageSubtitle(TranslateInfoStruct? val) => _pageSubtitle = val;

  void updatePageSubtitle(Function(TranslateInfoStruct) updateFn) {
    updateFn(_pageSubtitle ??= TranslateInfoStruct());
  }

  bool hasPageSubtitle() => _pageSubtitle != null;

  // "Page_Description" field.
  TranslateInfoStruct? _pageDescription;
  TranslateInfoStruct get pageDescription =>
      _pageDescription ?? TranslateInfoStruct();
  set pageDescription(TranslateInfoStruct? val) => _pageDescription = val;

  void updatePageDescription(Function(TranslateInfoStruct) updateFn) {
    updateFn(_pageDescription ??= TranslateInfoStruct());
  }

  bool hasPageDescription() => _pageDescription != null;

  static TranslateContentAutoStruct fromMap(Map<String, dynamic> data) =>
      TranslateContentAutoStruct(
        sectionType: data['Section_Type'] is TranslateInfoStruct
            ? data['Section_Type']
            : TranslateInfoStruct.maybeFromMap(data['Section_Type']),
        sectionTypeTitle: data['Section_Type_Title'] is TranslateInfoStruct
            ? data['Section_Type_Title']
            : TranslateInfoStruct.maybeFromMap(data['Section_Type_Title']),
        sectionSubType: data['Section_SubType'] is TranslateInfoStruct
            ? data['Section_SubType']
            : TranslateInfoStruct.maybeFromMap(data['Section_SubType']),
        pageTitle: data['Page_Title'] is TranslateInfoStruct
            ? data['Page_Title']
            : TranslateInfoStruct.maybeFromMap(data['Page_Title']),
        pageSubtitle: data['Page_Subtitle'] is TranslateInfoStruct
            ? data['Page_Subtitle']
            : TranslateInfoStruct.maybeFromMap(data['Page_Subtitle']),
        pageDescription: data['Page_Description'] is TranslateInfoStruct
            ? data['Page_Description']
            : TranslateInfoStruct.maybeFromMap(data['Page_Description']),
      );

  static TranslateContentAutoStruct? maybeFromMap(dynamic data) => data is Map
      ? TranslateContentAutoStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Section_Type': _sectionType?.toMap(),
        'Section_Type_Title': _sectionTypeTitle?.toMap(),
        'Section_SubType': _sectionSubType?.toMap(),
        'Page_Title': _pageTitle?.toMap(),
        'Page_Subtitle': _pageSubtitle?.toMap(),
        'Page_Description': _pageDescription?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Section_Type': serializeParam(
          _sectionType,
          ParamType.DataStruct,
        ),
        'Section_Type_Title': serializeParam(
          _sectionTypeTitle,
          ParamType.DataStruct,
        ),
        'Section_SubType': serializeParam(
          _sectionSubType,
          ParamType.DataStruct,
        ),
        'Page_Title': serializeParam(
          _pageTitle,
          ParamType.DataStruct,
        ),
        'Page_Subtitle': serializeParam(
          _pageSubtitle,
          ParamType.DataStruct,
        ),
        'Page_Description': serializeParam(
          _pageDescription,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static TranslateContentAutoStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      TranslateContentAutoStruct(
        sectionType: deserializeStructParam(
          data['Section_Type'],
          ParamType.DataStruct,
          false,
          structBuilder: TranslateInfoStruct.fromSerializableMap,
        ),
        sectionTypeTitle: deserializeStructParam(
          data['Section_Type_Title'],
          ParamType.DataStruct,
          false,
          structBuilder: TranslateInfoStruct.fromSerializableMap,
        ),
        sectionSubType: deserializeStructParam(
          data['Section_SubType'],
          ParamType.DataStruct,
          false,
          structBuilder: TranslateInfoStruct.fromSerializableMap,
        ),
        pageTitle: deserializeStructParam(
          data['Page_Title'],
          ParamType.DataStruct,
          false,
          structBuilder: TranslateInfoStruct.fromSerializableMap,
        ),
        pageSubtitle: deserializeStructParam(
          data['Page_Subtitle'],
          ParamType.DataStruct,
          false,
          structBuilder: TranslateInfoStruct.fromSerializableMap,
        ),
        pageDescription: deserializeStructParam(
          data['Page_Description'],
          ParamType.DataStruct,
          false,
          structBuilder: TranslateInfoStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'TranslateContentAutoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TranslateContentAutoStruct &&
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

TranslateContentAutoStruct createTranslateContentAutoStruct({
  TranslateInfoStruct? sectionType,
  TranslateInfoStruct? sectionTypeTitle,
  TranslateInfoStruct? sectionSubType,
  TranslateInfoStruct? pageTitle,
  TranslateInfoStruct? pageSubtitle,
  TranslateInfoStruct? pageDescription,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    TranslateContentAutoStruct(
      sectionType:
          sectionType ?? (clearUnsetFields ? TranslateInfoStruct() : null),
      sectionTypeTitle:
          sectionTypeTitle ?? (clearUnsetFields ? TranslateInfoStruct() : null),
      sectionSubType:
          sectionSubType ?? (clearUnsetFields ? TranslateInfoStruct() : null),
      pageTitle: pageTitle ?? (clearUnsetFields ? TranslateInfoStruct() : null),
      pageSubtitle:
          pageSubtitle ?? (clearUnsetFields ? TranslateInfoStruct() : null),
      pageDescription:
          pageDescription ?? (clearUnsetFields ? TranslateInfoStruct() : null),
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

TranslateContentAutoStruct? updateTranslateContentAutoStruct(
  TranslateContentAutoStruct? translateContentAuto, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    translateContentAuto
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addTranslateContentAutoStructData(
  Map<String, dynamic> firestoreData,
  TranslateContentAutoStruct? translateContentAuto,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (translateContentAuto == null) {
    return;
  }
  if (translateContentAuto.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && translateContentAuto.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final translateContentAutoData =
      getTranslateContentAutoFirestoreData(translateContentAuto, forFieldValue);
  final nestedData =
      translateContentAutoData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      translateContentAuto.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getTranslateContentAutoFirestoreData(
  TranslateContentAutoStruct? translateContentAuto, [
  bool forFieldValue = false,
]) {
  if (translateContentAuto == null) {
    return {};
  }
  final firestoreData = mapToFirestore(translateContentAuto.toMap());

  // Handle nested data for "Section_Type" field.
  addTranslateInfoStructData(
    firestoreData,
    translateContentAuto.hasSectionType()
        ? translateContentAuto.sectionType
        : null,
    'Section_Type',
    forFieldValue,
  );

  // Handle nested data for "Section_Type_Title" field.
  addTranslateInfoStructData(
    firestoreData,
    translateContentAuto.hasSectionTypeTitle()
        ? translateContentAuto.sectionTypeTitle
        : null,
    'Section_Type_Title',
    forFieldValue,
  );

  // Handle nested data for "Section_SubType" field.
  addTranslateInfoStructData(
    firestoreData,
    translateContentAuto.hasSectionSubType()
        ? translateContentAuto.sectionSubType
        : null,
    'Section_SubType',
    forFieldValue,
  );

  // Handle nested data for "Page_Title" field.
  addTranslateInfoStructData(
    firestoreData,
    translateContentAuto.hasPageTitle() ? translateContentAuto.pageTitle : null,
    'Page_Title',
    forFieldValue,
  );

  // Handle nested data for "Page_Subtitle" field.
  addTranslateInfoStructData(
    firestoreData,
    translateContentAuto.hasPageSubtitle()
        ? translateContentAuto.pageSubtitle
        : null,
    'Page_Subtitle',
    forFieldValue,
  );

  // Handle nested data for "Page_Description" field.
  addTranslateInfoStructData(
    firestoreData,
    translateContentAuto.hasPageDescription()
        ? translateContentAuto.pageDescription
        : null,
    'Page_Description',
    forFieldValue,
  );

  // Add any Firestore field values
  mapToFirestore(translateContentAuto.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getTranslateContentAutoListFirestoreData(
  List<TranslateContentAutoStruct>? translateContentAutos,
) =>
    translateContentAutos
        ?.map((e) => getTranslateContentAutoFirestoreData(e, true))
        .toList() ??
    [];
