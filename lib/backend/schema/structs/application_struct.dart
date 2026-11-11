// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ApplicationStruct extends FFFirebaseStruct {
  ApplicationStruct({
    String? status,
    DateTime? createdAt,
    String? applicationID,
    String? jobID,
    DocumentReference? userRef,
    String? memberID,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _status = status,
        _createdAt = createdAt,
        _applicationID = applicationID,
        _jobID = jobID,
        _userRef = userRef,
        _memberID = memberID,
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

  // "ApplicationID" field.
  String? _applicationID;
  String get applicationID => _applicationID ?? '';
  set applicationID(String? val) => _applicationID = val;

  bool hasApplicationID() => _applicationID != null;

  // "JobID" field.
  String? _jobID;
  String get jobID => _jobID ?? '';
  set jobID(String? val) => _jobID = val;

  bool hasJobID() => _jobID != null;

  // "UserRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  set userRef(DocumentReference? val) => _userRef = val;

  bool hasUserRef() => _userRef != null;

  // "MemberID" field.
  String? _memberID;
  String get memberID => _memberID ?? '';
  set memberID(String? val) => _memberID = val;

  bool hasMemberID() => _memberID != null;

  static ApplicationStruct fromMap(Map<String, dynamic> data) =>
      ApplicationStruct(
        status: data['Status'] as String?,
        createdAt: data['CreatedAt'] as DateTime?,
        applicationID: data['ApplicationID'] as String?,
        jobID: data['JobID'] as String?,
        userRef: data['UserRef'] as DocumentReference?,
        memberID: data['MemberID'] as String?,
      );

  static ApplicationStruct? maybeFromMap(dynamic data) => data is Map
      ? ApplicationStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Status': _status,
        'CreatedAt': _createdAt,
        'ApplicationID': _applicationID,
        'JobID': _jobID,
        'UserRef': _userRef,
        'MemberID': _memberID,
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
        'ApplicationID': serializeParam(
          _applicationID,
          ParamType.String,
        ),
        'JobID': serializeParam(
          _jobID,
          ParamType.String,
        ),
        'UserRef': serializeParam(
          _userRef,
          ParamType.DocumentReference,
        ),
        'MemberID': serializeParam(
          _memberID,
          ParamType.String,
        ),
      }.withoutNulls;

  static ApplicationStruct fromSerializableMap(Map<String, dynamic> data) =>
      ApplicationStruct(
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
        applicationID: deserializeParam(
          data['ApplicationID'],
          ParamType.String,
          false,
        ),
        jobID: deserializeParam(
          data['JobID'],
          ParamType.String,
          false,
        ),
        userRef: deserializeParam(
          data['UserRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['users'],
        ),
        memberID: deserializeParam(
          data['MemberID'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ApplicationStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ApplicationStruct &&
        status == other.status &&
        createdAt == other.createdAt &&
        applicationID == other.applicationID &&
        jobID == other.jobID &&
        userRef == other.userRef &&
        memberID == other.memberID;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([status, createdAt, applicationID, jobID, userRef, memberID]);
}

ApplicationStruct createApplicationStruct({
  String? status,
  DateTime? createdAt,
  String? applicationID,
  String? jobID,
  DocumentReference? userRef,
  String? memberID,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ApplicationStruct(
      status: status,
      createdAt: createdAt,
      applicationID: applicationID,
      jobID: jobID,
      userRef: userRef,
      memberID: memberID,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ApplicationStruct? updateApplicationStruct(
  ApplicationStruct? application, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    application
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addApplicationStructData(
  Map<String, dynamic> firestoreData,
  ApplicationStruct? application,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (application == null) {
    return;
  }
  if (application.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && application.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final applicationData =
      getApplicationFirestoreData(application, forFieldValue);
  final nestedData =
      applicationData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = application.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getApplicationFirestoreData(
  ApplicationStruct? application, [
  bool forFieldValue = false,
]) {
  if (application == null) {
    return {};
  }
  final firestoreData = mapToFirestore(application.toMap());

  // Add any Firestore field values
  mapToFirestore(application.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getApplicationListFirestoreData(
  List<ApplicationStruct>? applications,
) =>
    applications?.map((e) => getApplicationFirestoreData(e, true)).toList() ??
    [];
