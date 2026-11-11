// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class JobNotificationStruct extends FFFirebaseStruct {
  JobNotificationStruct({
    DateTime? createdAt,
    DocumentReference? notifiedBy,
    List<DocumentReference>? userRefList,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _createdAt = createdAt,
        _notifiedBy = notifiedBy,
        _userRefList = userRefList,
        super(firestoreUtilData);

  // "CreatedAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  set createdAt(DateTime? val) => _createdAt = val;

  bool hasCreatedAt() => _createdAt != null;

  // "NotifiedBy" field.
  DocumentReference? _notifiedBy;
  DocumentReference? get notifiedBy => _notifiedBy;
  set notifiedBy(DocumentReference? val) => _notifiedBy = val;

  bool hasNotifiedBy() => _notifiedBy != null;

  // "UserRefList" field.
  List<DocumentReference>? _userRefList;
  List<DocumentReference> get userRefList => _userRefList ?? const [];
  set userRefList(List<DocumentReference>? val) => _userRefList = val;

  void updateUserRefList(Function(List<DocumentReference>) updateFn) {
    updateFn(_userRefList ??= []);
  }

  bool hasUserRefList() => _userRefList != null;

  static JobNotificationStruct fromMap(Map<String, dynamic> data) =>
      JobNotificationStruct(
        createdAt: data['CreatedAt'] as DateTime?,
        notifiedBy: data['NotifiedBy'] as DocumentReference?,
        userRefList: getDataList(data['UserRefList']),
      );

  static JobNotificationStruct? maybeFromMap(dynamic data) => data is Map
      ? JobNotificationStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'CreatedAt': _createdAt,
        'NotifiedBy': _notifiedBy,
        'UserRefList': _userRefList,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'CreatedAt': serializeParam(
          _createdAt,
          ParamType.DateTime,
        ),
        'NotifiedBy': serializeParam(
          _notifiedBy,
          ParamType.DocumentReference,
        ),
        'UserRefList': serializeParam(
          _userRefList,
          ParamType.DocumentReference,
          isList: true,
        ),
      }.withoutNulls;

  static JobNotificationStruct fromSerializableMap(Map<String, dynamic> data) =>
      JobNotificationStruct(
        createdAt: deserializeParam(
          data['CreatedAt'],
          ParamType.DateTime,
          false,
        ),
        notifiedBy: deserializeParam(
          data['NotifiedBy'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['users'],
        ),
        userRefList: deserializeParam<DocumentReference>(
          data['UserRefList'],
          ParamType.DocumentReference,
          true,
          collectionNamePath: ['users'],
        ),
      );

  @override
  String toString() => 'JobNotificationStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is JobNotificationStruct &&
        createdAt == other.createdAt &&
        notifiedBy == other.notifiedBy &&
        listEquality.equals(userRefList, other.userRefList);
  }

  @override
  int get hashCode => const ListEquality()
      .hash([createdAt, notifiedBy, const ListEquality().hash(userRefList)]);
}

JobNotificationStruct createJobNotificationStruct({
  DateTime? createdAt,
  DocumentReference? notifiedBy,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    JobNotificationStruct(
      createdAt: createdAt,
      notifiedBy: notifiedBy,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

JobNotificationStruct? updateJobNotificationStruct(
  JobNotificationStruct? jobNotification, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    jobNotification
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addJobNotificationStructData(
  Map<String, dynamic> firestoreData,
  JobNotificationStruct? jobNotification,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (jobNotification == null) {
    return;
  }
  if (jobNotification.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && jobNotification.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final jobNotificationData =
      getJobNotificationFirestoreData(jobNotification, forFieldValue);
  final nestedData =
      jobNotificationData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = jobNotification.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getJobNotificationFirestoreData(
  JobNotificationStruct? jobNotification, [
  bool forFieldValue = false,
]) {
  if (jobNotification == null) {
    return {};
  }
  final firestoreData = mapToFirestore(jobNotification.toMap());

  // Add any Firestore field values
  mapToFirestore(jobNotification.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getJobNotificationListFirestoreData(
  List<JobNotificationStruct>? jobNotifications,
) =>
    jobNotifications
        ?.map((e) => getJobNotificationFirestoreData(e, true))
        .toList() ??
    [];
