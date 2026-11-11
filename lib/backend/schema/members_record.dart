import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MembersRecord extends FirestoreRecord {
  MembersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "CreatedAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "UserRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "MemberID" field.
  String? _memberID;
  String get memberID => _memberID ?? '';
  bool hasMemberID() => _memberID != null;

  // "User_info" field.
  MemberDetailsStruct? _userInfo;
  MemberDetailsStruct get userInfo => _userInfo ?? MemberDetailsStruct();
  bool hasUserInfo() => _userInfo != null;

  // "StartDate" field.
  DateTime? _startDate;
  DateTime? get startDate => _startDate;
  bool hasStartDate() => _startDate != null;

  // "EndDate" field.
  DateTime? _endDate;
  DateTime? get endDate => _endDate;
  bool hasEndDate() => _endDate != null;

  // "PresentPlanInfo" field.
  List<PlanStruct>? _presentPlanInfo;
  List<PlanStruct> get presentPlanInfo => _presentPlanInfo ?? const [];
  bool hasPresentPlanInfo() => _presentPlanInfo != null;

  void _initializeFields() {
    _status = snapshotData['Status'] as String?;
    _createdAt = snapshotData['CreatedAt'] as DateTime?;
    _userRef = snapshotData['UserRef'] as DocumentReference?;
    _memberID = snapshotData['MemberID'] as String?;
    _userInfo = snapshotData['User_info'] is MemberDetailsStruct
        ? snapshotData['User_info']
        : MemberDetailsStruct.maybeFromMap(snapshotData['User_info']);
    _startDate = snapshotData['StartDate'] as DateTime?;
    _endDate = snapshotData['EndDate'] as DateTime?;
    _presentPlanInfo = getStructList(
      snapshotData['PresentPlanInfo'],
      PlanStruct.fromMap,
    );
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Members');

  static Stream<MembersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MembersRecord.fromSnapshot(s));

  static Future<MembersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MembersRecord.fromSnapshot(s));

  static MembersRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MembersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MembersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MembersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MembersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MembersRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createMembersRecordData({
  String? status,
  DateTime? createdAt,
  DocumentReference? userRef,
  String? memberID,
  MemberDetailsStruct? userInfo,
  DateTime? startDate,
  DateTime? endDate,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Status': status,
      'CreatedAt': createdAt,
      'UserRef': userRef,
      'MemberID': memberID,
      'User_info': MemberDetailsStruct().toMap(),
      'StartDate': startDate,
      'EndDate': endDate,
    }.withoutNulls,
  );

  // Handle nested data for "User_info" field.
  addMemberDetailsStructData(firestoreData, userInfo, 'User_info');

  return firestoreData;
}

class MembersRecordDocumentEquality implements Equality<MembersRecord> {
  const MembersRecordDocumentEquality();

  @override
  bool equals(MembersRecord? e1, MembersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.status == e2?.status &&
        e1?.createdAt == e2?.createdAt &&
        e1?.userRef == e2?.userRef &&
        e1?.memberID == e2?.memberID &&
        e1?.userInfo == e2?.userInfo &&
        e1?.startDate == e2?.startDate &&
        e1?.endDate == e2?.endDate &&
        listEquality.equals(e1?.presentPlanInfo, e2?.presentPlanInfo);
  }

  @override
  int hash(MembersRecord? e) => const ListEquality().hash([
        e?.status,
        e?.createdAt,
        e?.userRef,
        e?.memberID,
        e?.userInfo,
        e?.startDate,
        e?.endDate,
        const ListEquality().hash(e?.presentPlanInfo)
      ]);

  @override
  bool isValidKey(Object? o) => o is MembersRecord;
}
