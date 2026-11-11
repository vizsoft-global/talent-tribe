import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "MemberStatus" field.
  bool? _memberStatus;
  bool get memberStatus => _memberStatus ?? false;
  bool hasMemberStatus() => _memberStatus != null;

  // "Status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "Personal" field.
  PersonalStruct? _personal;
  PersonalStruct get personal => _personal ?? PersonalStruct();
  bool hasPersonal() => _personal != null;

  // "Langauge" field.
  List<LanguageStruct>? _langauge;
  List<LanguageStruct> get langauge => _langauge ?? const [];
  bool hasLangauge() => _langauge != null;

  // "Address" field.
  List<AddressStruct>? _address;
  List<AddressStruct> get address => _address ?? const [];
  bool hasAddress() => _address != null;

  // "Skills" field.
  List<SkillsStruct>? _skills;
  List<SkillsStruct> get skills => _skills ?? const [];
  bool hasSkills() => _skills != null;

  // "Education" field.
  List<EducationStruct>? _education;
  List<EducationStruct> get education => _education ?? const [];
  bool hasEducation() => _education != null;

  // "Experince" field.
  List<ExperinceStruct>? _experince;
  List<ExperinceStruct> get experince => _experince ?? const [];
  bool hasExperince() => _experince != null;

  // "Certificates" field.
  List<CerificatesStruct>? _certificates;
  List<CerificatesStruct> get certificates => _certificates ?? const [];
  bool hasCertificates() => _certificates != null;

  // "Documents" field.
  List<DocumentsStruct>? _documents;
  List<DocumentsStruct> get documents => _documents ?? const [];
  bool hasDocuments() => _documents != null;

  // "Password" field.
  String? _password;
  String get password => _password ?? '';
  bool hasPassword() => _password != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "user_role" field.
  String? _userRole;
  String get userRole => _userRole ?? '';
  bool hasUserRole() => _userRole != null;

  // "user_current_info" field.
  UserLocationsStruct? _userCurrentInfo;
  UserLocationsStruct get userCurrentInfo =>
      _userCurrentInfo ?? UserLocationsStruct();
  bool hasUserCurrentInfo() => _userCurrentInfo != null;

  // "user_prefer_location_list" field.
  List<UserLocationsStruct>? _userPreferLocationList;
  List<UserLocationsStruct> get userPreferLocationList =>
      _userPreferLocationList ?? const [];
  bool hasUserPreferLocationList() => _userPreferLocationList != null;

  // "user_membership_id" field.
  String? _userMembershipId;
  String get userMembershipId => _userMembershipId ?? '';
  bool hasUserMembershipId() => _userMembershipId != null;

  // "profile_completed_status" field.
  bool? _profileCompletedStatus;
  bool get profileCompletedStatus => _profileCompletedStatus ?? false;
  bool hasProfileCompletedStatus() => _profileCompletedStatus != null;

  // "working_status" field.
  WorkingStatusStruct? _workingStatus;
  WorkingStatusStruct get workingStatus =>
      _workingStatus ?? WorkingStatusStruct();
  bool hasWorkingStatus() => _workingStatus != null;

  // "higher_education" field.
  EducationStruct? _higherEducation;
  EducationStruct get higherEducation => _higherEducation ?? EducationStruct();
  bool hasHigherEducation() => _higherEducation != null;

  // "UserID" field.
  String? _userID;
  String get userID => _userID ?? '';
  bool hasUserID() => _userID != null;

  // "user_info" field.
  UserRelatedInfoStruct? _userInfo;
  UserRelatedInfoStruct get userInfo => _userInfo ?? UserRelatedInfoStruct();
  bool hasUserInfo() => _userInfo != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _memberStatus = snapshotData['MemberStatus'] as bool?;
    _status = snapshotData['Status'] as String?;
    _personal = snapshotData['Personal'] is PersonalStruct
        ? snapshotData['Personal']
        : PersonalStruct.maybeFromMap(snapshotData['Personal']);
    _langauge = getStructList(
      snapshotData['Langauge'],
      LanguageStruct.fromMap,
    );
    _address = getStructList(
      snapshotData['Address'],
      AddressStruct.fromMap,
    );
    _skills = getStructList(
      snapshotData['Skills'],
      SkillsStruct.fromMap,
    );
    _education = getStructList(
      snapshotData['Education'],
      EducationStruct.fromMap,
    );
    _experince = getStructList(
      snapshotData['Experince'],
      ExperinceStruct.fromMap,
    );
    _certificates = getStructList(
      snapshotData['Certificates'],
      CerificatesStruct.fromMap,
    );
    _documents = getStructList(
      snapshotData['Documents'],
      DocumentsStruct.fromMap,
    );
    _password = snapshotData['Password'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _userRole = snapshotData['user_role'] as String?;
    _userCurrentInfo = snapshotData['user_current_info'] is UserLocationsStruct
        ? snapshotData['user_current_info']
        : UserLocationsStruct.maybeFromMap(snapshotData['user_current_info']);
    _userPreferLocationList = getStructList(
      snapshotData['user_prefer_location_list'],
      UserLocationsStruct.fromMap,
    );
    _userMembershipId = snapshotData['user_membership_id'] as String?;
    _profileCompletedStatus = snapshotData['profile_completed_status'] as bool?;
    _workingStatus = snapshotData['working_status'] is WorkingStatusStruct
        ? snapshotData['working_status']
        : WorkingStatusStruct.maybeFromMap(snapshotData['working_status']);
    _higherEducation = snapshotData['higher_education'] is EducationStruct
        ? snapshotData['higher_education']
        : EducationStruct.maybeFromMap(snapshotData['higher_education']);
    _userID = snapshotData['UserID'] as String?;
    _userInfo = snapshotData['user_info'] is UserRelatedInfoStruct
        ? snapshotData['user_info']
        : UserRelatedInfoStruct.maybeFromMap(snapshotData['user_info']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  String? phoneNumber,
  bool? memberStatus,
  String? status,
  PersonalStruct? personal,
  String? password,
  DateTime? createdTime,
  String? userRole,
  UserLocationsStruct? userCurrentInfo,
  String? userMembershipId,
  bool? profileCompletedStatus,
  WorkingStatusStruct? workingStatus,
  EducationStruct? higherEducation,
  String? userID,
  UserRelatedInfoStruct? userInfo,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'phone_number': phoneNumber,
      'MemberStatus': memberStatus,
      'Status': status,
      'Personal': PersonalStruct().toMap(),
      'Password': password,
      'created_time': createdTime,
      'user_role': userRole,
      'user_current_info': UserLocationsStruct().toMap(),
      'user_membership_id': userMembershipId,
      'profile_completed_status': profileCompletedStatus,
      'working_status': WorkingStatusStruct().toMap(),
      'higher_education': EducationStruct().toMap(),
      'UserID': userID,
      'user_info': UserRelatedInfoStruct().toMap(),
    }.withoutNulls,
  );

  // Handle nested data for "Personal" field.
  addPersonalStructData(firestoreData, personal, 'Personal');

  // Handle nested data for "user_current_info" field.
  addUserLocationsStructData(
      firestoreData, userCurrentInfo, 'user_current_info');

  // Handle nested data for "working_status" field.
  addWorkingStatusStructData(firestoreData, workingStatus, 'working_status');

  // Handle nested data for "higher_education" field.
  addEducationStructData(firestoreData, higherEducation, 'higher_education');

  // Handle nested data for "user_info" field.
  addUserRelatedInfoStructData(firestoreData, userInfo, 'user_info');

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.memberStatus == e2?.memberStatus &&
        e1?.status == e2?.status &&
        e1?.personal == e2?.personal &&
        listEquality.equals(e1?.langauge, e2?.langauge) &&
        listEquality.equals(e1?.address, e2?.address) &&
        listEquality.equals(e1?.skills, e2?.skills) &&
        listEquality.equals(e1?.education, e2?.education) &&
        listEquality.equals(e1?.experince, e2?.experince) &&
        listEquality.equals(e1?.certificates, e2?.certificates) &&
        listEquality.equals(e1?.documents, e2?.documents) &&
        e1?.password == e2?.password &&
        e1?.createdTime == e2?.createdTime &&
        e1?.userRole == e2?.userRole &&
        e1?.userCurrentInfo == e2?.userCurrentInfo &&
        listEquality.equals(
            e1?.userPreferLocationList, e2?.userPreferLocationList) &&
        e1?.userMembershipId == e2?.userMembershipId &&
        e1?.profileCompletedStatus == e2?.profileCompletedStatus &&
        e1?.workingStatus == e2?.workingStatus &&
        e1?.higherEducation == e2?.higherEducation &&
        e1?.userID == e2?.userID &&
        e1?.userInfo == e2?.userInfo;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.phoneNumber,
        e?.memberStatus,
        e?.status,
        e?.personal,
        const ListEquality().hash(e?.langauge),
        const ListEquality().hash(e?.address),
        const ListEquality().hash(e?.skills),
        const ListEquality().hash(e?.education),
        const ListEquality().hash(e?.experince),
        const ListEquality().hash(e?.certificates),
        const ListEquality().hash(e?.documents),
        e?.password,
        e?.createdTime,
        e?.userRole,
        e?.userCurrentInfo,
        const ListEquality().hash(e?.userPreferLocationList),
        e?.userMembershipId,
        e?.profileCompletedStatus,
        e?.workingStatus,
        e?.higherEducation,
        e?.userID,
        e?.userInfo
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
