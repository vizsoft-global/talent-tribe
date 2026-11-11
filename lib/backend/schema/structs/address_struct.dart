// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class AddressStruct extends FFFirebaseStruct {
  AddressStruct({
    String? status,
    DateTime? createdAt,
    String? type,
    String? name,
    String? flatNo,
    String? street1,
    String? street2,
    String? area,
    String? city,
    String? region,
    String? country,
    String? phoneNo,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _status = status,
        _createdAt = createdAt,
        _type = type,
        _name = name,
        _flatNo = flatNo,
        _street1 = street1,
        _street2 = street2,
        _area = area,
        _city = city,
        _region = region,
        _country = country,
        _phoneNo = phoneNo,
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

  // "Type" field.
  String? _type;
  String get type => _type ?? '';
  set type(String? val) => _type = val;

  bool hasType() => _type != null;

  // "Name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "FlatNo" field.
  String? _flatNo;
  String get flatNo => _flatNo ?? '';
  set flatNo(String? val) => _flatNo = val;

  bool hasFlatNo() => _flatNo != null;

  // "Street1" field.
  String? _street1;
  String get street1 => _street1 ?? '';
  set street1(String? val) => _street1 = val;

  bool hasStreet1() => _street1 != null;

  // "Street2" field.
  String? _street2;
  String get street2 => _street2 ?? '';
  set street2(String? val) => _street2 = val;

  bool hasStreet2() => _street2 != null;

  // "Area" field.
  String? _area;
  String get area => _area ?? '';
  set area(String? val) => _area = val;

  bool hasArea() => _area != null;

  // "City" field.
  String? _city;
  String get city => _city ?? '';
  set city(String? val) => _city = val;

  bool hasCity() => _city != null;

  // "Region" field.
  String? _region;
  String get region => _region ?? '';
  set region(String? val) => _region = val;

  bool hasRegion() => _region != null;

  // "Country" field.
  String? _country;
  String get country => _country ?? '';
  set country(String? val) => _country = val;

  bool hasCountry() => _country != null;

  // "PhoneNo" field.
  String? _phoneNo;
  String get phoneNo => _phoneNo ?? '';
  set phoneNo(String? val) => _phoneNo = val;

  bool hasPhoneNo() => _phoneNo != null;

  static AddressStruct fromMap(Map<String, dynamic> data) => AddressStruct(
        status: data['Status'] as String?,
        createdAt: data['CreatedAt'] as DateTime?,
        type: data['Type'] as String?,
        name: data['Name'] as String?,
        flatNo: data['FlatNo'] as String?,
        street1: data['Street1'] as String?,
        street2: data['Street2'] as String?,
        area: data['Area'] as String?,
        city: data['City'] as String?,
        region: data['Region'] as String?,
        country: data['Country'] as String?,
        phoneNo: data['PhoneNo'] as String?,
      );

  static AddressStruct? maybeFromMap(dynamic data) =>
      data is Map ? AddressStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'Status': _status,
        'CreatedAt': _createdAt,
        'Type': _type,
        'Name': _name,
        'FlatNo': _flatNo,
        'Street1': _street1,
        'Street2': _street2,
        'Area': _area,
        'City': _city,
        'Region': _region,
        'Country': _country,
        'PhoneNo': _phoneNo,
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
        'Type': serializeParam(
          _type,
          ParamType.String,
        ),
        'Name': serializeParam(
          _name,
          ParamType.String,
        ),
        'FlatNo': serializeParam(
          _flatNo,
          ParamType.String,
        ),
        'Street1': serializeParam(
          _street1,
          ParamType.String,
        ),
        'Street2': serializeParam(
          _street2,
          ParamType.String,
        ),
        'Area': serializeParam(
          _area,
          ParamType.String,
        ),
        'City': serializeParam(
          _city,
          ParamType.String,
        ),
        'Region': serializeParam(
          _region,
          ParamType.String,
        ),
        'Country': serializeParam(
          _country,
          ParamType.String,
        ),
        'PhoneNo': serializeParam(
          _phoneNo,
          ParamType.String,
        ),
      }.withoutNulls;

  static AddressStruct fromSerializableMap(Map<String, dynamic> data) =>
      AddressStruct(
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
        type: deserializeParam(
          data['Type'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['Name'],
          ParamType.String,
          false,
        ),
        flatNo: deserializeParam(
          data['FlatNo'],
          ParamType.String,
          false,
        ),
        street1: deserializeParam(
          data['Street1'],
          ParamType.String,
          false,
        ),
        street2: deserializeParam(
          data['Street2'],
          ParamType.String,
          false,
        ),
        area: deserializeParam(
          data['Area'],
          ParamType.String,
          false,
        ),
        city: deserializeParam(
          data['City'],
          ParamType.String,
          false,
        ),
        region: deserializeParam(
          data['Region'],
          ParamType.String,
          false,
        ),
        country: deserializeParam(
          data['Country'],
          ParamType.String,
          false,
        ),
        phoneNo: deserializeParam(
          data['PhoneNo'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'AddressStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is AddressStruct &&
        status == other.status &&
        createdAt == other.createdAt &&
        type == other.type &&
        name == other.name &&
        flatNo == other.flatNo &&
        street1 == other.street1 &&
        street2 == other.street2 &&
        area == other.area &&
        city == other.city &&
        region == other.region &&
        country == other.country &&
        phoneNo == other.phoneNo;
  }

  @override
  int get hashCode => const ListEquality().hash([
        status,
        createdAt,
        type,
        name,
        flatNo,
        street1,
        street2,
        area,
        city,
        region,
        country,
        phoneNo
      ]);
}

AddressStruct createAddressStruct({
  String? status,
  DateTime? createdAt,
  String? type,
  String? name,
  String? flatNo,
  String? street1,
  String? street2,
  String? area,
  String? city,
  String? region,
  String? country,
  String? phoneNo,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    AddressStruct(
      status: status,
      createdAt: createdAt,
      type: type,
      name: name,
      flatNo: flatNo,
      street1: street1,
      street2: street2,
      area: area,
      city: city,
      region: region,
      country: country,
      phoneNo: phoneNo,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

AddressStruct? updateAddressStruct(
  AddressStruct? address, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    address
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addAddressStructData(
  Map<String, dynamic> firestoreData,
  AddressStruct? address,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (address == null) {
    return;
  }
  if (address.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && address.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final addressData = getAddressFirestoreData(address, forFieldValue);
  final nestedData = addressData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = address.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getAddressFirestoreData(
  AddressStruct? address, [
  bool forFieldValue = false,
]) {
  if (address == null) {
    return {};
  }
  final firestoreData = mapToFirestore(address.toMap());

  // Add any Firestore field values
  mapToFirestore(address.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getAddressListFirestoreData(
  List<AddressStruct>? addresss,
) =>
    addresss?.map((e) => getAddressFirestoreData(e, true)).toList() ?? [];
