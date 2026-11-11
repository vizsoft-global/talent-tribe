// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsercreationStruct extends FFFirebaseStruct {
  UsercreationStruct({
    String? uploadResumePDFInfo,
    DateTime? uploadResumePDFtime,
    String? uploadResumeOriginalUrl,
    PersonalStruct? personal,
    List<EducationStruct>? education,
    List<ExperinceStruct>? experinces,
    List<LanguageStruct>? langauges,
    List<SkillsStruct>? skills,
    AddressStruct? address,
    List<DocumentsStruct>? document,
    UserLocationsStruct? userLocation,
    LocationListStruct? userLocationPreferenceList,
    List<UserLocationsStruct>? userPreferenceList,
    WorkingStatusStruct? workingStatus,
    EducationStruct? highestEducation,
    String? dateFromCV,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _uploadResumePDFInfo = uploadResumePDFInfo,
        _uploadResumePDFtime = uploadResumePDFtime,
        _uploadResumeOriginalUrl = uploadResumeOriginalUrl,
        _personal = personal,
        _education = education,
        _experinces = experinces,
        _langauges = langauges,
        _skills = skills,
        _address = address,
        _document = document,
        _userLocation = userLocation,
        _userLocationPreferenceList = userLocationPreferenceList,
        _userPreferenceList = userPreferenceList,
        _workingStatus = workingStatus,
        _highestEducation = highestEducation,
        _dateFromCV = dateFromCV,
        super(firestoreUtilData);

  // "UploadResumePDFInfo" field.
  String? _uploadResumePDFInfo;
  String get uploadResumePDFInfo => _uploadResumePDFInfo ?? '';
  set uploadResumePDFInfo(String? val) => _uploadResumePDFInfo = val;

  bool hasUploadResumePDFInfo() => _uploadResumePDFInfo != null;

  // "UploadResumePDFtime" field.
  DateTime? _uploadResumePDFtime;
  DateTime? get uploadResumePDFtime => _uploadResumePDFtime;
  set uploadResumePDFtime(DateTime? val) => _uploadResumePDFtime = val;

  bool hasUploadResumePDFtime() => _uploadResumePDFtime != null;

  // "UploadResumeOriginalUrl" field.
  String? _uploadResumeOriginalUrl;
  String get uploadResumeOriginalUrl => _uploadResumeOriginalUrl ?? '';
  set uploadResumeOriginalUrl(String? val) => _uploadResumeOriginalUrl = val;

  bool hasUploadResumeOriginalUrl() => _uploadResumeOriginalUrl != null;

  // "personal" field.
  PersonalStruct? _personal;
  PersonalStruct get personal => _personal ?? PersonalStruct();
  set personal(PersonalStruct? val) => _personal = val;

  void updatePersonal(Function(PersonalStruct) updateFn) {
    updateFn(_personal ??= PersonalStruct());
  }

  bool hasPersonal() => _personal != null;

  // "Education" field.
  List<EducationStruct>? _education;
  List<EducationStruct> get education => _education ?? const [];
  set education(List<EducationStruct>? val) => _education = val;

  void updateEducation(Function(List<EducationStruct>) updateFn) {
    updateFn(_education ??= []);
  }

  bool hasEducation() => _education != null;

  // "Experinces" field.
  List<ExperinceStruct>? _experinces;
  List<ExperinceStruct> get experinces => _experinces ?? const [];
  set experinces(List<ExperinceStruct>? val) => _experinces = val;

  void updateExperinces(Function(List<ExperinceStruct>) updateFn) {
    updateFn(_experinces ??= []);
  }

  bool hasExperinces() => _experinces != null;

  // "Langauges" field.
  List<LanguageStruct>? _langauges;
  List<LanguageStruct> get langauges => _langauges ?? const [];
  set langauges(List<LanguageStruct>? val) => _langauges = val;

  void updateLangauges(Function(List<LanguageStruct>) updateFn) {
    updateFn(_langauges ??= []);
  }

  bool hasLangauges() => _langauges != null;

  // "Skills" field.
  List<SkillsStruct>? _skills;
  List<SkillsStruct> get skills => _skills ?? const [];
  set skills(List<SkillsStruct>? val) => _skills = val;

  void updateSkills(Function(List<SkillsStruct>) updateFn) {
    updateFn(_skills ??= []);
  }

  bool hasSkills() => _skills != null;

  // "Address" field.
  AddressStruct? _address;
  AddressStruct get address => _address ?? AddressStruct();
  set address(AddressStruct? val) => _address = val;

  void updateAddress(Function(AddressStruct) updateFn) {
    updateFn(_address ??= AddressStruct());
  }

  bool hasAddress() => _address != null;

  // "Document" field.
  List<DocumentsStruct>? _document;
  List<DocumentsStruct> get document => _document ?? const [];
  set document(List<DocumentsStruct>? val) => _document = val;

  void updateDocument(Function(List<DocumentsStruct>) updateFn) {
    updateFn(_document ??= []);
  }

  bool hasDocument() => _document != null;

  // "UserLocation" field.
  UserLocationsStruct? _userLocation;
  UserLocationsStruct get userLocation =>
      _userLocation ?? UserLocationsStruct();
  set userLocation(UserLocationsStruct? val) => _userLocation = val;

  void updateUserLocation(Function(UserLocationsStruct) updateFn) {
    updateFn(_userLocation ??= UserLocationsStruct());
  }

  bool hasUserLocation() => _userLocation != null;

  // "UserLocationPreferenceList" field.
  LocationListStruct? _userLocationPreferenceList;
  LocationListStruct get userLocationPreferenceList =>
      _userLocationPreferenceList ?? LocationListStruct();
  set userLocationPreferenceList(LocationListStruct? val) =>
      _userLocationPreferenceList = val;

  void updateUserLocationPreferenceList(Function(LocationListStruct) updateFn) {
    updateFn(_userLocationPreferenceList ??= LocationListStruct());
  }

  bool hasUserLocationPreferenceList() => _userLocationPreferenceList != null;

  // "UserPreferenceList" field.
  List<UserLocationsStruct>? _userPreferenceList;
  List<UserLocationsStruct> get userPreferenceList =>
      _userPreferenceList ?? const [];
  set userPreferenceList(List<UserLocationsStruct>? val) =>
      _userPreferenceList = val;

  void updateUserPreferenceList(Function(List<UserLocationsStruct>) updateFn) {
    updateFn(_userPreferenceList ??= []);
  }

  bool hasUserPreferenceList() => _userPreferenceList != null;

  // "working_status" field.
  WorkingStatusStruct? _workingStatus;
  WorkingStatusStruct get workingStatus =>
      _workingStatus ?? WorkingStatusStruct();
  set workingStatus(WorkingStatusStruct? val) => _workingStatus = val;

  void updateWorkingStatus(Function(WorkingStatusStruct) updateFn) {
    updateFn(_workingStatus ??= WorkingStatusStruct());
  }

  bool hasWorkingStatus() => _workingStatus != null;

  // "highest_education" field.
  EducationStruct? _highestEducation;
  EducationStruct get highestEducation =>
      _highestEducation ?? EducationStruct();
  set highestEducation(EducationStruct? val) => _highestEducation = val;

  void updateHighestEducation(Function(EducationStruct) updateFn) {
    updateFn(_highestEducation ??= EducationStruct());
  }

  bool hasHighestEducation() => _highestEducation != null;

  // "dateFromCV" field.
  String? _dateFromCV;
  String get dateFromCV => _dateFromCV ?? '';
  set dateFromCV(String? val) => _dateFromCV = val;

  bool hasDateFromCV() => _dateFromCV != null;

  static UsercreationStruct fromMap(Map<String, dynamic> data) =>
      UsercreationStruct(
        uploadResumePDFInfo: data['UploadResumePDFInfo'] as String?,
        uploadResumePDFtime: data['UploadResumePDFtime'] as DateTime?,
        uploadResumeOriginalUrl: data['UploadResumeOriginalUrl'] as String?,
        personal: data['personal'] is PersonalStruct
            ? data['personal']
            : PersonalStruct.maybeFromMap(data['personal']),
        education: getStructList(
          data['Education'],
          EducationStruct.fromMap,
        ),
        experinces: getStructList(
          data['Experinces'],
          ExperinceStruct.fromMap,
        ),
        langauges: getStructList(
          data['Langauges'],
          LanguageStruct.fromMap,
        ),
        skills: getStructList(
          data['Skills'],
          SkillsStruct.fromMap,
        ),
        address: data['Address'] is AddressStruct
            ? data['Address']
            : AddressStruct.maybeFromMap(data['Address']),
        document: getStructList(
          data['Document'],
          DocumentsStruct.fromMap,
        ),
        userLocation: data['UserLocation'] is UserLocationsStruct
            ? data['UserLocation']
            : UserLocationsStruct.maybeFromMap(data['UserLocation']),
        userLocationPreferenceList:
            data['UserLocationPreferenceList'] is LocationListStruct
                ? data['UserLocationPreferenceList']
                : LocationListStruct.maybeFromMap(
                    data['UserLocationPreferenceList']),
        userPreferenceList: getStructList(
          data['UserPreferenceList'],
          UserLocationsStruct.fromMap,
        ),
        workingStatus: data['working_status'] is WorkingStatusStruct
            ? data['working_status']
            : WorkingStatusStruct.maybeFromMap(data['working_status']),
        highestEducation: data['highest_education'] is EducationStruct
            ? data['highest_education']
            : EducationStruct.maybeFromMap(data['highest_education']),
        dateFromCV: data['dateFromCV'] as String?,
      );

  static UsercreationStruct? maybeFromMap(dynamic data) => data is Map
      ? UsercreationStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'UploadResumePDFInfo': _uploadResumePDFInfo,
        'UploadResumePDFtime': _uploadResumePDFtime,
        'UploadResumeOriginalUrl': _uploadResumeOriginalUrl,
        'personal': _personal?.toMap(),
        'Education': _education?.map((e) => e.toMap()).toList(),
        'Experinces': _experinces?.map((e) => e.toMap()).toList(),
        'Langauges': _langauges?.map((e) => e.toMap()).toList(),
        'Skills': _skills?.map((e) => e.toMap()).toList(),
        'Address': _address?.toMap(),
        'Document': _document?.map((e) => e.toMap()).toList(),
        'UserLocation': _userLocation?.toMap(),
        'UserLocationPreferenceList': _userLocationPreferenceList?.toMap(),
        'UserPreferenceList':
            _userPreferenceList?.map((e) => e.toMap()).toList(),
        'working_status': _workingStatus?.toMap(),
        'highest_education': _highestEducation?.toMap(),
        'dateFromCV': _dateFromCV,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'UploadResumePDFInfo': serializeParam(
          _uploadResumePDFInfo,
          ParamType.String,
        ),
        'UploadResumePDFtime': serializeParam(
          _uploadResumePDFtime,
          ParamType.DateTime,
        ),
        'UploadResumeOriginalUrl': serializeParam(
          _uploadResumeOriginalUrl,
          ParamType.String,
        ),
        'personal': serializeParam(
          _personal,
          ParamType.DataStruct,
        ),
        'Education': serializeParam(
          _education,
          ParamType.DataStruct,
          isList: true,
        ),
        'Experinces': serializeParam(
          _experinces,
          ParamType.DataStruct,
          isList: true,
        ),
        'Langauges': serializeParam(
          _langauges,
          ParamType.DataStruct,
          isList: true,
        ),
        'Skills': serializeParam(
          _skills,
          ParamType.DataStruct,
          isList: true,
        ),
        'Address': serializeParam(
          _address,
          ParamType.DataStruct,
        ),
        'Document': serializeParam(
          _document,
          ParamType.DataStruct,
          isList: true,
        ),
        'UserLocation': serializeParam(
          _userLocation,
          ParamType.DataStruct,
        ),
        'UserLocationPreferenceList': serializeParam(
          _userLocationPreferenceList,
          ParamType.DataStruct,
        ),
        'UserPreferenceList': serializeParam(
          _userPreferenceList,
          ParamType.DataStruct,
          isList: true,
        ),
        'working_status': serializeParam(
          _workingStatus,
          ParamType.DataStruct,
        ),
        'highest_education': serializeParam(
          _highestEducation,
          ParamType.DataStruct,
        ),
        'dateFromCV': serializeParam(
          _dateFromCV,
          ParamType.String,
        ),
      }.withoutNulls;

  static UsercreationStruct fromSerializableMap(Map<String, dynamic> data) =>
      UsercreationStruct(
        uploadResumePDFInfo: deserializeParam(
          data['UploadResumePDFInfo'],
          ParamType.String,
          false,
        ),
        uploadResumePDFtime: deserializeParam(
          data['UploadResumePDFtime'],
          ParamType.DateTime,
          false,
        ),
        uploadResumeOriginalUrl: deserializeParam(
          data['UploadResumeOriginalUrl'],
          ParamType.String,
          false,
        ),
        personal: deserializeStructParam(
          data['personal'],
          ParamType.DataStruct,
          false,
          structBuilder: PersonalStruct.fromSerializableMap,
        ),
        education: deserializeStructParam<EducationStruct>(
          data['Education'],
          ParamType.DataStruct,
          true,
          structBuilder: EducationStruct.fromSerializableMap,
        ),
        experinces: deserializeStructParam<ExperinceStruct>(
          data['Experinces'],
          ParamType.DataStruct,
          true,
          structBuilder: ExperinceStruct.fromSerializableMap,
        ),
        langauges: deserializeStructParam<LanguageStruct>(
          data['Langauges'],
          ParamType.DataStruct,
          true,
          structBuilder: LanguageStruct.fromSerializableMap,
        ),
        skills: deserializeStructParam<SkillsStruct>(
          data['Skills'],
          ParamType.DataStruct,
          true,
          structBuilder: SkillsStruct.fromSerializableMap,
        ),
        address: deserializeStructParam(
          data['Address'],
          ParamType.DataStruct,
          false,
          structBuilder: AddressStruct.fromSerializableMap,
        ),
        document: deserializeStructParam<DocumentsStruct>(
          data['Document'],
          ParamType.DataStruct,
          true,
          structBuilder: DocumentsStruct.fromSerializableMap,
        ),
        userLocation: deserializeStructParam(
          data['UserLocation'],
          ParamType.DataStruct,
          false,
          structBuilder: UserLocationsStruct.fromSerializableMap,
        ),
        userLocationPreferenceList: deserializeStructParam(
          data['UserLocationPreferenceList'],
          ParamType.DataStruct,
          false,
          structBuilder: LocationListStruct.fromSerializableMap,
        ),
        userPreferenceList: deserializeStructParam<UserLocationsStruct>(
          data['UserPreferenceList'],
          ParamType.DataStruct,
          true,
          structBuilder: UserLocationsStruct.fromSerializableMap,
        ),
        workingStatus: deserializeStructParam(
          data['working_status'],
          ParamType.DataStruct,
          false,
          structBuilder: WorkingStatusStruct.fromSerializableMap,
        ),
        highestEducation: deserializeStructParam(
          data['highest_education'],
          ParamType.DataStruct,
          false,
          structBuilder: EducationStruct.fromSerializableMap,
        ),
        dateFromCV: deserializeParam(
          data['dateFromCV'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'UsercreationStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is UsercreationStruct &&
        uploadResumePDFInfo == other.uploadResumePDFInfo &&
        uploadResumePDFtime == other.uploadResumePDFtime &&
        uploadResumeOriginalUrl == other.uploadResumeOriginalUrl &&
        personal == other.personal &&
        listEquality.equals(education, other.education) &&
        listEquality.equals(experinces, other.experinces) &&
        listEquality.equals(langauges, other.langauges) &&
        listEquality.equals(skills, other.skills) &&
        address == other.address &&
        listEquality.equals(document, other.document) &&
        userLocation == other.userLocation &&
        userLocationPreferenceList == other.userLocationPreferenceList &&
        listEquality.equals(userPreferenceList, other.userPreferenceList) &&
        workingStatus == other.workingStatus &&
        highestEducation == other.highestEducation &&
        dateFromCV == other.dateFromCV;
  }

  @override
  int get hashCode => const ListEquality().hash([
        uploadResumePDFInfo,
        uploadResumePDFtime,
        uploadResumeOriginalUrl,
        personal,
        const ListEquality().hash(education),
        const ListEquality().hash(experinces),
        const ListEquality().hash(langauges),
        const ListEquality().hash(skills),
        address,
        const ListEquality().hash(document),
        userLocation,
        userLocationPreferenceList,
        const ListEquality().hash(userPreferenceList),
        workingStatus,
        highestEducation,
        dateFromCV
      ]);
}

UsercreationStruct createUsercreationStruct({
  String? uploadResumePDFInfo,
  DateTime? uploadResumePDFtime,
  String? uploadResumeOriginalUrl,
  PersonalStruct? personal,
  AddressStruct? address,
  UserLocationsStruct? userLocation,
  LocationListStruct? userLocationPreferenceList,
  WorkingStatusStruct? workingStatus,
  EducationStruct? highestEducation,
  String? dateFromCV,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    UsercreationStruct(
      uploadResumePDFInfo: uploadResumePDFInfo,
      uploadResumePDFtime: uploadResumePDFtime,
      uploadResumeOriginalUrl: uploadResumeOriginalUrl,
      personal: personal ?? (clearUnsetFields ? PersonalStruct() : null),
      address: address ?? (clearUnsetFields ? AddressStruct() : null),
      userLocation:
          userLocation ?? (clearUnsetFields ? UserLocationsStruct() : null),
      userLocationPreferenceList: userLocationPreferenceList ??
          (clearUnsetFields ? LocationListStruct() : null),
      workingStatus:
          workingStatus ?? (clearUnsetFields ? WorkingStatusStruct() : null),
      highestEducation:
          highestEducation ?? (clearUnsetFields ? EducationStruct() : null),
      dateFromCV: dateFromCV,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

UsercreationStruct? updateUsercreationStruct(
  UsercreationStruct? usercreation, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    usercreation
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addUsercreationStructData(
  Map<String, dynamic> firestoreData,
  UsercreationStruct? usercreation,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (usercreation == null) {
    return;
  }
  if (usercreation.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && usercreation.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final usercreationData =
      getUsercreationFirestoreData(usercreation, forFieldValue);
  final nestedData =
      usercreationData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = usercreation.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getUsercreationFirestoreData(
  UsercreationStruct? usercreation, [
  bool forFieldValue = false,
]) {
  if (usercreation == null) {
    return {};
  }
  final firestoreData = mapToFirestore(usercreation.toMap());

  // Handle nested data for "personal" field.
  addPersonalStructData(
    firestoreData,
    usercreation.hasPersonal() ? usercreation.personal : null,
    'personal',
    forFieldValue,
  );

  // Handle nested data for "Address" field.
  addAddressStructData(
    firestoreData,
    usercreation.hasAddress() ? usercreation.address : null,
    'Address',
    forFieldValue,
  );

  // Handle nested data for "UserLocation" field.
  addUserLocationsStructData(
    firestoreData,
    usercreation.hasUserLocation() ? usercreation.userLocation : null,
    'UserLocation',
    forFieldValue,
  );

  // Handle nested data for "UserLocationPreferenceList" field.
  addLocationListStructData(
    firestoreData,
    usercreation.hasUserLocationPreferenceList()
        ? usercreation.userLocationPreferenceList
        : null,
    'UserLocationPreferenceList',
    forFieldValue,
  );

  // Handle nested data for "working_status" field.
  addWorkingStatusStructData(
    firestoreData,
    usercreation.hasWorkingStatus() ? usercreation.workingStatus : null,
    'working_status',
    forFieldValue,
  );

  // Handle nested data for "highest_education" field.
  addEducationStructData(
    firestoreData,
    usercreation.hasHighestEducation() ? usercreation.highestEducation : null,
    'highest_education',
    forFieldValue,
  );

  // Add any Firestore field values
  mapToFirestore(usercreation.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getUsercreationListFirestoreData(
  List<UsercreationStruct>? usercreations,
) =>
    usercreations?.map((e) => getUsercreationFirestoreData(e, true)).toList() ??
    [];
