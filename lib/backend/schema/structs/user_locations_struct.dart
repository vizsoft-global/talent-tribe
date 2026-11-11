// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserLocationsStruct extends FFFirebaseStruct {
  UserLocationsStruct({
    String? countryName,
    String? countryISO,
    String? stateName,
    String? stateISO,
    String? cityName,
    String? cityISO,
    LocationListStruct? locationList,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _countryName = countryName,
        _countryISO = countryISO,
        _stateName = stateName,
        _stateISO = stateISO,
        _cityName = cityName,
        _cityISO = cityISO,
        _locationList = locationList,
        super(firestoreUtilData);

  // "CountryName" field.
  String? _countryName;
  String get countryName => _countryName ?? '';
  set countryName(String? val) => _countryName = val;

  bool hasCountryName() => _countryName != null;

  // "CountryISO" field.
  String? _countryISO;
  String get countryISO => _countryISO ?? '';
  set countryISO(String? val) => _countryISO = val;

  bool hasCountryISO() => _countryISO != null;

  // "StateName" field.
  String? _stateName;
  String get stateName => _stateName ?? '';
  set stateName(String? val) => _stateName = val;

  bool hasStateName() => _stateName != null;

  // "StateISO" field.
  String? _stateISO;
  String get stateISO => _stateISO ?? '';
  set stateISO(String? val) => _stateISO = val;

  bool hasStateISO() => _stateISO != null;

  // "CityName" field.
  String? _cityName;
  String get cityName => _cityName ?? '';
  set cityName(String? val) => _cityName = val;

  bool hasCityName() => _cityName != null;

  // "CityISO" field.
  String? _cityISO;
  String get cityISO => _cityISO ?? '';
  set cityISO(String? val) => _cityISO = val;

  bool hasCityISO() => _cityISO != null;

  // "LocationList" field.
  LocationListStruct? _locationList;
  LocationListStruct get locationList => _locationList ?? LocationListStruct();
  set locationList(LocationListStruct? val) => _locationList = val;

  void updateLocationList(Function(LocationListStruct) updateFn) {
    updateFn(_locationList ??= LocationListStruct());
  }

  bool hasLocationList() => _locationList != null;

  static UserLocationsStruct fromMap(Map<String, dynamic> data) =>
      UserLocationsStruct(
        countryName: data['CountryName'] as String?,
        countryISO: data['CountryISO'] as String?,
        stateName: data['StateName'] as String?,
        stateISO: data['StateISO'] as String?,
        cityName: data['CityName'] as String?,
        cityISO: data['CityISO'] as String?,
        locationList: data['LocationList'] is LocationListStruct
            ? data['LocationList']
            : LocationListStruct.maybeFromMap(data['LocationList']),
      );

  static UserLocationsStruct? maybeFromMap(dynamic data) => data is Map
      ? UserLocationsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'CountryName': _countryName,
        'CountryISO': _countryISO,
        'StateName': _stateName,
        'StateISO': _stateISO,
        'CityName': _cityName,
        'CityISO': _cityISO,
        'LocationList': _locationList?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'CountryName': serializeParam(
          _countryName,
          ParamType.String,
        ),
        'CountryISO': serializeParam(
          _countryISO,
          ParamType.String,
        ),
        'StateName': serializeParam(
          _stateName,
          ParamType.String,
        ),
        'StateISO': serializeParam(
          _stateISO,
          ParamType.String,
        ),
        'CityName': serializeParam(
          _cityName,
          ParamType.String,
        ),
        'CityISO': serializeParam(
          _cityISO,
          ParamType.String,
        ),
        'LocationList': serializeParam(
          _locationList,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static UserLocationsStruct fromSerializableMap(Map<String, dynamic> data) =>
      UserLocationsStruct(
        countryName: deserializeParam(
          data['CountryName'],
          ParamType.String,
          false,
        ),
        countryISO: deserializeParam(
          data['CountryISO'],
          ParamType.String,
          false,
        ),
        stateName: deserializeParam(
          data['StateName'],
          ParamType.String,
          false,
        ),
        stateISO: deserializeParam(
          data['StateISO'],
          ParamType.String,
          false,
        ),
        cityName: deserializeParam(
          data['CityName'],
          ParamType.String,
          false,
        ),
        cityISO: deserializeParam(
          data['CityISO'],
          ParamType.String,
          false,
        ),
        locationList: deserializeStructParam(
          data['LocationList'],
          ParamType.DataStruct,
          false,
          structBuilder: LocationListStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'UserLocationsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is UserLocationsStruct &&
        countryName == other.countryName &&
        countryISO == other.countryISO &&
        stateName == other.stateName &&
        stateISO == other.stateISO &&
        cityName == other.cityName &&
        cityISO == other.cityISO &&
        locationList == other.locationList;
  }

  @override
  int get hashCode => const ListEquality().hash([
        countryName,
        countryISO,
        stateName,
        stateISO,
        cityName,
        cityISO,
        locationList
      ]);
}

UserLocationsStruct createUserLocationsStruct({
  String? countryName,
  String? countryISO,
  String? stateName,
  String? stateISO,
  String? cityName,
  String? cityISO,
  LocationListStruct? locationList,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    UserLocationsStruct(
      countryName: countryName,
      countryISO: countryISO,
      stateName: stateName,
      stateISO: stateISO,
      cityName: cityName,
      cityISO: cityISO,
      locationList:
          locationList ?? (clearUnsetFields ? LocationListStruct() : null),
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

UserLocationsStruct? updateUserLocationsStruct(
  UserLocationsStruct? userLocations, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    userLocations
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addUserLocationsStructData(
  Map<String, dynamic> firestoreData,
  UserLocationsStruct? userLocations,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (userLocations == null) {
    return;
  }
  if (userLocations.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && userLocations.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final userLocationsData =
      getUserLocationsFirestoreData(userLocations, forFieldValue);
  final nestedData =
      userLocationsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = userLocations.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getUserLocationsFirestoreData(
  UserLocationsStruct? userLocations, [
  bool forFieldValue = false,
]) {
  if (userLocations == null) {
    return {};
  }
  final firestoreData = mapToFirestore(userLocations.toMap());

  // Handle nested data for "LocationList" field.
  addLocationListStructData(
    firestoreData,
    userLocations.hasLocationList() ? userLocations.locationList : null,
    'LocationList',
    forFieldValue,
  );

  // Add any Firestore field values
  mapToFirestore(userLocations.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getUserLocationsListFirestoreData(
  List<UserLocationsStruct>? userLocationss,
) =>
    userLocationss
        ?.map((e) => getUserLocationsFirestoreData(e, true))
        .toList() ??
    [];
