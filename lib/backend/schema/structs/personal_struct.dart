// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class PersonalStruct extends FFFirebaseStruct {
  PersonalStruct({
    String? fullName,
    String? namePrefix,
    DateTime? dateofBirth,
    String? email,
    int? age,
    String? gender,
    String? marriedStatus,
    String? bio,
    String? phone1,
    String? phone2,
    String? whatsApp,
    String? linkedIn,
    String? nationality,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _fullName = fullName,
        _namePrefix = namePrefix,
        _dateofBirth = dateofBirth,
        _email = email,
        _age = age,
        _gender = gender,
        _marriedStatus = marriedStatus,
        _bio = bio,
        _phone1 = phone1,
        _phone2 = phone2,
        _whatsApp = whatsApp,
        _linkedIn = linkedIn,
        _nationality = nationality,
        super(firestoreUtilData);

  // "FullName" field.
  String? _fullName;
  String get fullName => _fullName ?? '';
  set fullName(String? val) => _fullName = val;

  bool hasFullName() => _fullName != null;

  // "NamePrefix" field.
  String? _namePrefix;
  String get namePrefix => _namePrefix ?? '';
  set namePrefix(String? val) => _namePrefix = val;

  bool hasNamePrefix() => _namePrefix != null;

  // "DateofBirth" field.
  DateTime? _dateofBirth;
  DateTime? get dateofBirth => _dateofBirth;
  set dateofBirth(DateTime? val) => _dateofBirth = val;

  bool hasDateofBirth() => _dateofBirth != null;

  // "Email" field.
  String? _email;
  String get email => _email ?? '';
  set email(String? val) => _email = val;

  bool hasEmail() => _email != null;

  // "Age" field.
  int? _age;
  int get age => _age ?? 0;
  set age(int? val) => _age = val;

  void incrementAge(int amount) => age = age + amount;

  bool hasAge() => _age != null;

  // "Gender" field.
  String? _gender;
  String get gender => _gender ?? '';
  set gender(String? val) => _gender = val;

  bool hasGender() => _gender != null;

  // "MarriedStatus" field.
  String? _marriedStatus;
  String get marriedStatus => _marriedStatus ?? '';
  set marriedStatus(String? val) => _marriedStatus = val;

  bool hasMarriedStatus() => _marriedStatus != null;

  // "Bio" field.
  String? _bio;
  String get bio => _bio ?? '';
  set bio(String? val) => _bio = val;

  bool hasBio() => _bio != null;

  // "Phone1" field.
  String? _phone1;
  String get phone1 => _phone1 ?? '';
  set phone1(String? val) => _phone1 = val;

  bool hasPhone1() => _phone1 != null;

  // "Phone2" field.
  String? _phone2;
  String get phone2 => _phone2 ?? '';
  set phone2(String? val) => _phone2 = val;

  bool hasPhone2() => _phone2 != null;

  // "WhatsApp" field.
  String? _whatsApp;
  String get whatsApp => _whatsApp ?? '';
  set whatsApp(String? val) => _whatsApp = val;

  bool hasWhatsApp() => _whatsApp != null;

  // "LinkedIn" field.
  String? _linkedIn;
  String get linkedIn => _linkedIn ?? '';
  set linkedIn(String? val) => _linkedIn = val;

  bool hasLinkedIn() => _linkedIn != null;

  // "Nationality" field.
  String? _nationality;
  String get nationality => _nationality ?? '';
  set nationality(String? val) => _nationality = val;

  bool hasNationality() => _nationality != null;

  static PersonalStruct fromMap(Map<String, dynamic> data) => PersonalStruct(
        fullName: data['FullName'] as String?,
        namePrefix: data['NamePrefix'] as String?,
        dateofBirth: data['DateofBirth'] as DateTime?,
        email: data['Email'] as String?,
        age: castToType<int>(data['Age']),
        gender: data['Gender'] as String?,
        marriedStatus: data['MarriedStatus'] as String?,
        bio: data['Bio'] as String?,
        phone1: data['Phone1'] as String?,
        phone2: data['Phone2'] as String?,
        whatsApp: data['WhatsApp'] as String?,
        linkedIn: data['LinkedIn'] as String?,
        nationality: data['Nationality'] as String?,
      );

  static PersonalStruct? maybeFromMap(dynamic data) =>
      data is Map ? PersonalStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'FullName': _fullName,
        'NamePrefix': _namePrefix,
        'DateofBirth': _dateofBirth,
        'Email': _email,
        'Age': _age,
        'Gender': _gender,
        'MarriedStatus': _marriedStatus,
        'Bio': _bio,
        'Phone1': _phone1,
        'Phone2': _phone2,
        'WhatsApp': _whatsApp,
        'LinkedIn': _linkedIn,
        'Nationality': _nationality,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'FullName': serializeParam(
          _fullName,
          ParamType.String,
        ),
        'NamePrefix': serializeParam(
          _namePrefix,
          ParamType.String,
        ),
        'DateofBirth': serializeParam(
          _dateofBirth,
          ParamType.DateTime,
        ),
        'Email': serializeParam(
          _email,
          ParamType.String,
        ),
        'Age': serializeParam(
          _age,
          ParamType.int,
        ),
        'Gender': serializeParam(
          _gender,
          ParamType.String,
        ),
        'MarriedStatus': serializeParam(
          _marriedStatus,
          ParamType.String,
        ),
        'Bio': serializeParam(
          _bio,
          ParamType.String,
        ),
        'Phone1': serializeParam(
          _phone1,
          ParamType.String,
        ),
        'Phone2': serializeParam(
          _phone2,
          ParamType.String,
        ),
        'WhatsApp': serializeParam(
          _whatsApp,
          ParamType.String,
        ),
        'LinkedIn': serializeParam(
          _linkedIn,
          ParamType.String,
        ),
        'Nationality': serializeParam(
          _nationality,
          ParamType.String,
        ),
      }.withoutNulls;

  static PersonalStruct fromSerializableMap(Map<String, dynamic> data) =>
      PersonalStruct(
        fullName: deserializeParam(
          data['FullName'],
          ParamType.String,
          false,
        ),
        namePrefix: deserializeParam(
          data['NamePrefix'],
          ParamType.String,
          false,
        ),
        dateofBirth: deserializeParam(
          data['DateofBirth'],
          ParamType.DateTime,
          false,
        ),
        email: deserializeParam(
          data['Email'],
          ParamType.String,
          false,
        ),
        age: deserializeParam(
          data['Age'],
          ParamType.int,
          false,
        ),
        gender: deserializeParam(
          data['Gender'],
          ParamType.String,
          false,
        ),
        marriedStatus: deserializeParam(
          data['MarriedStatus'],
          ParamType.String,
          false,
        ),
        bio: deserializeParam(
          data['Bio'],
          ParamType.String,
          false,
        ),
        phone1: deserializeParam(
          data['Phone1'],
          ParamType.String,
          false,
        ),
        phone2: deserializeParam(
          data['Phone2'],
          ParamType.String,
          false,
        ),
        whatsApp: deserializeParam(
          data['WhatsApp'],
          ParamType.String,
          false,
        ),
        linkedIn: deserializeParam(
          data['LinkedIn'],
          ParamType.String,
          false,
        ),
        nationality: deserializeParam(
          data['Nationality'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PersonalStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PersonalStruct &&
        fullName == other.fullName &&
        namePrefix == other.namePrefix &&
        dateofBirth == other.dateofBirth &&
        email == other.email &&
        age == other.age &&
        gender == other.gender &&
        marriedStatus == other.marriedStatus &&
        bio == other.bio &&
        phone1 == other.phone1 &&
        phone2 == other.phone2 &&
        whatsApp == other.whatsApp &&
        linkedIn == other.linkedIn &&
        nationality == other.nationality;
  }

  @override
  int get hashCode => const ListEquality().hash([
        fullName,
        namePrefix,
        dateofBirth,
        email,
        age,
        gender,
        marriedStatus,
        bio,
        phone1,
        phone2,
        whatsApp,
        linkedIn,
        nationality
      ]);
}

PersonalStruct createPersonalStruct({
  String? fullName,
  String? namePrefix,
  DateTime? dateofBirth,
  String? email,
  int? age,
  String? gender,
  String? marriedStatus,
  String? bio,
  String? phone1,
  String? phone2,
  String? whatsApp,
  String? linkedIn,
  String? nationality,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PersonalStruct(
      fullName: fullName,
      namePrefix: namePrefix,
      dateofBirth: dateofBirth,
      email: email,
      age: age,
      gender: gender,
      marriedStatus: marriedStatus,
      bio: bio,
      phone1: phone1,
      phone2: phone2,
      whatsApp: whatsApp,
      linkedIn: linkedIn,
      nationality: nationality,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PersonalStruct? updatePersonalStruct(
  PersonalStruct? personal, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    personal
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPersonalStructData(
  Map<String, dynamic> firestoreData,
  PersonalStruct? personal,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (personal == null) {
    return;
  }
  if (personal.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && personal.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final personalData = getPersonalFirestoreData(personal, forFieldValue);
  final nestedData = personalData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = personal.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPersonalFirestoreData(
  PersonalStruct? personal, [
  bool forFieldValue = false,
]) {
  if (personal == null) {
    return {};
  }
  final firestoreData = mapToFirestore(personal.toMap());

  // Add any Firestore field values
  mapToFirestore(personal.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPersonalListFirestoreData(
  List<PersonalStruct>? personals,
) =>
    personals?.map((e) => getPersonalFirestoreData(e, true)).toList() ?? [];
