// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class UserRecentViewListStruct extends FFFirebaseStruct {
  UserRecentViewListStruct({
    String? name,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        super(firestoreUtilData);

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  static UserRecentViewListStruct fromMap(Map<String, dynamic> data) =>
      UserRecentViewListStruct(
        name: data['name'] as String?,
      );

  static UserRecentViewListStruct? maybeFromMap(dynamic data) => data is Map
      ? UserRecentViewListStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
      }.withoutNulls;

  static UserRecentViewListStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      UserRecentViewListStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'UserRecentViewListStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is UserRecentViewListStruct && name == other.name;
  }

  @override
  int get hashCode => const ListEquality().hash([name]);
}

UserRecentViewListStruct createUserRecentViewListStruct({
  String? name,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    UserRecentViewListStruct(
      name: name,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

UserRecentViewListStruct? updateUserRecentViewListStruct(
  UserRecentViewListStruct? userRecentViewList, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    userRecentViewList
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addUserRecentViewListStructData(
  Map<String, dynamic> firestoreData,
  UserRecentViewListStruct? userRecentViewList,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (userRecentViewList == null) {
    return;
  }
  if (userRecentViewList.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && userRecentViewList.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final userRecentViewListData =
      getUserRecentViewListFirestoreData(userRecentViewList, forFieldValue);
  final nestedData =
      userRecentViewListData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      userRecentViewList.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getUserRecentViewListFirestoreData(
  UserRecentViewListStruct? userRecentViewList, [
  bool forFieldValue = false,
]) {
  if (userRecentViewList == null) {
    return {};
  }
  final firestoreData = mapToFirestore(userRecentViewList.toMap());

  // Add any Firestore field values
  mapToFirestore(userRecentViewList.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getUserRecentViewListListFirestoreData(
  List<UserRecentViewListStruct>? userRecentViewLists,
) =>
    userRecentViewLists
        ?.map((e) => getUserRecentViewListFirestoreData(e, true))
        .toList() ??
    [];
