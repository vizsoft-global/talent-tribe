import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class IDMapRecord extends FirestoreRecord {
  IDMapRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "UserID" field.
  int? _userID;
  int get userID => _userID ?? 0;
  bool hasUserID() => _userID != null;

  // "MemberID" field.
  int? _memberID;
  int get memberID => _memberID ?? 0;
  bool hasMemberID() => _memberID != null;

  // "JobID" field.
  int? _jobID;
  int get jobID => _jobID ?? 0;
  bool hasJobID() => _jobID != null;

  // "CompanyID" field.
  int? _companyID;
  int get companyID => _companyID ?? 0;
  bool hasCompanyID() => _companyID != null;

  // "PlanID" field.
  int? _planID;
  int get planID => _planID ?? 0;
  bool hasPlanID() => _planID != null;

  // "OrderID" field.
  int? _orderID;
  int get orderID => _orderID ?? 0;
  bool hasOrderID() => _orderID != null;

  // "ResumeID" field.
  int? _resumeID;
  int get resumeID => _resumeID ?? 0;
  bool hasResumeID() => _resumeID != null;

  // "ApplicationID" field.
  int? _applicationID;
  int get applicationID => _applicationID ?? 0;
  bool hasApplicationID() => _applicationID != null;

  void _initializeFields() {
    _type = snapshotData['Type'] as String?;
    _userID = castToType<int>(snapshotData['UserID']);
    _memberID = castToType<int>(snapshotData['MemberID']);
    _jobID = castToType<int>(snapshotData['JobID']);
    _companyID = castToType<int>(snapshotData['CompanyID']);
    _planID = castToType<int>(snapshotData['PlanID']);
    _orderID = castToType<int>(snapshotData['OrderID']);
    _resumeID = castToType<int>(snapshotData['ResumeID']);
    _applicationID = castToType<int>(snapshotData['ApplicationID']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('ID_Map');

  static Stream<IDMapRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => IDMapRecord.fromSnapshot(s));

  static Future<IDMapRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => IDMapRecord.fromSnapshot(s));

  static IDMapRecord fromSnapshot(DocumentSnapshot snapshot) => IDMapRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static IDMapRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      IDMapRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'IDMapRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is IDMapRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createIDMapRecordData({
  String? type,
  int? userID,
  int? memberID,
  int? jobID,
  int? companyID,
  int? planID,
  int? orderID,
  int? resumeID,
  int? applicationID,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Type': type,
      'UserID': userID,
      'MemberID': memberID,
      'JobID': jobID,
      'CompanyID': companyID,
      'PlanID': planID,
      'OrderID': orderID,
      'ResumeID': resumeID,
      'ApplicationID': applicationID,
    }.withoutNulls,
  );

  return firestoreData;
}

class IDMapRecordDocumentEquality implements Equality<IDMapRecord> {
  const IDMapRecordDocumentEquality();

  @override
  bool equals(IDMapRecord? e1, IDMapRecord? e2) {
    return e1?.type == e2?.type &&
        e1?.userID == e2?.userID &&
        e1?.memberID == e2?.memberID &&
        e1?.jobID == e2?.jobID &&
        e1?.companyID == e2?.companyID &&
        e1?.planID == e2?.planID &&
        e1?.orderID == e2?.orderID &&
        e1?.resumeID == e2?.resumeID &&
        e1?.applicationID == e2?.applicationID;
  }

  @override
  int hash(IDMapRecord? e) => const ListEquality().hash([
        e?.type,
        e?.userID,
        e?.memberID,
        e?.jobID,
        e?.companyID,
        e?.planID,
        e?.orderID,
        e?.resumeID,
        e?.applicationID
      ]);

  @override
  bool isValidKey(Object? o) => o is IDMapRecord;
}
