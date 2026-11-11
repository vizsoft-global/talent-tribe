import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SkillRecord extends FirestoreRecord {
  SkillRecord._(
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

  // "SkillID" field.
  String? _skillID;
  String get skillID => _skillID ?? '';
  bool hasSkillID() => _skillID != null;

  // "Name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "Description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  void _initializeFields() {
    _status = snapshotData['Status'] as String?;
    _createdAt = snapshotData['CreatedAt'] as DateTime?;
    _skillID = snapshotData['SkillID'] as String?;
    _name = snapshotData['Name'] as String?;
    _description = snapshotData['Description'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Skill');

  static Stream<SkillRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SkillRecord.fromSnapshot(s));

  static Future<SkillRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SkillRecord.fromSnapshot(s));

  static SkillRecord fromSnapshot(DocumentSnapshot snapshot) => SkillRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SkillRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SkillRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SkillRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SkillRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createSkillRecordData({
  String? status,
  DateTime? createdAt,
  String? skillID,
  String? name,
  String? description,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Status': status,
      'CreatedAt': createdAt,
      'SkillID': skillID,
      'Name': name,
      'Description': description,
    }.withoutNulls,
  );

  return firestoreData;
}

class SkillRecordDocumentEquality implements Equality<SkillRecord> {
  const SkillRecordDocumentEquality();

  @override
  bool equals(SkillRecord? e1, SkillRecord? e2) {
    return e1?.status == e2?.status &&
        e1?.createdAt == e2?.createdAt &&
        e1?.skillID == e2?.skillID &&
        e1?.name == e2?.name &&
        e1?.description == e2?.description;
  }

  @override
  int hash(SkillRecord? e) => const ListEquality()
      .hash([e?.status, e?.createdAt, e?.skillID, e?.name, e?.description]);

  @override
  bool isValidKey(Object? o) => o is SkillRecord;
}
