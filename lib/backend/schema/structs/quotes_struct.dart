// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class QuotesStruct extends FFFirebaseStruct {
  QuotesStruct({
    String? status,
    DateTime? createdAt,
    String? message,
    String? author,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _status = status,
        _createdAt = createdAt,
        _message = message,
        _author = author,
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

  // "Message" field.
  String? _message;
  String get message => _message ?? '';
  set message(String? val) => _message = val;

  bool hasMessage() => _message != null;

  // "Author" field.
  String? _author;
  String get author => _author ?? '';
  set author(String? val) => _author = val;

  bool hasAuthor() => _author != null;

  static QuotesStruct fromMap(Map<String, dynamic> data) => QuotesStruct(
        status: data['Status'] as String?,
        createdAt: data['CreatedAt'] as DateTime?,
        message: data['Message'] as String?,
        author: data['Author'] as String?,
      );

  static QuotesStruct? maybeFromMap(dynamic data) =>
      data is Map ? QuotesStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'Status': _status,
        'CreatedAt': _createdAt,
        'Message': _message,
        'Author': _author,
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
        'Message': serializeParam(
          _message,
          ParamType.String,
        ),
        'Author': serializeParam(
          _author,
          ParamType.String,
        ),
      }.withoutNulls;

  static QuotesStruct fromSerializableMap(Map<String, dynamic> data) =>
      QuotesStruct(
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
        message: deserializeParam(
          data['Message'],
          ParamType.String,
          false,
        ),
        author: deserializeParam(
          data['Author'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'QuotesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is QuotesStruct &&
        status == other.status &&
        createdAt == other.createdAt &&
        message == other.message &&
        author == other.author;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([status, createdAt, message, author]);
}

QuotesStruct createQuotesStruct({
  String? status,
  DateTime? createdAt,
  String? message,
  String? author,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    QuotesStruct(
      status: status,
      createdAt: createdAt,
      message: message,
      author: author,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

QuotesStruct? updateQuotesStruct(
  QuotesStruct? quotes, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    quotes
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addQuotesStructData(
  Map<String, dynamic> firestoreData,
  QuotesStruct? quotes,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (quotes == null) {
    return;
  }
  if (quotes.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && quotes.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final quotesData = getQuotesFirestoreData(quotes, forFieldValue);
  final nestedData = quotesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = quotes.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getQuotesFirestoreData(
  QuotesStruct? quotes, [
  bool forFieldValue = false,
]) {
  if (quotes == null) {
    return {};
  }
  final firestoreData = mapToFirestore(quotes.toMap());

  // Add any Firestore field values
  mapToFirestore(quotes.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getQuotesListFirestoreData(
  List<QuotesStruct>? quotess,
) =>
    quotess?.map((e) => getQuotesFirestoreData(e, true)).toList() ?? [];
