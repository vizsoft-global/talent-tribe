// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class JobMainStruct extends FFFirebaseStruct {
  JobMainStruct({
    String? title,
    AddressStruct? location,
    String? employmentType,
    String? jobLevel,
    String? workHours,
    String? salary,
    DateTime? postingDate,
    DateTime? deadlineDate,
    String? contactMail,
    String? contactPhone,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _title = title,
        _location = location,
        _employmentType = employmentType,
        _jobLevel = jobLevel,
        _workHours = workHours,
        _salary = salary,
        _postingDate = postingDate,
        _deadlineDate = deadlineDate,
        _contactMail = contactMail,
        _contactPhone = contactPhone,
        super(firestoreUtilData);

  // "Title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "Location" field.
  AddressStruct? _location;
  AddressStruct get location => _location ?? AddressStruct();
  set location(AddressStruct? val) => _location = val;

  void updateLocation(Function(AddressStruct) updateFn) {
    updateFn(_location ??= AddressStruct());
  }

  bool hasLocation() => _location != null;

  // "EmploymentType" field.
  String? _employmentType;
  String get employmentType => _employmentType ?? '';
  set employmentType(String? val) => _employmentType = val;

  bool hasEmploymentType() => _employmentType != null;

  // "JobLevel" field.
  String? _jobLevel;
  String get jobLevel => _jobLevel ?? '';
  set jobLevel(String? val) => _jobLevel = val;

  bool hasJobLevel() => _jobLevel != null;

  // "WorkHours" field.
  String? _workHours;
  String get workHours => _workHours ?? '';
  set workHours(String? val) => _workHours = val;

  bool hasWorkHours() => _workHours != null;

  // "Salary" field.
  String? _salary;
  String get salary => _salary ?? '';
  set salary(String? val) => _salary = val;

  bool hasSalary() => _salary != null;

  // "PostingDate" field.
  DateTime? _postingDate;
  DateTime? get postingDate => _postingDate;
  set postingDate(DateTime? val) => _postingDate = val;

  bool hasPostingDate() => _postingDate != null;

  // "DeadlineDate" field.
  DateTime? _deadlineDate;
  DateTime? get deadlineDate => _deadlineDate;
  set deadlineDate(DateTime? val) => _deadlineDate = val;

  bool hasDeadlineDate() => _deadlineDate != null;

  // "ContactMail" field.
  String? _contactMail;
  String get contactMail => _contactMail ?? '';
  set contactMail(String? val) => _contactMail = val;

  bool hasContactMail() => _contactMail != null;

  // "ContactPhone" field.
  String? _contactPhone;
  String get contactPhone => _contactPhone ?? '';
  set contactPhone(String? val) => _contactPhone = val;

  bool hasContactPhone() => _contactPhone != null;

  static JobMainStruct fromMap(Map<String, dynamic> data) => JobMainStruct(
        title: data['Title'] as String?,
        location: data['Location'] is AddressStruct
            ? data['Location']
            : AddressStruct.maybeFromMap(data['Location']),
        employmentType: data['EmploymentType'] as String?,
        jobLevel: data['JobLevel'] as String?,
        workHours: data['WorkHours'] as String?,
        salary: data['Salary'] as String?,
        postingDate: data['PostingDate'] as DateTime?,
        deadlineDate: data['DeadlineDate'] as DateTime?,
        contactMail: data['ContactMail'] as String?,
        contactPhone: data['ContactPhone'] as String?,
      );

  static JobMainStruct? maybeFromMap(dynamic data) =>
      data is Map ? JobMainStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'Title': _title,
        'Location': _location?.toMap(),
        'EmploymentType': _employmentType,
        'JobLevel': _jobLevel,
        'WorkHours': _workHours,
        'Salary': _salary,
        'PostingDate': _postingDate,
        'DeadlineDate': _deadlineDate,
        'ContactMail': _contactMail,
        'ContactPhone': _contactPhone,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Title': serializeParam(
          _title,
          ParamType.String,
        ),
        'Location': serializeParam(
          _location,
          ParamType.DataStruct,
        ),
        'EmploymentType': serializeParam(
          _employmentType,
          ParamType.String,
        ),
        'JobLevel': serializeParam(
          _jobLevel,
          ParamType.String,
        ),
        'WorkHours': serializeParam(
          _workHours,
          ParamType.String,
        ),
        'Salary': serializeParam(
          _salary,
          ParamType.String,
        ),
        'PostingDate': serializeParam(
          _postingDate,
          ParamType.DateTime,
        ),
        'DeadlineDate': serializeParam(
          _deadlineDate,
          ParamType.DateTime,
        ),
        'ContactMail': serializeParam(
          _contactMail,
          ParamType.String,
        ),
        'ContactPhone': serializeParam(
          _contactPhone,
          ParamType.String,
        ),
      }.withoutNulls;

  static JobMainStruct fromSerializableMap(Map<String, dynamic> data) =>
      JobMainStruct(
        title: deserializeParam(
          data['Title'],
          ParamType.String,
          false,
        ),
        location: deserializeStructParam(
          data['Location'],
          ParamType.DataStruct,
          false,
          structBuilder: AddressStruct.fromSerializableMap,
        ),
        employmentType: deserializeParam(
          data['EmploymentType'],
          ParamType.String,
          false,
        ),
        jobLevel: deserializeParam(
          data['JobLevel'],
          ParamType.String,
          false,
        ),
        workHours: deserializeParam(
          data['WorkHours'],
          ParamType.String,
          false,
        ),
        salary: deserializeParam(
          data['Salary'],
          ParamType.String,
          false,
        ),
        postingDate: deserializeParam(
          data['PostingDate'],
          ParamType.DateTime,
          false,
        ),
        deadlineDate: deserializeParam(
          data['DeadlineDate'],
          ParamType.DateTime,
          false,
        ),
        contactMail: deserializeParam(
          data['ContactMail'],
          ParamType.String,
          false,
        ),
        contactPhone: deserializeParam(
          data['ContactPhone'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'JobMainStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is JobMainStruct &&
        title == other.title &&
        location == other.location &&
        employmentType == other.employmentType &&
        jobLevel == other.jobLevel &&
        workHours == other.workHours &&
        salary == other.salary &&
        postingDate == other.postingDate &&
        deadlineDate == other.deadlineDate &&
        contactMail == other.contactMail &&
        contactPhone == other.contactPhone;
  }

  @override
  int get hashCode => const ListEquality().hash([
        title,
        location,
        employmentType,
        jobLevel,
        workHours,
        salary,
        postingDate,
        deadlineDate,
        contactMail,
        contactPhone
      ]);
}

JobMainStruct createJobMainStruct({
  String? title,
  AddressStruct? location,
  String? employmentType,
  String? jobLevel,
  String? workHours,
  String? salary,
  DateTime? postingDate,
  DateTime? deadlineDate,
  String? contactMail,
  String? contactPhone,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    JobMainStruct(
      title: title,
      location: location ?? (clearUnsetFields ? AddressStruct() : null),
      employmentType: employmentType,
      jobLevel: jobLevel,
      workHours: workHours,
      salary: salary,
      postingDate: postingDate,
      deadlineDate: deadlineDate,
      contactMail: contactMail,
      contactPhone: contactPhone,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

JobMainStruct? updateJobMainStruct(
  JobMainStruct? jobMain, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    jobMain
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addJobMainStructData(
  Map<String, dynamic> firestoreData,
  JobMainStruct? jobMain,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (jobMain == null) {
    return;
  }
  if (jobMain.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && jobMain.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final jobMainData = getJobMainFirestoreData(jobMain, forFieldValue);
  final nestedData = jobMainData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = jobMain.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getJobMainFirestoreData(
  JobMainStruct? jobMain, [
  bool forFieldValue = false,
]) {
  if (jobMain == null) {
    return {};
  }
  final firestoreData = mapToFirestore(jobMain.toMap());

  // Handle nested data for "Location" field.
  addAddressStructData(
    firestoreData,
    jobMain.hasLocation() ? jobMain.location : null,
    'Location',
    forFieldValue,
  );

  // Add any Firestore field values
  mapToFirestore(jobMain.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getJobMainListFirestoreData(
  List<JobMainStruct>? jobMains,
) =>
    jobMains?.map((e) => getJobMainFirestoreData(e, true)).toList() ?? [];
