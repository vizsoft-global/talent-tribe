// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class JobViewUserListStruct extends FFFirebaseStruct {
  JobViewUserListStruct({
    DateTime? createdAt,
    DocumentReference? userRef,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _createdAt = createdAt,
        _userRef = userRef,
        super(firestoreUtilData);

  // "CreatedAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  set createdAt(DateTime? val) => _createdAt = val;

  bool hasCreatedAt() => _createdAt != null;

  // "UserRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  set userRef(DocumentReference? val) => _userRef = val;

  bool hasUserRef() => _userRef != null;

  static JobViewUserListStruct fromMap(Map<String, dynamic> data) =>
      JobViewUserListStruct(
        createdAt: data['CreatedAt'] as DateTime?,
        userRef: data['UserRef'] as DocumentReference?,
      );

  static JobViewUserListStruct? maybeFromMap(dynamic data) => data is Map
      ? JobViewUserListStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'CreatedAt': _createdAt,
        'UserRef': _userRef,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'CreatedAt': serializeParam(
          _createdAt,
          ParamType.DateTime,
        ),
        'UserRef': serializeParam(
          _userRef,
          ParamType.DocumentReference,
        ),
      }.withoutNulls;

  static JobViewUserListStruct fromSerializableMap(Map<String, dynamic> data) =>
      JobViewUserListStruct(
        createdAt: deserializeParam(
          data['CreatedAt'],
          ParamType.DateTime,
          false,
        ),
        userRef: deserializeParam(
          data['UserRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['users'],
        ),
      );

  @override
  String toString() => 'JobViewUserListStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is JobViewUserListStruct &&
        createdAt == other.createdAt &&
        userRef == other.userRef;
  }

  @override
  int get hashCode => const ListEquality().hash([createdAt, userRef]);
}

JobViewUserListStruct createJobViewUserListStruct({
  DateTime? createdAt,
  DocumentReference? userRef,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    JobViewUserListStruct(
      createdAt: createdAt,
      userRef: userRef,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

JobViewUserListStruct? updateJobViewUserListStruct(
  JobViewUserListStruct? jobViewUserList, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    jobViewUserList
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addJobViewUserListStructData(
  Map<String, dynamic> firestoreData,
  JobViewUserListStruct? jobViewUserList,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (jobViewUserList == null) {
    return;
  }
  if (jobViewUserList.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && jobViewUserList.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final jobViewUserListData =
      getJobViewUserListFirestoreData(jobViewUserList, forFieldValue);
  final nestedData =
      jobViewUserListData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = jobViewUserList.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getJobViewUserListFirestoreData(
  JobViewUserListStruct? jobViewUserList, [
  bool forFieldValue = false,
]) {
  if (jobViewUserList == null) {
    return {};
  }
  final firestoreData = mapToFirestore(jobViewUserList.toMap());

  // Add any Firestore field values
  mapToFirestore(jobViewUserList.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getJobViewUserListListFirestoreData(
  List<JobViewUserListStruct>? jobViewUserLists,
) =>
    jobViewUserLists
        ?.map((e) => getJobViewUserListFirestoreData(e, true))
        .toList() ??
    [];
