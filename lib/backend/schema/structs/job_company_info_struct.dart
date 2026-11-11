// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class JobCompanyInfoStruct extends FFFirebaseStruct {
  JobCompanyInfoStruct({
    String? name,
    String? description,
    String? websiteLink,
    String? linkedInLink,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _description = description,
        _websiteLink = websiteLink,
        _linkedInLink = linkedInLink,
        super(firestoreUtilData);

  // "Name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "Description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "WebsiteLink" field.
  String? _websiteLink;
  String get websiteLink => _websiteLink ?? '';
  set websiteLink(String? val) => _websiteLink = val;

  bool hasWebsiteLink() => _websiteLink != null;

  // "LinkedInLink" field.
  String? _linkedInLink;
  String get linkedInLink => _linkedInLink ?? '';
  set linkedInLink(String? val) => _linkedInLink = val;

  bool hasLinkedInLink() => _linkedInLink != null;

  static JobCompanyInfoStruct fromMap(Map<String, dynamic> data) =>
      JobCompanyInfoStruct(
        name: data['Name'] as String?,
        description: data['Description'] as String?,
        websiteLink: data['WebsiteLink'] as String?,
        linkedInLink: data['LinkedInLink'] as String?,
      );

  static JobCompanyInfoStruct? maybeFromMap(dynamic data) => data is Map
      ? JobCompanyInfoStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Name': _name,
        'Description': _description,
        'WebsiteLink': _websiteLink,
        'LinkedInLink': _linkedInLink,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Name': serializeParam(
          _name,
          ParamType.String,
        ),
        'Description': serializeParam(
          _description,
          ParamType.String,
        ),
        'WebsiteLink': serializeParam(
          _websiteLink,
          ParamType.String,
        ),
        'LinkedInLink': serializeParam(
          _linkedInLink,
          ParamType.String,
        ),
      }.withoutNulls;

  static JobCompanyInfoStruct fromSerializableMap(Map<String, dynamic> data) =>
      JobCompanyInfoStruct(
        name: deserializeParam(
          data['Name'],
          ParamType.String,
          false,
        ),
        description: deserializeParam(
          data['Description'],
          ParamType.String,
          false,
        ),
        websiteLink: deserializeParam(
          data['WebsiteLink'],
          ParamType.String,
          false,
        ),
        linkedInLink: deserializeParam(
          data['LinkedInLink'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'JobCompanyInfoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is JobCompanyInfoStruct &&
        name == other.name &&
        description == other.description &&
        websiteLink == other.websiteLink &&
        linkedInLink == other.linkedInLink;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([name, description, websiteLink, linkedInLink]);
}

JobCompanyInfoStruct createJobCompanyInfoStruct({
  String? name,
  String? description,
  String? websiteLink,
  String? linkedInLink,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    JobCompanyInfoStruct(
      name: name,
      description: description,
      websiteLink: websiteLink,
      linkedInLink: linkedInLink,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

JobCompanyInfoStruct? updateJobCompanyInfoStruct(
  JobCompanyInfoStruct? jobCompanyInfo, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    jobCompanyInfo
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addJobCompanyInfoStructData(
  Map<String, dynamic> firestoreData,
  JobCompanyInfoStruct? jobCompanyInfo,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (jobCompanyInfo == null) {
    return;
  }
  if (jobCompanyInfo.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && jobCompanyInfo.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final jobCompanyInfoData =
      getJobCompanyInfoFirestoreData(jobCompanyInfo, forFieldValue);
  final nestedData =
      jobCompanyInfoData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = jobCompanyInfo.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getJobCompanyInfoFirestoreData(
  JobCompanyInfoStruct? jobCompanyInfo, [
  bool forFieldValue = false,
]) {
  if (jobCompanyInfo == null) {
    return {};
  }
  final firestoreData = mapToFirestore(jobCompanyInfo.toMap());

  // Add any Firestore field values
  mapToFirestore(jobCompanyInfo.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getJobCompanyInfoListFirestoreData(
  List<JobCompanyInfoStruct>? jobCompanyInfos,
) =>
    jobCompanyInfos
        ?.map((e) => getJobCompanyInfoFirestoreData(e, true))
        .toList() ??
    [];
