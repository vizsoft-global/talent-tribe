// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class DocumentsStruct extends FFFirebaseStruct {
  DocumentsStruct({
    String? status,
    DateTime? createdAt,
    String? name,
    String? fileName,
    String? fileURL,
    String? originalFileURL,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _status = status,
        _createdAt = createdAt,
        _name = name,
        _fileName = fileName,
        _fileURL = fileURL,
        _originalFileURL = originalFileURL,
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

  // "FileName" field.
  String? _fileName;
  String get fileName => _fileName ?? '';
  set fileName(String? val) => _fileName = val;

  bool hasFileName() => _fileName != null;

  // "FileURL" field.
  String? _fileURL;
  String get fileURL => _fileURL ?? '';
  set fileURL(String? val) => _fileURL = val;

  bool hasFileURL() => _fileURL != null;

  // "Original_fileURL" field.
  String? _originalFileURL;
  String get originalFileURL => _originalFileURL ?? '';
  set originalFileURL(String? val) => _originalFileURL = val;

  bool hasOriginalFileURL() => _originalFileURL != null;

  static DocumentsStruct fromMap(Map<String, dynamic> data) => DocumentsStruct(
        status: data['Status'] as String?,
        createdAt: data['CreatedAt'] as DateTime?,
        name: data['Name'] as String?,
        fileName: data['FileName'] as String?,
        fileURL: data['FileURL'] as String?,
        originalFileURL: data['Original_fileURL'] as String?,
      );

  static DocumentsStruct? maybeFromMap(dynamic data) => data is Map
      ? DocumentsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Status': _status,
        'CreatedAt': _createdAt,
        'Name': _name,
        'FileName': _fileName,
        'FileURL': _fileURL,
        'Original_fileURL': _originalFileURL,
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
        'FileName': serializeParam(
          _fileName,
          ParamType.String,
        ),
        'FileURL': serializeParam(
          _fileURL,
          ParamType.String,
        ),
        'Original_fileURL': serializeParam(
          _originalFileURL,
          ParamType.String,
        ),
      }.withoutNulls;

  static DocumentsStruct fromSerializableMap(Map<String, dynamic> data) =>
      DocumentsStruct(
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
        fileName: deserializeParam(
          data['FileName'],
          ParamType.String,
          false,
        ),
        fileURL: deserializeParam(
          data['FileURL'],
          ParamType.String,
          false,
        ),
        originalFileURL: deserializeParam(
          data['Original_fileURL'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DocumentsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DocumentsStruct &&
        status == other.status &&
        createdAt == other.createdAt &&
        name == other.name &&
        fileName == other.fileName &&
        fileURL == other.fileURL &&
        originalFileURL == other.originalFileURL;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([status, createdAt, name, fileName, fileURL, originalFileURL]);
}

DocumentsStruct createDocumentsStruct({
  String? status,
  DateTime? createdAt,
  String? name,
  String? fileName,
  String? fileURL,
  String? originalFileURL,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DocumentsStruct(
      status: status,
      createdAt: createdAt,
      name: name,
      fileName: fileName,
      fileURL: fileURL,
      originalFileURL: originalFileURL,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DocumentsStruct? updateDocumentsStruct(
  DocumentsStruct? documents, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    documents
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDocumentsStructData(
  Map<String, dynamic> firestoreData,
  DocumentsStruct? documents,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (documents == null) {
    return;
  }
  if (documents.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && documents.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final documentsData = getDocumentsFirestoreData(documents, forFieldValue);
  final nestedData = documentsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = documents.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDocumentsFirestoreData(
  DocumentsStruct? documents, [
  bool forFieldValue = false,
]) {
  if (documents == null) {
    return {};
  }
  final firestoreData = mapToFirestore(documents.toMap());

  // Add any Firestore field values
  mapToFirestore(documents.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDocumentsListFirestoreData(
  List<DocumentsStruct>? documentss,
) =>
    documentss?.map((e) => getDocumentsFirestoreData(e, true)).toList() ?? [];
