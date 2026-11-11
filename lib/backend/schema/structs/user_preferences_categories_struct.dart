// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class UserPreferencesCategoriesStruct extends FFFirebaseStruct {
  UserPreferencesCategoriesStruct({
    String? categoriesId,
    int? categoriesPriority,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _categoriesId = categoriesId,
        _categoriesPriority = categoriesPriority,
        super(firestoreUtilData);

  // "categories_id" field.
  String? _categoriesId;
  String get categoriesId => _categoriesId ?? '';
  set categoriesId(String? val) => _categoriesId = val;

  bool hasCategoriesId() => _categoriesId != null;

  // "categories_priority" field.
  int? _categoriesPriority;
  int get categoriesPriority => _categoriesPriority ?? 0;
  set categoriesPriority(int? val) => _categoriesPriority = val;

  void incrementCategoriesPriority(int amount) =>
      categoriesPriority = categoriesPriority + amount;

  bool hasCategoriesPriority() => _categoriesPriority != null;

  static UserPreferencesCategoriesStruct fromMap(Map<String, dynamic> data) =>
      UserPreferencesCategoriesStruct(
        categoriesId: data['categories_id'] as String?,
        categoriesPriority: castToType<int>(data['categories_priority']),
      );

  static UserPreferencesCategoriesStruct? maybeFromMap(dynamic data) => data
          is Map
      ? UserPreferencesCategoriesStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'categories_id': _categoriesId,
        'categories_priority': _categoriesPriority,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'categories_id': serializeParam(
          _categoriesId,
          ParamType.String,
        ),
        'categories_priority': serializeParam(
          _categoriesPriority,
          ParamType.int,
        ),
      }.withoutNulls;

  static UserPreferencesCategoriesStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      UserPreferencesCategoriesStruct(
        categoriesId: deserializeParam(
          data['categories_id'],
          ParamType.String,
          false,
        ),
        categoriesPriority: deserializeParam(
          data['categories_priority'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'UserPreferencesCategoriesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is UserPreferencesCategoriesStruct &&
        categoriesId == other.categoriesId &&
        categoriesPriority == other.categoriesPriority;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([categoriesId, categoriesPriority]);
}

UserPreferencesCategoriesStruct createUserPreferencesCategoriesStruct({
  String? categoriesId,
  int? categoriesPriority,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    UserPreferencesCategoriesStruct(
      categoriesId: categoriesId,
      categoriesPriority: categoriesPriority,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

UserPreferencesCategoriesStruct? updateUserPreferencesCategoriesStruct(
  UserPreferencesCategoriesStruct? userPreferencesCategories, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    userPreferencesCategories
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addUserPreferencesCategoriesStructData(
  Map<String, dynamic> firestoreData,
  UserPreferencesCategoriesStruct? userPreferencesCategories,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (userPreferencesCategories == null) {
    return;
  }
  if (userPreferencesCategories.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue &&
      userPreferencesCategories.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final userPreferencesCategoriesData =
      getUserPreferencesCategoriesFirestoreData(
          userPreferencesCategories, forFieldValue);
  final nestedData =
      userPreferencesCategoriesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      userPreferencesCategories.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getUserPreferencesCategoriesFirestoreData(
  UserPreferencesCategoriesStruct? userPreferencesCategories, [
  bool forFieldValue = false,
]) {
  if (userPreferencesCategories == null) {
    return {};
  }
  final firestoreData = mapToFirestore(userPreferencesCategories.toMap());

  // Add any Firestore field values
  mapToFirestore(userPreferencesCategories.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getUserPreferencesCategoriesListFirestoreData(
  List<UserPreferencesCategoriesStruct>? userPreferencesCategoriess,
) =>
    userPreferencesCategoriess
        ?.map((e) => getUserPreferencesCategoriesFirestoreData(e, true))
        .toList() ??
    [];
