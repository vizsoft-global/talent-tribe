// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ExperinceStruct extends FFFirebaseStruct {
  ExperinceStruct({
    String? status,
    DateTime? createdAt,
    String? company,
    String? designation,
    String? jobDescription,
    String? jobResponsibility,
    bool? workingStatus,
    int? noticePeriod,
    DateTime? startDate,
    DateTime? endDate,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _status = status,
        _createdAt = createdAt,
        _company = company,
        _designation = designation,
        _jobDescription = jobDescription,
        _jobResponsibility = jobResponsibility,
        _workingStatus = workingStatus,
        _noticePeriod = noticePeriod,
        _startDate = startDate,
        _endDate = endDate,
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

  // "Company" field.
  String? _company;
  String get company => _company ?? '';
  set company(String? val) => _company = val;

  bool hasCompany() => _company != null;

  // "Designation" field.
  String? _designation;
  String get designation => _designation ?? '';
  set designation(String? val) => _designation = val;

  bool hasDesignation() => _designation != null;

  // "JobDescription" field.
  String? _jobDescription;
  String get jobDescription => _jobDescription ?? '';
  set jobDescription(String? val) => _jobDescription = val;

  bool hasJobDescription() => _jobDescription != null;

  // "JobResponsibility" field.
  String? _jobResponsibility;
  String get jobResponsibility => _jobResponsibility ?? '';
  set jobResponsibility(String? val) => _jobResponsibility = val;

  bool hasJobResponsibility() => _jobResponsibility != null;

  // "WorkingStatus" field.
  bool? _workingStatus;
  bool get workingStatus => _workingStatus ?? false;
  set workingStatus(bool? val) => _workingStatus = val;

  bool hasWorkingStatus() => _workingStatus != null;

  // "NoticePeriod" field.
  int? _noticePeriod;
  int get noticePeriod => _noticePeriod ?? 0;
  set noticePeriod(int? val) => _noticePeriod = val;

  void incrementNoticePeriod(int amount) =>
      noticePeriod = noticePeriod + amount;

  bool hasNoticePeriod() => _noticePeriod != null;

  // "StartDate" field.
  DateTime? _startDate;
  DateTime? get startDate => _startDate;
  set startDate(DateTime? val) => _startDate = val;

  bool hasStartDate() => _startDate != null;

  // "EndDate" field.
  DateTime? _endDate;
  DateTime? get endDate => _endDate;
  set endDate(DateTime? val) => _endDate = val;

  bool hasEndDate() => _endDate != null;

  static ExperinceStruct fromMap(Map<String, dynamic> data) => ExperinceStruct(
        status: data['Status'] as String?,
        createdAt: data['CreatedAt'] as DateTime?,
        company: data['Company'] as String?,
        designation: data['Designation'] as String?,
        jobDescription: data['JobDescription'] as String?,
        jobResponsibility: data['JobResponsibility'] as String?,
        workingStatus: data['WorkingStatus'] as bool?,
        noticePeriod: castToType<int>(data['NoticePeriod']),
        startDate: data['StartDate'] as DateTime?,
        endDate: data['EndDate'] as DateTime?,
      );

  static ExperinceStruct? maybeFromMap(dynamic data) => data is Map
      ? ExperinceStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Status': _status,
        'CreatedAt': _createdAt,
        'Company': _company,
        'Designation': _designation,
        'JobDescription': _jobDescription,
        'JobResponsibility': _jobResponsibility,
        'WorkingStatus': _workingStatus,
        'NoticePeriod': _noticePeriod,
        'StartDate': _startDate,
        'EndDate': _endDate,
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
        'Company': serializeParam(
          _company,
          ParamType.String,
        ),
        'Designation': serializeParam(
          _designation,
          ParamType.String,
        ),
        'JobDescription': serializeParam(
          _jobDescription,
          ParamType.String,
        ),
        'JobResponsibility': serializeParam(
          _jobResponsibility,
          ParamType.String,
        ),
        'WorkingStatus': serializeParam(
          _workingStatus,
          ParamType.bool,
        ),
        'NoticePeriod': serializeParam(
          _noticePeriod,
          ParamType.int,
        ),
        'StartDate': serializeParam(
          _startDate,
          ParamType.DateTime,
        ),
        'EndDate': serializeParam(
          _endDate,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static ExperinceStruct fromSerializableMap(Map<String, dynamic> data) =>
      ExperinceStruct(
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
        company: deserializeParam(
          data['Company'],
          ParamType.String,
          false,
        ),
        designation: deserializeParam(
          data['Designation'],
          ParamType.String,
          false,
        ),
        jobDescription: deserializeParam(
          data['JobDescription'],
          ParamType.String,
          false,
        ),
        jobResponsibility: deserializeParam(
          data['JobResponsibility'],
          ParamType.String,
          false,
        ),
        workingStatus: deserializeParam(
          data['WorkingStatus'],
          ParamType.bool,
          false,
        ),
        noticePeriod: deserializeParam(
          data['NoticePeriod'],
          ParamType.int,
          false,
        ),
        startDate: deserializeParam(
          data['StartDate'],
          ParamType.DateTime,
          false,
        ),
        endDate: deserializeParam(
          data['EndDate'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'ExperinceStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ExperinceStruct &&
        status == other.status &&
        createdAt == other.createdAt &&
        company == other.company &&
        designation == other.designation &&
        jobDescription == other.jobDescription &&
        jobResponsibility == other.jobResponsibility &&
        workingStatus == other.workingStatus &&
        noticePeriod == other.noticePeriod &&
        startDate == other.startDate &&
        endDate == other.endDate;
  }

  @override
  int get hashCode => const ListEquality().hash([
        status,
        createdAt,
        company,
        designation,
        jobDescription,
        jobResponsibility,
        workingStatus,
        noticePeriod,
        startDate,
        endDate
      ]);
}

ExperinceStruct createExperinceStruct({
  String? status,
  DateTime? createdAt,
  String? company,
  String? designation,
  String? jobDescription,
  String? jobResponsibility,
  bool? workingStatus,
  int? noticePeriod,
  DateTime? startDate,
  DateTime? endDate,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ExperinceStruct(
      status: status,
      createdAt: createdAt,
      company: company,
      designation: designation,
      jobDescription: jobDescription,
      jobResponsibility: jobResponsibility,
      workingStatus: workingStatus,
      noticePeriod: noticePeriod,
      startDate: startDate,
      endDate: endDate,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ExperinceStruct? updateExperinceStruct(
  ExperinceStruct? experince, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    experince
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addExperinceStructData(
  Map<String, dynamic> firestoreData,
  ExperinceStruct? experince,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (experince == null) {
    return;
  }
  if (experince.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && experince.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final experinceData = getExperinceFirestoreData(experince, forFieldValue);
  final nestedData = experinceData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = experince.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getExperinceFirestoreData(
  ExperinceStruct? experince, [
  bool forFieldValue = false,
]) {
  if (experince == null) {
    return {};
  }
  final firestoreData = mapToFirestore(experince.toMap());

  // Add any Firestore field values
  mapToFirestore(experince.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getExperinceListFirestoreData(
  List<ExperinceStruct>? experinces,
) =>
    experinces?.map((e) => getExperinceFirestoreData(e, true)).toList() ?? [];
