// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ColorTypeStruct extends FFFirebaseStruct {
  ColorTypeStruct({
    String? status,
    DateTime? createdAt,
    String? primary,
    String? secondary,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _status = status,
        _createdAt = createdAt,
        _primary = primary,
        _secondary = secondary,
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

  // "Primary" field.
  String? _primary;
  String get primary => _primary ?? '';
  set primary(String? val) => _primary = val;

  bool hasPrimary() => _primary != null;

  // "Secondary" field.
  String? _secondary;
  String get secondary => _secondary ?? '';
  set secondary(String? val) => _secondary = val;

  bool hasSecondary() => _secondary != null;

  static ColorTypeStruct fromMap(Map<String, dynamic> data) => ColorTypeStruct(
        status: data['Status'] as String?,
        createdAt: data['CreatedAt'] as DateTime?,
        primary: data['Primary'] as String?,
        secondary: data['Secondary'] as String?,
      );

  static ColorTypeStruct? maybeFromMap(dynamic data) => data is Map
      ? ColorTypeStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Status': _status,
        'CreatedAt': _createdAt,
        'Primary': _primary,
        'Secondary': _secondary,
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
        'Primary': serializeParam(
          _primary,
          ParamType.String,
        ),
        'Secondary': serializeParam(
          _secondary,
          ParamType.String,
        ),
      }.withoutNulls;

  static ColorTypeStruct fromSerializableMap(Map<String, dynamic> data) =>
      ColorTypeStruct(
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
        primary: deserializeParam(
          data['Primary'],
          ParamType.String,
          false,
        ),
        secondary: deserializeParam(
          data['Secondary'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ColorTypeStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ColorTypeStruct &&
        status == other.status &&
        createdAt == other.createdAt &&
        primary == other.primary &&
        secondary == other.secondary;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([status, createdAt, primary, secondary]);
}

ColorTypeStruct createColorTypeStruct({
  String? status,
  DateTime? createdAt,
  String? primary,
  String? secondary,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ColorTypeStruct(
      status: status,
      createdAt: createdAt,
      primary: primary,
      secondary: secondary,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ColorTypeStruct? updateColorTypeStruct(
  ColorTypeStruct? colorType, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    colorType
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addColorTypeStructData(
  Map<String, dynamic> firestoreData,
  ColorTypeStruct? colorType,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (colorType == null) {
    return;
  }
  if (colorType.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && colorType.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final colorTypeData = getColorTypeFirestoreData(colorType, forFieldValue);
  final nestedData = colorTypeData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = colorType.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getColorTypeFirestoreData(
  ColorTypeStruct? colorType, [
  bool forFieldValue = false,
]) {
  if (colorType == null) {
    return {};
  }
  final firestoreData = mapToFirestore(colorType.toMap());

  // Add any Firestore field values
  mapToFirestore(colorType.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getColorTypeListFirestoreData(
  List<ColorTypeStruct>? colorTypes,
) =>
    colorTypes?.map((e) => getColorTypeFirestoreData(e, true)).toList() ?? [];
