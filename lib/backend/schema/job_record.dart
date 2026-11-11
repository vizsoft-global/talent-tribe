import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class JobRecord extends FirestoreRecord {
  JobRecord._(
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

  // "JobID" field.
  String? _jobID;
  String get jobID => _jobID ?? '';
  bool hasJobID() => _jobID != null;

  // "PosterImage" field.
  String? _posterImage;
  String get posterImage => _posterImage ?? '';
  bool hasPosterImage() => _posterImage != null;

  // "Job_Main" field.
  JobMainStruct? _jobMain;
  JobMainStruct get jobMain => _jobMain ?? JobMainStruct();
  bool hasJobMain() => _jobMain != null;

  // "Job_Description" field.
  JobDescriptionStruct? _jobDescription;
  JobDescriptionStruct get jobDescription =>
      _jobDescription ?? JobDescriptionStruct();
  bool hasJobDescription() => _jobDescription != null;

  // "Job_Company_Info" field.
  JobCompanyInfoStruct? _jobCompanyInfo;
  JobCompanyInfoStruct get jobCompanyInfo =>
      _jobCompanyInfo ?? JobCompanyInfoStruct();
  bool hasJobCompanyInfo() => _jobCompanyInfo != null;

  // "Job_Notification" field.
  JobNotificationStruct? _jobNotification;
  JobNotificationStruct get jobNotification =>
      _jobNotification ?? JobNotificationStruct();
  bool hasJobNotification() => _jobNotification != null;

  // "Job_View_UserList" field.
  JobViewUserListStruct? _jobViewUserList;
  JobViewUserListStruct get jobViewUserList =>
      _jobViewUserList ?? JobViewUserListStruct();
  bool hasJobViewUserList() => _jobViewUserList != null;

  void _initializeFields() {
    _status = snapshotData['Status'] as String?;
    _createdAt = snapshotData['CreatedAt'] as DateTime?;
    _jobID = snapshotData['JobID'] as String?;
    _posterImage = snapshotData['PosterImage'] as String?;
    _jobMain = snapshotData['Job_Main'] is JobMainStruct
        ? snapshotData['Job_Main']
        : JobMainStruct.maybeFromMap(snapshotData['Job_Main']);
    _jobDescription = snapshotData['Job_Description'] is JobDescriptionStruct
        ? snapshotData['Job_Description']
        : JobDescriptionStruct.maybeFromMap(snapshotData['Job_Description']);
    _jobCompanyInfo = snapshotData['Job_Company_Info'] is JobCompanyInfoStruct
        ? snapshotData['Job_Company_Info']
        : JobCompanyInfoStruct.maybeFromMap(snapshotData['Job_Company_Info']);
    _jobNotification = snapshotData['Job_Notification'] is JobNotificationStruct
        ? snapshotData['Job_Notification']
        : JobNotificationStruct.maybeFromMap(snapshotData['Job_Notification']);
    _jobViewUserList = snapshotData['Job_View_UserList']
            is JobViewUserListStruct
        ? snapshotData['Job_View_UserList']
        : JobViewUserListStruct.maybeFromMap(snapshotData['Job_View_UserList']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Job');

  static Stream<JobRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => JobRecord.fromSnapshot(s));

  static Future<JobRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => JobRecord.fromSnapshot(s));

  static JobRecord fromSnapshot(DocumentSnapshot snapshot) => JobRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static JobRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      JobRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'JobRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is JobRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createJobRecordData({
  String? status,
  DateTime? createdAt,
  String? jobID,
  String? posterImage,
  JobMainStruct? jobMain,
  JobDescriptionStruct? jobDescription,
  JobCompanyInfoStruct? jobCompanyInfo,
  JobNotificationStruct? jobNotification,
  JobViewUserListStruct? jobViewUserList,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Status': status,
      'CreatedAt': createdAt,
      'JobID': jobID,
      'PosterImage': posterImage,
      'Job_Main': JobMainStruct().toMap(),
      'Job_Description': JobDescriptionStruct().toMap(),
      'Job_Company_Info': JobCompanyInfoStruct().toMap(),
      'Job_Notification': JobNotificationStruct().toMap(),
      'Job_View_UserList': JobViewUserListStruct().toMap(),
    }.withoutNulls,
  );

  // Handle nested data for "Job_Main" field.
  addJobMainStructData(firestoreData, jobMain, 'Job_Main');

  // Handle nested data for "Job_Description" field.
  addJobDescriptionStructData(firestoreData, jobDescription, 'Job_Description');

  // Handle nested data for "Job_Company_Info" field.
  addJobCompanyInfoStructData(
      firestoreData, jobCompanyInfo, 'Job_Company_Info');

  // Handle nested data for "Job_Notification" field.
  addJobNotificationStructData(
      firestoreData, jobNotification, 'Job_Notification');

  // Handle nested data for "Job_View_UserList" field.
  addJobViewUserListStructData(
      firestoreData, jobViewUserList, 'Job_View_UserList');

  return firestoreData;
}

class JobRecordDocumentEquality implements Equality<JobRecord> {
  const JobRecordDocumentEquality();

  @override
  bool equals(JobRecord? e1, JobRecord? e2) {
    return e1?.status == e2?.status &&
        e1?.createdAt == e2?.createdAt &&
        e1?.jobID == e2?.jobID &&
        e1?.posterImage == e2?.posterImage &&
        e1?.jobMain == e2?.jobMain &&
        e1?.jobDescription == e2?.jobDescription &&
        e1?.jobCompanyInfo == e2?.jobCompanyInfo &&
        e1?.jobNotification == e2?.jobNotification &&
        e1?.jobViewUserList == e2?.jobViewUserList;
  }

  @override
  int hash(JobRecord? e) => const ListEquality().hash([
        e?.status,
        e?.createdAt,
        e?.jobID,
        e?.posterImage,
        e?.jobMain,
        e?.jobDescription,
        e?.jobCompanyInfo,
        e?.jobNotification,
        e?.jobViewUserList
      ]);

  @override
  bool isValidKey(Object? o) => o is JobRecord;
}
