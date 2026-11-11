// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class WorkingStatusStruct extends FFFirebaseStruct {
  WorkingStatusStruct({
    String? status,
    DateTime? createdAt,
    String? careerDomains,
    double? totalExperience,
    double? ctc,
    String? currency,
    bool? noticeStatus,
    int? noticePeriod,
    String? employmentType,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _status = status,
        _createdAt = createdAt,
        _careerDomains = careerDomains,
        _totalExperience = totalExperience,
        _ctc = ctc,
        _currency = currency,
        _noticeStatus = noticeStatus,
        _noticePeriod = noticePeriod,
        _employmentType = employmentType,
        super(firestoreUtilData);

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  set status(String? val) => _status = val;

  bool hasStatus() => _status != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  set createdAt(DateTime? val) => _createdAt = val;

  bool hasCreatedAt() => _createdAt != null;

  // "career_domains" field.
  String? _careerDomains;
  String get careerDomains => _careerDomains ?? '';
  set careerDomains(String? val) => _careerDomains = val;

  bool hasCareerDomains() => _careerDomains != null;

  // "total_experience" field.
  double? _totalExperience;
  double get totalExperience => _totalExperience ?? 0.0;
  set totalExperience(double? val) => _totalExperience = val;

  void incrementTotalExperience(double amount) =>
      totalExperience = totalExperience + amount;

  bool hasTotalExperience() => _totalExperience != null;

  // "CTC" field.
  double? _ctc;
  double get ctc => _ctc ?? 0.0;
  set ctc(double? val) => _ctc = val;

  void incrementCtc(double amount) => ctc = ctc + amount;

  bool hasCtc() => _ctc != null;

  // "currency" field.
  String? _currency;
  String get currency => _currency ?? '';
  set currency(String? val) => _currency = val;

  bool hasCurrency() => _currency != null;

  // "notice_status" field.
  bool? _noticeStatus;
  bool get noticeStatus => _noticeStatus ?? false;
  set noticeStatus(bool? val) => _noticeStatus = val;

  bool hasNoticeStatus() => _noticeStatus != null;

  // "notice_period" field.
  int? _noticePeriod;
  int get noticePeriod => _noticePeriod ?? 0;
  set noticePeriod(int? val) => _noticePeriod = val;

  void incrementNoticePeriod(int amount) =>
      noticePeriod = noticePeriod + amount;

  bool hasNoticePeriod() => _noticePeriod != null;

  // "employment_type" field.
  String? _employmentType;
  String get employmentType => _employmentType ?? '';
  set employmentType(String? val) => _employmentType = val;

  bool hasEmploymentType() => _employmentType != null;

  static WorkingStatusStruct fromMap(Map<String, dynamic> data) =>
      WorkingStatusStruct(
        status: data['status'] as String?,
        createdAt: data['created_at'] as DateTime?,
        careerDomains: data['career_domains'] as String?,
        totalExperience: castToType<double>(data['total_experience']),
        ctc: castToType<double>(data['CTC']),
        currency: data['currency'] as String?,
        noticeStatus: data['notice_status'] as bool?,
        noticePeriod: castToType<int>(data['notice_period']),
        employmentType: data['employment_type'] as String?,
      );

  static WorkingStatusStruct? maybeFromMap(dynamic data) => data is Map
      ? WorkingStatusStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'status': _status,
        'created_at': _createdAt,
        'career_domains': _careerDomains,
        'total_experience': _totalExperience,
        'CTC': _ctc,
        'currency': _currency,
        'notice_status': _noticeStatus,
        'notice_period': _noticePeriod,
        'employment_type': _employmentType,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'status': serializeParam(
          _status,
          ParamType.String,
        ),
        'created_at': serializeParam(
          _createdAt,
          ParamType.DateTime,
        ),
        'career_domains': serializeParam(
          _careerDomains,
          ParamType.String,
        ),
        'total_experience': serializeParam(
          _totalExperience,
          ParamType.double,
        ),
        'CTC': serializeParam(
          _ctc,
          ParamType.double,
        ),
        'currency': serializeParam(
          _currency,
          ParamType.String,
        ),
        'notice_status': serializeParam(
          _noticeStatus,
          ParamType.bool,
        ),
        'notice_period': serializeParam(
          _noticePeriod,
          ParamType.int,
        ),
        'employment_type': serializeParam(
          _employmentType,
          ParamType.String,
        ),
      }.withoutNulls;

  static WorkingStatusStruct fromSerializableMap(Map<String, dynamic> data) =>
      WorkingStatusStruct(
        status: deserializeParam(
          data['status'],
          ParamType.String,
          false,
        ),
        createdAt: deserializeParam(
          data['created_at'],
          ParamType.DateTime,
          false,
        ),
        careerDomains: deserializeParam(
          data['career_domains'],
          ParamType.String,
          false,
        ),
        totalExperience: deserializeParam(
          data['total_experience'],
          ParamType.double,
          false,
        ),
        ctc: deserializeParam(
          data['CTC'],
          ParamType.double,
          false,
        ),
        currency: deserializeParam(
          data['currency'],
          ParamType.String,
          false,
        ),
        noticeStatus: deserializeParam(
          data['notice_status'],
          ParamType.bool,
          false,
        ),
        noticePeriod: deserializeParam(
          data['notice_period'],
          ParamType.int,
          false,
        ),
        employmentType: deserializeParam(
          data['employment_type'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'WorkingStatusStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is WorkingStatusStruct &&
        status == other.status &&
        createdAt == other.createdAt &&
        careerDomains == other.careerDomains &&
        totalExperience == other.totalExperience &&
        ctc == other.ctc &&
        currency == other.currency &&
        noticeStatus == other.noticeStatus &&
        noticePeriod == other.noticePeriod &&
        employmentType == other.employmentType;
  }

  @override
  int get hashCode => const ListEquality().hash([
        status,
        createdAt,
        careerDomains,
        totalExperience,
        ctc,
        currency,
        noticeStatus,
        noticePeriod,
        employmentType
      ]);
}

WorkingStatusStruct createWorkingStatusStruct({
  String? status,
  DateTime? createdAt,
  String? careerDomains,
  double? totalExperience,
  double? ctc,
  String? currency,
  bool? noticeStatus,
  int? noticePeriod,
  String? employmentType,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    WorkingStatusStruct(
      status: status,
      createdAt: createdAt,
      careerDomains: careerDomains,
      totalExperience: totalExperience,
      ctc: ctc,
      currency: currency,
      noticeStatus: noticeStatus,
      noticePeriod: noticePeriod,
      employmentType: employmentType,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

WorkingStatusStruct? updateWorkingStatusStruct(
  WorkingStatusStruct? workingStatus, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    workingStatus
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addWorkingStatusStructData(
  Map<String, dynamic> firestoreData,
  WorkingStatusStruct? workingStatus,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (workingStatus == null) {
    return;
  }
  if (workingStatus.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && workingStatus.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final workingStatusData =
      getWorkingStatusFirestoreData(workingStatus, forFieldValue);
  final nestedData =
      workingStatusData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = workingStatus.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getWorkingStatusFirestoreData(
  WorkingStatusStruct? workingStatus, [
  bool forFieldValue = false,
]) {
  if (workingStatus == null) {
    return {};
  }
  final firestoreData = mapToFirestore(workingStatus.toMap());

  // Add any Firestore field values
  mapToFirestore(workingStatus.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getWorkingStatusListFirestoreData(
  List<WorkingStatusStruct>? workingStatuss,
) =>
    workingStatuss
        ?.map((e) => getWorkingStatusFirestoreData(e, true))
        .toList() ??
    [];
