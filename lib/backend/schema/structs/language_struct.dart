// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class LanguageStruct extends FFFirebaseStruct {
  LanguageStruct({
    String? status,
    DateTime? createdAt,
    String? name,
    bool? read,
    bool? write,
    bool? speak,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _status = status,
        _createdAt = createdAt,
        _name = name,
        _read = read,
        _write = write,
        _speak = speak,
        super(firestoreUtilData);

  // "Status" field.
  String? _status;
  String get status => _status ?? '';
  set status(String? val) => _status = val;

  bool hasStatus() => _status != null;

  // "CreatedAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  set createdAt(DateTime? val) => _createdAt = val;

  bool hasCreatedAt() => _createdAt != null;

  // "Name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "Read" field.
  bool? _read;
  bool get read => _read ?? false;
  set read(bool? val) => _read = val;

  bool hasRead() => _read != null;

  // "Write" field.
  bool? _write;
  bool get write => _write ?? false;
  set write(bool? val) => _write = val;

  bool hasWrite() => _write != null;

  // "Speak" field.
  bool? _speak;
  bool get speak => _speak ?? false;
  set speak(bool? val) => _speak = val;

  bool hasSpeak() => _speak != null;

  static LanguageStruct fromMap(Map<String, dynamic> data) => LanguageStruct(
        status: data['Status'] as String?,
        createdAt: data['CreatedAt'] as DateTime?,
        name: data['Name'] as String?,
        read: data['Read'] as bool?,
        write: data['Write'] as bool?,
        speak: data['Speak'] as bool?,
      );

  static LanguageStruct? maybeFromMap(dynamic data) =>
      data is Map ? LanguageStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'Status': _status,
        'CreatedAt': _createdAt,
        'Name': _name,
        'Read': _read,
        'Write': _write,
        'Speak': _speak,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Status': serializeParam(
          _status,
          ParamType.String,
        ),
        'CreatedAt': serializeParam(
          _createdAt,
          ParamType.DateTime,
        ),
        'Name': serializeParam(
          _name,
          ParamType.String,
        ),
        'Read': serializeParam(
          _read,
          ParamType.bool,
        ),
        'Write': serializeParam(
          _write,
          ParamType.bool,
        ),
        'Speak': serializeParam(
          _speak,
          ParamType.bool,
        ),
      }.withoutNulls;

  static LanguageStruct fromSerializableMap(Map<String, dynamic> data) =>
      LanguageStruct(
        status: deserializeParam(
          data['Status'],
          ParamType.String,
          false,
        ),
        createdAt: deserializeParam(
          data['CreatedAt'],
          ParamType.DateTime,
          false,
        ),
        name: deserializeParam(
          data['Name'],
          ParamType.String,
          false,
        ),
        read: deserializeParam(
          data['Read'],
          ParamType.bool,
          false,
        ),
        write: deserializeParam(
          data['Write'],
          ParamType.bool,
          false,
        ),
        speak: deserializeParam(
          data['Speak'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'LanguageStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is LanguageStruct &&
        status == other.status &&
        createdAt == other.createdAt &&
        name == other.name &&
        read == other.read &&
        write == other.write &&
        speak == other.speak;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([status, createdAt, name, read, write, speak]);
}

LanguageStruct createLanguageStruct({
  String? status,
  DateTime? createdAt,
  String? name,
  bool? read,
  bool? write,
  bool? speak,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    LanguageStruct(
      status: status,
      createdAt: createdAt,
      name: name,
      read: read,
      write: write,
      speak: speak,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

LanguageStruct? updateLanguageStruct(
  LanguageStruct? language, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    language
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addLanguageStructData(
  Map<String, dynamic> firestoreData,
  LanguageStruct? language,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (language == null) {
    return;
  }
  if (language.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && language.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final languageData = getLanguageFirestoreData(language, forFieldValue);
  final nestedData = languageData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = language.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getLanguageFirestoreData(
  LanguageStruct? language, [
  bool forFieldValue = false,
]) {
  if (language == null) {
    return {};
  }
  final firestoreData = mapToFirestore(language.toMap());

  // Add any Firestore field values
  mapToFirestore(language.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getLanguageListFirestoreData(
  List<LanguageStruct>? languages,
) =>
    languages?.map((e) => getLanguageFirestoreData(e, true)).toList() ?? [];
