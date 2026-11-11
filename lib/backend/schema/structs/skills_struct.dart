// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class SkillsStruct extends FFFirebaseStruct {
  SkillsStruct({
    String? status,
    DateTime? createdAt,
    String? name,
    String? skillID,
    int? rating,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _status = status,
        _createdAt = createdAt,
        _name = name,
        _skillID = skillID,
        _rating = rating,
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

  // "Name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "SkillID" field.
  String? _skillID;
  String get skillID => _skillID ?? '';
  set skillID(String? val) => _skillID = val;

  bool hasSkillID() => _skillID != null;

  // "Rating" field.
  int? _rating;
  int get rating => _rating ?? 0;
  set rating(int? val) => _rating = val;

  void incrementRating(int amount) => rating = rating + amount;

  bool hasRating() => _rating != null;

  static SkillsStruct fromMap(Map<String, dynamic> data) => SkillsStruct(
        status: data['Status'] as String?,
        createdAt: data['CreatedAt'] as DateTime?,
        name: data['Name'] as String?,
        skillID: data['SkillID'] as String?,
        rating: castToType<int>(data['Rating']),
      );

  static SkillsStruct? maybeFromMap(dynamic data) =>
      data is Map ? SkillsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'Status': _status,
        'CreatedAt': _createdAt,
        'Name': _name,
        'SkillID': _skillID,
        'Rating': _rating,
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
        'Name': serializeParam(
          _name,
          ParamType.String,
        ),
        'SkillID': serializeParam(
          _skillID,
          ParamType.String,
        ),
        'Rating': serializeParam(
          _rating,
          ParamType.int,
        ),
      }.withoutNulls;

  static SkillsStruct fromSerializableMap(Map<String, dynamic> data) =>
      SkillsStruct(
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
        name: deserializeParam(
          data['Name'],
          ParamType.String,
          false,
        ),
        skillID: deserializeParam(
          data['SkillID'],
          ParamType.String,
          false,
        ),
        rating: deserializeParam(
          data['Rating'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'SkillsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SkillsStruct &&
        status == other.status &&
        createdAt == other.createdAt &&
        name == other.name &&
        skillID == other.skillID &&
        rating == other.rating;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([status, createdAt, name, skillID, rating]);
}

SkillsStruct createSkillsStruct({
  String? status,
  DateTime? createdAt,
  String? name,
  String? skillID,
  int? rating,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    SkillsStruct(
      status: status,
      createdAt: createdAt,
      name: name,
      skillID: skillID,
      rating: rating,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

SkillsStruct? updateSkillsStruct(
  SkillsStruct? skills, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    skills
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addSkillsStructData(
  Map<String, dynamic> firestoreData,
  SkillsStruct? skills,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (skills == null) {
    return;
  }
  if (skills.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && skills.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final skillsData = getSkillsFirestoreData(skills, forFieldValue);
  final nestedData = skillsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = skills.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getSkillsFirestoreData(
  SkillsStruct? skills, [
  bool forFieldValue = false,
]) {
  if (skills == null) {
    return {};
  }
  final firestoreData = mapToFirestore(skills.toMap());

  // Add any Firestore field values
  mapToFirestore(skills.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getSkillsListFirestoreData(
  List<SkillsStruct>? skillss,
) =>
    skillss?.map((e) => getSkillsFirestoreData(e, true)).toList() ?? [];
