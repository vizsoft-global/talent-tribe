// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class JobDescriptionStruct extends FFFirebaseStruct {
  JobDescriptionStruct({
    String? role,
    String? responsibilities,
    String? qualifications,
    String? skills,
    String? education,
    String? experience,
    String? benefits,
    String? requiredDocumentList,
    List<String>? keywords,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _role = role,
        _responsibilities = responsibilities,
        _qualifications = qualifications,
        _skills = skills,
        _education = education,
        _experience = experience,
        _benefits = benefits,
        _requiredDocumentList = requiredDocumentList,
        _keywords = keywords,
        super(firestoreUtilData);

  // "Role" field.
  String? _role;
  String get role => _role ?? '';
  set role(String? val) => _role = val;

  bool hasRole() => _role != null;

  // "Responsibilities" field.
  String? _responsibilities;
  String get responsibilities => _responsibilities ?? '';
  set responsibilities(String? val) => _responsibilities = val;

  bool hasResponsibilities() => _responsibilities != null;

  // "Qualifications" field.
  String? _qualifications;
  String get qualifications => _qualifications ?? '';
  set qualifications(String? val) => _qualifications = val;

  bool hasQualifications() => _qualifications != null;

  // "Skills" field.
  String? _skills;
  String get skills => _skills ?? '';
  set skills(String? val) => _skills = val;

  bool hasSkills() => _skills != null;

  // "Education" field.
  String? _education;
  String get education => _education ?? '';
  set education(String? val) => _education = val;

  bool hasEducation() => _education != null;

  // "Experience" field.
  String? _experience;
  String get experience => _experience ?? '';
  set experience(String? val) => _experience = val;

  bool hasExperience() => _experience != null;

  // "Benefits" field.
  String? _benefits;
  String get benefits => _benefits ?? '';
  set benefits(String? val) => _benefits = val;

  bool hasBenefits() => _benefits != null;

  // "RequiredDocumentList" field.
  String? _requiredDocumentList;
  String get requiredDocumentList => _requiredDocumentList ?? '';
  set requiredDocumentList(String? val) => _requiredDocumentList = val;

  bool hasRequiredDocumentList() => _requiredDocumentList != null;

  // "Keywords" field.
  List<String>? _keywords;
  List<String> get keywords => _keywords ?? const [];
  set keywords(List<String>? val) => _keywords = val;

  void updateKeywords(Function(List<String>) updateFn) {
    updateFn(_keywords ??= []);
  }

  bool hasKeywords() => _keywords != null;

  static JobDescriptionStruct fromMap(Map<String, dynamic> data) =>
      JobDescriptionStruct(
        role: data['Role'] as String?,
        responsibilities: data['Responsibilities'] as String?,
        qualifications: data['Qualifications'] as String?,
        skills: data['Skills'] as String?,
        education: data['Education'] as String?,
        experience: data['Experience'] as String?,
        benefits: data['Benefits'] as String?,
        requiredDocumentList: data['RequiredDocumentList'] as String?,
        keywords: getDataList(data['Keywords']),
      );

  static JobDescriptionStruct? maybeFromMap(dynamic data) => data is Map
      ? JobDescriptionStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Role': _role,
        'Responsibilities': _responsibilities,
        'Qualifications': _qualifications,
        'Skills': _skills,
        'Education': _education,
        'Experience': _experience,
        'Benefits': _benefits,
        'RequiredDocumentList': _requiredDocumentList,
        'Keywords': _keywords,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Role': serializeParam(
          _role,
          ParamType.String,
        ),
        'Responsibilities': serializeParam(
          _responsibilities,
          ParamType.String,
        ),
        'Qualifications': serializeParam(
          _qualifications,
          ParamType.String,
        ),
        'Skills': serializeParam(
          _skills,
          ParamType.String,
        ),
        'Education': serializeParam(
          _education,
          ParamType.String,
        ),
        'Experience': serializeParam(
          _experience,
          ParamType.String,
        ),
        'Benefits': serializeParam(
          _benefits,
          ParamType.String,
        ),
        'RequiredDocumentList': serializeParam(
          _requiredDocumentList,
          ParamType.String,
        ),
        'Keywords': serializeParam(
          _keywords,
          ParamType.String,
          isList: true,
        ),
      }.withoutNulls;

  static JobDescriptionStruct fromSerializableMap(Map<String, dynamic> data) =>
      JobDescriptionStruct(
        role: deserializeParam(
          data['Role'],
          ParamType.String,
          false,
        ),
        responsibilities: deserializeParam(
          data['Responsibilities'],
          ParamType.String,
          false,
        ),
        qualifications: deserializeParam(
          data['Qualifications'],
          ParamType.String,
          false,
        ),
        skills: deserializeParam(
          data['Skills'],
          ParamType.String,
          false,
        ),
        education: deserializeParam(
          data['Education'],
          ParamType.String,
          false,
        ),
        experience: deserializeParam(
          data['Experience'],
          ParamType.String,
          false,
        ),
        benefits: deserializeParam(
          data['Benefits'],
          ParamType.String,
          false,
        ),
        requiredDocumentList: deserializeParam(
          data['RequiredDocumentList'],
          ParamType.String,
          false,
        ),
        keywords: deserializeParam<String>(
          data['Keywords'],
          ParamType.String,
          true,
        ),
      );

  @override
  String toString() => 'JobDescriptionStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is JobDescriptionStruct &&
        role == other.role &&
        responsibilities == other.responsibilities &&
        qualifications == other.qualifications &&
        skills == other.skills &&
        education == other.education &&
        experience == other.experience &&
        benefits == other.benefits &&
        requiredDocumentList == other.requiredDocumentList &&
        listEquality.equals(keywords, other.keywords);
  }

  @override
  int get hashCode => const ListEquality().hash([
        role,
        responsibilities,
        qualifications,
        skills,
        education,
        experience,
        benefits,
        requiredDocumentList,
        const ListEquality().hash(keywords)
      ]);
}

JobDescriptionStruct createJobDescriptionStruct({
  String? role,
  String? responsibilities,
  String? qualifications,
  String? skills,
  String? education,
  String? experience,
  String? benefits,
  String? requiredDocumentList,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    JobDescriptionStruct(
      role: role,
      responsibilities: responsibilities,
      qualifications: qualifications,
      skills: skills,
      education: education,
      experience: experience,
      benefits: benefits,
      requiredDocumentList: requiredDocumentList,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

JobDescriptionStruct? updateJobDescriptionStruct(
  JobDescriptionStruct? jobDescription, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    jobDescription
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addJobDescriptionStructData(
  Map<String, dynamic> firestoreData,
  JobDescriptionStruct? jobDescription,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (jobDescription == null) {
    return;
  }
  if (jobDescription.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && jobDescription.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final jobDescriptionData =
      getJobDescriptionFirestoreData(jobDescription, forFieldValue);
  final nestedData =
      jobDescriptionData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = jobDescription.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getJobDescriptionFirestoreData(
  JobDescriptionStruct? jobDescription, [
  bool forFieldValue = false,
]) {
  if (jobDescription == null) {
    return {};
  }
  final firestoreData = mapToFirestore(jobDescription.toMap());

  // Add any Firestore field values
  mapToFirestore(jobDescription.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getJobDescriptionListFirestoreData(
  List<JobDescriptionStruct>? jobDescriptions,
) =>
    jobDescriptions
        ?.map((e) => getJobDescriptionFirestoreData(e, true))
        .toList() ??
    [];
