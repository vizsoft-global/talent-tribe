// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class MemberDetailsStruct extends FFFirebaseStruct {
  MemberDetailsStruct({
    String? uid,
    String? name,
    String? image,
    String? email,
    String? phone,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _uid = uid,
        _name = name,
        _image = image,
        _email = email,
        _phone = phone,
        super(firestoreUtilData);

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  set uid(String? val) => _uid = val;

  bool hasUid() => _uid != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  set email(String? val) => _email = val;

  bool hasEmail() => _email != null;

  // "phone" field.
  String? _phone;
  String get phone => _phone ?? '';
  set phone(String? val) => _phone = val;

  bool hasPhone() => _phone != null;

  static MemberDetailsStruct fromMap(Map<String, dynamic> data) =>
      MemberDetailsStruct(
        uid: data['uid'] as String?,
        name: data['name'] as String?,
        image: data['image'] as String?,
        email: data['email'] as String?,
        phone: data['phone'] as String?,
      );

  static MemberDetailsStruct? maybeFromMap(dynamic data) => data is Map
      ? MemberDetailsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'uid': _uid,
        'name': _name,
        'image': _image,
        'email': _email,
        'phone': _phone,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'uid': serializeParam(
          _uid,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'email': serializeParam(
          _email,
          ParamType.String,
        ),
        'phone': serializeParam(
          _phone,
          ParamType.String,
        ),
      }.withoutNulls;

  static MemberDetailsStruct fromSerializableMap(Map<String, dynamic> data) =>
      MemberDetailsStruct(
        uid: deserializeParam(
          data['uid'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        email: deserializeParam(
          data['email'],
          ParamType.String,
          false,
        ),
        phone: deserializeParam(
          data['phone'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'MemberDetailsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is MemberDetailsStruct &&
        uid == other.uid &&
        name == other.name &&
        image == other.image &&
        email == other.email &&
        phone == other.phone;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([uid, name, image, email, phone]);
}

MemberDetailsStruct createMemberDetailsStruct({
  String? uid,
  String? name,
  String? image,
  String? email,
  String? phone,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    MemberDetailsStruct(
      uid: uid,
      name: name,
      image: image,
      email: email,
      phone: phone,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

MemberDetailsStruct? updateMemberDetailsStruct(
  MemberDetailsStruct? memberDetails, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    memberDetails
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addMemberDetailsStructData(
  Map<String, dynamic> firestoreData,
  MemberDetailsStruct? memberDetails,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (memberDetails == null) {
    return;
  }
  if (memberDetails.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && memberDetails.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final memberDetailsData =
      getMemberDetailsFirestoreData(memberDetails, forFieldValue);
  final nestedData =
      memberDetailsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = memberDetails.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getMemberDetailsFirestoreData(
  MemberDetailsStruct? memberDetails, [
  bool forFieldValue = false,
]) {
  if (memberDetails == null) {
    return {};
  }
  final firestoreData = mapToFirestore(memberDetails.toMap());

  // Add any Firestore field values
  mapToFirestore(memberDetails.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getMemberDetailsListFirestoreData(
  List<MemberDetailsStruct>? memberDetailss,
) =>
    memberDetailss
        ?.map((e) => getMemberDetailsFirestoreData(e, true))
        .toList() ??
    [];
