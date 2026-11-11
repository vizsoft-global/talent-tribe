// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class EducationStruct extends FFFirebaseStruct {
  EducationStruct({
    String? status,
    DateTime? createdAt,
    String? course,
    String? instituteName,
    String? boardName,
    String? standardType,
    double? cGPAPercentage,
    DateTime? startDate,
    DateTime? endDate,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _status = status,
        _createdAt = createdAt,
        _course = course,
        _instituteName = instituteName,
        _boardName = boardName,
        _standardType = standardType,
        _cGPAPercentage = cGPAPercentage,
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

  // "Course" field.
  String? _course;
  String get course => _course ?? '';
  set course(String? val) => _course = val;

  bool hasCourse() => _course != null;

  // "InstituteName" field.
  String? _instituteName;
  String get instituteName => _instituteName ?? '';
  set instituteName(String? val) => _instituteName = val;

  bool hasInstituteName() => _instituteName != null;

  // "BoardName" field.
  String? _boardName;
  String get boardName => _boardName ?? '';
  set boardName(String? val) => _boardName = val;

  bool hasBoardName() => _boardName != null;

  // "StandardType" field.
  String? _standardType;
  String get standardType => _standardType ?? '';
  set standardType(String? val) => _standardType = val;

  bool hasStandardType() => _standardType != null;

  // "CGPA_Percentage" field.
  double? _cGPAPercentage;
  double get cGPAPercentage => _cGPAPercentage ?? 0.0;
  set cGPAPercentage(double? val) => _cGPAPercentage = val;

  void incrementCGPAPercentage(double amount) =>
      cGPAPercentage = cGPAPercentage + amount;

  bool hasCGPAPercentage() => _cGPAPercentage != null;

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

  static EducationStruct fromMap(Map<String, dynamic> data) => EducationStruct(
        status: data['Status'] as String?,
        createdAt: data['CreatedAt'] as DateTime?,
        course: data['Course'] as String?,
        instituteName: data['InstituteName'] as String?,
        boardName: data['BoardName'] as String?,
        standardType: data['StandardType'] as String?,
        cGPAPercentage: castToType<double>(data['CGPA_Percentage']),
        startDate: data['StartDate'] as DateTime?,
        endDate: data['EndDate'] as DateTime?,
      );

  static EducationStruct? maybeFromMap(dynamic data) => data is Map
      ? EducationStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Status': _status,
        'CreatedAt': _createdAt,
        'Course': _course,
        'InstituteName': _instituteName,
        'BoardName': _boardName,
        'StandardType': _standardType,
        'CGPA_Percentage': _cGPAPercentage,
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
        'Course': serializeParam(
          _course,
          ParamType.String,
        ),
        'InstituteName': serializeParam(
          _instituteName,
          ParamType.String,
        ),
        'BoardName': serializeParam(
          _boardName,
          ParamType.String,
        ),
        'StandardType': serializeParam(
          _standardType,
          ParamType.String,
        ),
        'CGPA_Percentage': serializeParam(
          _cGPAPercentage,
          ParamType.double,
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

  static EducationStruct fromSerializableMap(Map<String, dynamic> data) =>
      EducationStruct(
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
        course: deserializeParam(
          data['Course'],
          ParamType.String,
          false,
        ),
        instituteName: deserializeParam(
          data['InstituteName'],
          ParamType.String,
          false,
        ),
        boardName: deserializeParam(
          data['BoardName'],
          ParamType.String,
          false,
        ),
        standardType: deserializeParam(
          data['StandardType'],
          ParamType.String,
          false,
        ),
        cGPAPercentage: deserializeParam(
          data['CGPA_Percentage'],
          ParamType.double,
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
  String toString() => 'EducationStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is EducationStruct &&
        status == other.status &&
        createdAt == other.createdAt &&
        course == other.course &&
        instituteName == other.instituteName &&
        boardName == other.boardName &&
        standardType == other.standardType &&
        cGPAPercentage == other.cGPAPercentage &&
        startDate == other.startDate &&
        endDate == other.endDate;
  }

  @override
  int get hashCode => const ListEquality().hash([
        status,
        createdAt,
        course,
        instituteName,
        boardName,
        standardType,
        cGPAPercentage,
        startDate,
        endDate
      ]);
}

EducationStruct createEducationStruct({
  String? status,
  DateTime? createdAt,
  String? course,
  String? instituteName,
  String? boardName,
  String? standardType,
  double? cGPAPercentage,
  DateTime? startDate,
  DateTime? endDate,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    EducationStruct(
      status: status,
      createdAt: createdAt,
      course: course,
      instituteName: instituteName,
      boardName: boardName,
      standardType: standardType,
      cGPAPercentage: cGPAPercentage,
      startDate: startDate,
      endDate: endDate,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

EducationStruct? updateEducationStruct(
  EducationStruct? education, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    education
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addEducationStructData(
  Map<String, dynamic> firestoreData,
  EducationStruct? education,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (education == null) {
    return;
  }
  if (education.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && education.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final educationData = getEducationFirestoreData(education, forFieldValue);
  final nestedData = educationData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = education.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getEducationFirestoreData(
  EducationStruct? education, [
  bool forFieldValue = false,
]) {
  if (education == null) {
    return {};
  }
  final firestoreData = mapToFirestore(education.toMap());

  // Add any Firestore field values
  mapToFirestore(education.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getEducationListFirestoreData(
  List<EducationStruct>? educations,
) =>
    educations?.map((e) => getEducationFirestoreData(e, true)).toList() ?? [];
