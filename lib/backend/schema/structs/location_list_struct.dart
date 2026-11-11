// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LocationListStruct extends FFFirebaseStruct {
  LocationListStruct({
    List<String>? countryList,
    List<String>? countryISOList,
    List<String>? stateList,
    List<String>? stateISOList,
    List<String>? cityList,
    List<String>? cityISOList,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _countryList = countryList,
        _countryISOList = countryISOList,
        _stateList = stateList,
        _stateISOList = stateISOList,
        _cityList = cityList,
        _cityISOList = cityISOList,
        super(firestoreUtilData);

  // "CountryList" field.
  List<String>? _countryList;
  List<String> get countryList => _countryList ?? const [];
  set countryList(List<String>? val) => _countryList = val;

  void updateCountryList(Function(List<String>) updateFn) {
    updateFn(_countryList ??= []);
  }

  bool hasCountryList() => _countryList != null;

  // "CountryISOList" field.
  List<String>? _countryISOList;
  List<String> get countryISOList => _countryISOList ?? const [];
  set countryISOList(List<String>? val) => _countryISOList = val;

  void updateCountryISOList(Function(List<String>) updateFn) {
    updateFn(_countryISOList ??= []);
  }

  bool hasCountryISOList() => _countryISOList != null;

  // "StateList" field.
  List<String>? _stateList;
  List<String> get stateList => _stateList ?? const [];
  set stateList(List<String>? val) => _stateList = val;

  void updateStateList(Function(List<String>) updateFn) {
    updateFn(_stateList ??= []);
  }

  bool hasStateList() => _stateList != null;

  // "StateISOList" field.
  List<String>? _stateISOList;
  List<String> get stateISOList => _stateISOList ?? const [];
  set stateISOList(List<String>? val) => _stateISOList = val;

  void updateStateISOList(Function(List<String>) updateFn) {
    updateFn(_stateISOList ??= []);
  }

  bool hasStateISOList() => _stateISOList != null;

  // "CityList" field.
  List<String>? _cityList;
  List<String> get cityList => _cityList ?? const [];
  set cityList(List<String>? val) => _cityList = val;

  void updateCityList(Function(List<String>) updateFn) {
    updateFn(_cityList ??= []);
  }

  bool hasCityList() => _cityList != null;

  // "CityISOList" field.
  List<String>? _cityISOList;
  List<String> get cityISOList => _cityISOList ?? const [];
  set cityISOList(List<String>? val) => _cityISOList = val;

  void updateCityISOList(Function(List<String>) updateFn) {
    updateFn(_cityISOList ??= []);
  }

  bool hasCityISOList() => _cityISOList != null;

  static LocationListStruct fromMap(Map<String, dynamic> data) =>
      LocationListStruct(
        countryList: getDataList(data['CountryList']),
        countryISOList: getDataList(data['CountryISOList']),
        stateList: getDataList(data['StateList']),
        stateISOList: getDataList(data['StateISOList']),
        cityList: getDataList(data['CityList']),
        cityISOList: getDataList(data['CityISOList']),
      );

  static LocationListStruct? maybeFromMap(dynamic data) => data is Map
      ? LocationListStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'CountryList': _countryList,
        'CountryISOList': _countryISOList,
        'StateList': _stateList,
        'StateISOList': _stateISOList,
        'CityList': _cityList,
        'CityISOList': _cityISOList,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'CountryList': serializeParam(
          _countryList,
          ParamType.String,
          isList: true,
        ),
        'CountryISOList': serializeParam(
          _countryISOList,
          ParamType.String,
          isList: true,
        ),
        'StateList': serializeParam(
          _stateList,
          ParamType.String,
          isList: true,
        ),
        'StateISOList': serializeParam(
          _stateISOList,
          ParamType.String,
          isList: true,
        ),
        'CityList': serializeParam(
          _cityList,
          ParamType.String,
          isList: true,
        ),
        'CityISOList': serializeParam(
          _cityISOList,
          ParamType.String,
          isList: true,
        ),
      }.withoutNulls;

  static LocationListStruct fromSerializableMap(Map<String, dynamic> data) =>
      LocationListStruct(
        countryList: deserializeParam<String>(
          data['CountryList'],
          ParamType.String,
          true,
        ),
        countryISOList: deserializeParam<String>(
          data['CountryISOList'],
          ParamType.String,
          true,
        ),
        stateList: deserializeParam<String>(
          data['StateList'],
          ParamType.String,
          true,
        ),
        stateISOList: deserializeParam<String>(
          data['StateISOList'],
          ParamType.String,
          true,
        ),
        cityList: deserializeParam<String>(
          data['CityList'],
          ParamType.String,
          true,
        ),
        cityISOList: deserializeParam<String>(
          data['CityISOList'],
          ParamType.String,
          true,
        ),
      );

  @override
  String toString() => 'LocationListStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is LocationListStruct &&
        listEquality.equals(countryList, other.countryList) &&
        listEquality.equals(countryISOList, other.countryISOList) &&
        listEquality.equals(stateList, other.stateList) &&
        listEquality.equals(stateISOList, other.stateISOList) &&
        listEquality.equals(cityList, other.cityList) &&
        listEquality.equals(cityISOList, other.cityISOList);
  }

  @override
  int get hashCode => const ListEquality().hash([
        const ListEquality().hash(countryList),
        const ListEquality().hash(countryISOList),
        const ListEquality().hash(stateList),
        const ListEquality().hash(stateISOList),
        const ListEquality().hash(cityList),
        const ListEquality().hash(cityISOList)
      ]);
}

LocationListStruct createLocationListStruct({
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    LocationListStruct(
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

LocationListStruct? updateLocationListStruct(
  LocationListStruct? locationList, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    locationList
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addLocationListStructData(
  Map<String, dynamic> firestoreData,
  LocationListStruct? locationList,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (locationList == null) {
    return;
  }
  if (locationList.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && locationList.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final locationListData =
      getLocationListFirestoreData(locationList, forFieldValue);
  final nestedData =
      locationListData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = locationList.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getLocationListFirestoreData(
  LocationListStruct? locationList, [
  bool forFieldValue = false,
]) {
  if (locationList == null) {
    return {};
  }
  final firestoreData = mapToFirestore(locationList.toMap());

  // Add any Firestore field values
  mapToFirestore(locationList.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getLocationListListFirestoreData(
  List<LocationListStruct>? locationLists,
) =>
    locationLists?.map((e) => getLocationListFirestoreData(e, true)).toList() ??
    [];
