// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class CerificatesStruct extends FFFirebaseStruct {
  CerificatesStruct({
    String? status,
    DateTime? createdAt,
    String? course,
    String? portalName,
    String? certificateURL,
    DateTime? startDate,
    DateTime? endDate,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _status = status,
        _createdAt = createdAt,
        _course = course,
        _portalName = portalName,
        _certificateURL = certificateURL,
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

  // "PortalName" field.
  String? _portalName;
  String get portalName => _portalName ?? '';
  set portalName(String? val) => _portalName = val;

  bool hasPortalName() => _portalName != null;

  // "CertificateURL" field.
  String? _certificateURL;
  String get certificateURL => _certificateURL ?? '';
  set certificateURL(String? val) => _certificateURL = val;

  bool hasCertificateURL() => _certificateURL != null;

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

  static CerificatesStruct fromMap(Map<String, dynamic> data) =>
      CerificatesStruct(
        status: data['Status'] as String?,
        createdAt: data['CreatedAt'] as DateTime?,
        course: data['Course'] as String?,
        portalName: data['PortalName'] as String?,
        certificateURL: data['CertificateURL'] as String?,
        startDate: data['StartDate'] as DateTime?,
        endDate: data['EndDate'] as DateTime?,
      );

  static CerificatesStruct? maybeFromMap(dynamic data) => data is Map
      ? CerificatesStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Status': _status,
        'CreatedAt': _createdAt,
        'Course': _course,
        'PortalName': _portalName,
        'CertificateURL': _certificateURL,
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
        'PortalName': serializeParam(
          _portalName,
          ParamType.String,
        ),
        'CertificateURL': serializeParam(
          _certificateURL,
          ParamType.String,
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

  static CerificatesStruct fromSerializableMap(Map<String, dynamic> data) =>
      CerificatesStruct(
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
        portalName: deserializeParam(
          data['PortalName'],
          ParamType.String,
          false,
        ),
        certificateURL: deserializeParam(
          data['CertificateURL'],
          ParamType.String,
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
  String toString() => 'CerificatesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CerificatesStruct &&
        status == other.status &&
        createdAt == other.createdAt &&
        course == other.course &&
        portalName == other.portalName &&
        certificateURL == other.certificateURL &&
        startDate == other.startDate &&
        endDate == other.endDate;
  }

  @override
  int get hashCode => const ListEquality().hash([
        status,
        createdAt,
        course,
        portalName,
        certificateURL,
        startDate,
        endDate
      ]);
}

CerificatesStruct createCerificatesStruct({
  String? status,
  DateTime? createdAt,
  String? course,
  String? portalName,
  String? certificateURL,
  DateTime? startDate,
  DateTime? endDate,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    CerificatesStruct(
      status: status,
      createdAt: createdAt,
      course: course,
      portalName: portalName,
      certificateURL: certificateURL,
      startDate: startDate,
      endDate: endDate,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

CerificatesStruct? updateCerificatesStruct(
  CerificatesStruct? cerificates, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    cerificates
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addCerificatesStructData(
  Map<String, dynamic> firestoreData,
  CerificatesStruct? cerificates,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (cerificates == null) {
    return;
  }
  if (cerificates.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && cerificates.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final cerificatesData =
      getCerificatesFirestoreData(cerificates, forFieldValue);
  final nestedData =
      cerificatesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = cerificates.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getCerificatesFirestoreData(
  CerificatesStruct? cerificates, [
  bool forFieldValue = false,
]) {
  if (cerificates == null) {
    return {};
  }
  final firestoreData = mapToFirestore(cerificates.toMap());

  // Add any Firestore field values
  mapToFirestore(cerificates.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getCerificatesListFirestoreData(
  List<CerificatesStruct>? cerificatess,
) =>
    cerificatess?.map((e) => getCerificatesFirestoreData(e, true)).toList() ??
    [];
