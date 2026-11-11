// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserFlowStruct extends FFFirebaseStruct {
  UserFlowStruct({
    int? refresh,
    int? count,
    bool? userWaiterStatus,
    List<UserPreferencesCategoriesStruct>? userCategoryPreferenceList,
    String? userCategoryPreferenceFindStatus,
    List<UserRecentViewListStruct>? userRecentView,
    DocumentReference? userRef,
    String? userEmail,
    int? userEmailOtp,
    int? userEmailOtpAttempt,
    String? phoneNumberCountry,
    String? userPhoneNumber,
    String? phoneNumberWithoutDailcode,
    String? userPhoneOtpOrderId,
    int? userPhoneOtpAttempt,
    String? phoneNumberDailcode,
    String? phoneNumberDailcodeWithPlus,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _refresh = refresh,
        _count = count,
        _userWaiterStatus = userWaiterStatus,
        _userCategoryPreferenceList = userCategoryPreferenceList,
        _userCategoryPreferenceFindStatus = userCategoryPreferenceFindStatus,
        _userRecentView = userRecentView,
        _userRef = userRef,
        _userEmail = userEmail,
        _userEmailOtp = userEmailOtp,
        _userEmailOtpAttempt = userEmailOtpAttempt,
        _phoneNumberCountry = phoneNumberCountry,
        _userPhoneNumber = userPhoneNumber,
        _phoneNumberWithoutDailcode = phoneNumberWithoutDailcode,
        _userPhoneOtpOrderId = userPhoneOtpOrderId,
        _userPhoneOtpAttempt = userPhoneOtpAttempt,
        _phoneNumberDailcode = phoneNumberDailcode,
        _phoneNumberDailcodeWithPlus = phoneNumberDailcodeWithPlus,
        super(firestoreUtilData);

  // "refresh" field.
  int? _refresh;
  int get refresh => _refresh ?? 0;
  set refresh(int? val) => _refresh = val;

  void incrementRefresh(int amount) => refresh = refresh + amount;

  bool hasRefresh() => _refresh != null;

  // "count" field.
  int? _count;
  int get count => _count ?? 0;
  set count(int? val) => _count = val;

  void incrementCount(int amount) => count = count + amount;

  bool hasCount() => _count != null;

  // "user_waiter_status" field.
  bool? _userWaiterStatus;
  bool get userWaiterStatus => _userWaiterStatus ?? false;
  set userWaiterStatus(bool? val) => _userWaiterStatus = val;

  bool hasUserWaiterStatus() => _userWaiterStatus != null;

  // "user_category_preference_list" field.
  List<UserPreferencesCategoriesStruct>? _userCategoryPreferenceList;
  List<UserPreferencesCategoriesStruct> get userCategoryPreferenceList =>
      _userCategoryPreferenceList ?? const [];
  set userCategoryPreferenceList(List<UserPreferencesCategoriesStruct>? val) =>
      _userCategoryPreferenceList = val;

  void updateUserCategoryPreferenceList(
      Function(List<UserPreferencesCategoriesStruct>) updateFn) {
    updateFn(_userCategoryPreferenceList ??= []);
  }

  bool hasUserCategoryPreferenceList() => _userCategoryPreferenceList != null;

  // "user_category_preference_find_status" field.
  String? _userCategoryPreferenceFindStatus;
  String get userCategoryPreferenceFindStatus =>
      _userCategoryPreferenceFindStatus ?? '';
  set userCategoryPreferenceFindStatus(String? val) =>
      _userCategoryPreferenceFindStatus = val;

  bool hasUserCategoryPreferenceFindStatus() =>
      _userCategoryPreferenceFindStatus != null;

  // "user_recent_view" field.
  List<UserRecentViewListStruct>? _userRecentView;
  List<UserRecentViewListStruct> get userRecentView =>
      _userRecentView ?? const [];
  set userRecentView(List<UserRecentViewListStruct>? val) =>
      _userRecentView = val;

  void updateUserRecentView(Function(List<UserRecentViewListStruct>) updateFn) {
    updateFn(_userRecentView ??= []);
  }

  bool hasUserRecentView() => _userRecentView != null;

  // "user_ref" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  set userRef(DocumentReference? val) => _userRef = val;

  bool hasUserRef() => _userRef != null;

  // "user_email" field.
  String? _userEmail;
  String get userEmail => _userEmail ?? '';
  set userEmail(String? val) => _userEmail = val;

  bool hasUserEmail() => _userEmail != null;

  // "user_email_otp" field.
  int? _userEmailOtp;
  int get userEmailOtp => _userEmailOtp ?? 0;
  set userEmailOtp(int? val) => _userEmailOtp = val;

  void incrementUserEmailOtp(int amount) =>
      userEmailOtp = userEmailOtp + amount;

  bool hasUserEmailOtp() => _userEmailOtp != null;

  // "user_email_otp_attempt" field.
  int? _userEmailOtpAttempt;
  int get userEmailOtpAttempt => _userEmailOtpAttempt ?? 0;
  set userEmailOtpAttempt(int? val) => _userEmailOtpAttempt = val;

  void incrementUserEmailOtpAttempt(int amount) =>
      userEmailOtpAttempt = userEmailOtpAttempt + amount;

  bool hasUserEmailOtpAttempt() => _userEmailOtpAttempt != null;

  // "phone_number_country" field.
  String? _phoneNumberCountry;
  String get phoneNumberCountry => _phoneNumberCountry ?? '';
  set phoneNumberCountry(String? val) => _phoneNumberCountry = val;

  bool hasPhoneNumberCountry() => _phoneNumberCountry != null;

  // "user_phone_number" field.
  String? _userPhoneNumber;
  String get userPhoneNumber => _userPhoneNumber ?? '';
  set userPhoneNumber(String? val) => _userPhoneNumber = val;

  bool hasUserPhoneNumber() => _userPhoneNumber != null;

  // "phone_number_without_dailcode" field.
  String? _phoneNumberWithoutDailcode;
  String get phoneNumberWithoutDailcode => _phoneNumberWithoutDailcode ?? '';
  set phoneNumberWithoutDailcode(String? val) =>
      _phoneNumberWithoutDailcode = val;

  bool hasPhoneNumberWithoutDailcode() => _phoneNumberWithoutDailcode != null;

  // "user_phone_otp_order_id" field.
  String? _userPhoneOtpOrderId;
  String get userPhoneOtpOrderId => _userPhoneOtpOrderId ?? '';
  set userPhoneOtpOrderId(String? val) => _userPhoneOtpOrderId = val;

  bool hasUserPhoneOtpOrderId() => _userPhoneOtpOrderId != null;

  // "user_phone_otp_attempt" field.
  int? _userPhoneOtpAttempt;
  int get userPhoneOtpAttempt => _userPhoneOtpAttempt ?? 0;
  set userPhoneOtpAttempt(int? val) => _userPhoneOtpAttempt = val;

  void incrementUserPhoneOtpAttempt(int amount) =>
      userPhoneOtpAttempt = userPhoneOtpAttempt + amount;

  bool hasUserPhoneOtpAttempt() => _userPhoneOtpAttempt != null;

  // "phone_number_dailcode" field.
  String? _phoneNumberDailcode;
  String get phoneNumberDailcode => _phoneNumberDailcode ?? '';
  set phoneNumberDailcode(String? val) => _phoneNumberDailcode = val;

  bool hasPhoneNumberDailcode() => _phoneNumberDailcode != null;

  // "phone_number_dailcode_with_plus" field.
  String? _phoneNumberDailcodeWithPlus;
  String get phoneNumberDailcodeWithPlus => _phoneNumberDailcodeWithPlus ?? '';
  set phoneNumberDailcodeWithPlus(String? val) =>
      _phoneNumberDailcodeWithPlus = val;

  bool hasPhoneNumberDailcodeWithPlus() => _phoneNumberDailcodeWithPlus != null;

  static UserFlowStruct fromMap(Map<String, dynamic> data) => UserFlowStruct(
        refresh: castToType<int>(data['refresh']),
        count: castToType<int>(data['count']),
        userWaiterStatus: data['user_waiter_status'] as bool?,
        userCategoryPreferenceList: getStructList(
          data['user_category_preference_list'],
          UserPreferencesCategoriesStruct.fromMap,
        ),
        userCategoryPreferenceFindStatus:
            data['user_category_preference_find_status'] as String?,
        userRecentView: getStructList(
          data['user_recent_view'],
          UserRecentViewListStruct.fromMap,
        ),
        userRef: data['user_ref'] as DocumentReference?,
        userEmail: data['user_email'] as String?,
        userEmailOtp: castToType<int>(data['user_email_otp']),
        userEmailOtpAttempt: castToType<int>(data['user_email_otp_attempt']),
        phoneNumberCountry: data['phone_number_country'] as String?,
        userPhoneNumber: data['user_phone_number'] as String?,
        phoneNumberWithoutDailcode:
            data['phone_number_without_dailcode'] as String?,
        userPhoneOtpOrderId: data['user_phone_otp_order_id'] as String?,
        userPhoneOtpAttempt: castToType<int>(data['user_phone_otp_attempt']),
        phoneNumberDailcode: data['phone_number_dailcode'] as String?,
        phoneNumberDailcodeWithPlus:
            data['phone_number_dailcode_with_plus'] as String?,
      );

  static UserFlowStruct? maybeFromMap(dynamic data) =>
      data is Map ? UserFlowStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'refresh': _refresh,
        'count': _count,
        'user_waiter_status': _userWaiterStatus,
        'user_category_preference_list':
            _userCategoryPreferenceList?.map((e) => e.toMap()).toList(),
        'user_category_preference_find_status':
            _userCategoryPreferenceFindStatus,
        'user_recent_view': _userRecentView?.map((e) => e.toMap()).toList(),
        'user_ref': _userRef,
        'user_email': _userEmail,
        'user_email_otp': _userEmailOtp,
        'user_email_otp_attempt': _userEmailOtpAttempt,
        'phone_number_country': _phoneNumberCountry,
        'user_phone_number': _userPhoneNumber,
        'phone_number_without_dailcode': _phoneNumberWithoutDailcode,
        'user_phone_otp_order_id': _userPhoneOtpOrderId,
        'user_phone_otp_attempt': _userPhoneOtpAttempt,
        'phone_number_dailcode': _phoneNumberDailcode,
        'phone_number_dailcode_with_plus': _phoneNumberDailcodeWithPlus,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'refresh': serializeParam(
          _refresh,
          ParamType.int,
        ),
        'count': serializeParam(
          _count,
          ParamType.int,
        ),
        'user_waiter_status': serializeParam(
          _userWaiterStatus,
          ParamType.bool,
        ),
        'user_category_preference_list': serializeParam(
          _userCategoryPreferenceList,
          ParamType.DataStruct,
          isList: true,
        ),
        'user_category_preference_find_status': serializeParam(
          _userCategoryPreferenceFindStatus,
          ParamType.String,
        ),
        'user_recent_view': serializeParam(
          _userRecentView,
          ParamType.DataStruct,
          isList: true,
        ),
        'user_ref': serializeParam(
          _userRef,
          ParamType.DocumentReference,
        ),
        'user_email': serializeParam(
          _userEmail,
          ParamType.String,
        ),
        'user_email_otp': serializeParam(
          _userEmailOtp,
          ParamType.int,
        ),
        'user_email_otp_attempt': serializeParam(
          _userEmailOtpAttempt,
          ParamType.int,
        ),
        'phone_number_country': serializeParam(
          _phoneNumberCountry,
          ParamType.String,
        ),
        'user_phone_number': serializeParam(
          _userPhoneNumber,
          ParamType.String,
        ),
        'phone_number_without_dailcode': serializeParam(
          _phoneNumberWithoutDailcode,
          ParamType.String,
        ),
        'user_phone_otp_order_id': serializeParam(
          _userPhoneOtpOrderId,
          ParamType.String,
        ),
        'user_phone_otp_attempt': serializeParam(
          _userPhoneOtpAttempt,
          ParamType.int,
        ),
        'phone_number_dailcode': serializeParam(
          _phoneNumberDailcode,
          ParamType.String,
        ),
        'phone_number_dailcode_with_plus': serializeParam(
          _phoneNumberDailcodeWithPlus,
          ParamType.String,
        ),
      }.withoutNulls;

  static UserFlowStruct fromSerializableMap(Map<String, dynamic> data) =>
      UserFlowStruct(
        refresh: deserializeParam(
          data['refresh'],
          ParamType.int,
          false,
        ),
        count: deserializeParam(
          data['count'],
          ParamType.int,
          false,
        ),
        userWaiterStatus: deserializeParam(
          data['user_waiter_status'],
          ParamType.bool,
          false,
        ),
        userCategoryPreferenceList:
            deserializeStructParam<UserPreferencesCategoriesStruct>(
          data['user_category_preference_list'],
          ParamType.DataStruct,
          true,
          structBuilder: UserPreferencesCategoriesStruct.fromSerializableMap,
        ),
        userCategoryPreferenceFindStatus: deserializeParam(
          data['user_category_preference_find_status'],
          ParamType.String,
          false,
        ),
        userRecentView: deserializeStructParam<UserRecentViewListStruct>(
          data['user_recent_view'],
          ParamType.DataStruct,
          true,
          structBuilder: UserRecentViewListStruct.fromSerializableMap,
        ),
        userRef: deserializeParam(
          data['user_ref'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['users'],
        ),
        userEmail: deserializeParam(
          data['user_email'],
          ParamType.String,
          false,
        ),
        userEmailOtp: deserializeParam(
          data['user_email_otp'],
          ParamType.int,
          false,
        ),
        userEmailOtpAttempt: deserializeParam(
          data['user_email_otp_attempt'],
          ParamType.int,
          false,
        ),
        phoneNumberCountry: deserializeParam(
          data['phone_number_country'],
          ParamType.String,
          false,
        ),
        userPhoneNumber: deserializeParam(
          data['user_phone_number'],
          ParamType.String,
          false,
        ),
        phoneNumberWithoutDailcode: deserializeParam(
          data['phone_number_without_dailcode'],
          ParamType.String,
          false,
        ),
        userPhoneOtpOrderId: deserializeParam(
          data['user_phone_otp_order_id'],
          ParamType.String,
          false,
        ),
        userPhoneOtpAttempt: deserializeParam(
          data['user_phone_otp_attempt'],
          ParamType.int,
          false,
        ),
        phoneNumberDailcode: deserializeParam(
          data['phone_number_dailcode'],
          ParamType.String,
          false,
        ),
        phoneNumberDailcodeWithPlus: deserializeParam(
          data['phone_number_dailcode_with_plus'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'UserFlowStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is UserFlowStruct &&
        refresh == other.refresh &&
        count == other.count &&
        userWaiterStatus == other.userWaiterStatus &&
        listEquality.equals(
            userCategoryPreferenceList, other.userCategoryPreferenceList) &&
        userCategoryPreferenceFindStatus ==
            other.userCategoryPreferenceFindStatus &&
        listEquality.equals(userRecentView, other.userRecentView) &&
        userRef == other.userRef &&
        userEmail == other.userEmail &&
        userEmailOtp == other.userEmailOtp &&
        userEmailOtpAttempt == other.userEmailOtpAttempt &&
        phoneNumberCountry == other.phoneNumberCountry &&
        userPhoneNumber == other.userPhoneNumber &&
        phoneNumberWithoutDailcode == other.phoneNumberWithoutDailcode &&
        userPhoneOtpOrderId == other.userPhoneOtpOrderId &&
        userPhoneOtpAttempt == other.userPhoneOtpAttempt &&
        phoneNumberDailcode == other.phoneNumberDailcode &&
        phoneNumberDailcodeWithPlus == other.phoneNumberDailcodeWithPlus;
  }

  @override
  int get hashCode => const ListEquality().hash([
        refresh,
        count,
        userWaiterStatus,
        const ListEquality().hash(userCategoryPreferenceList),
        userCategoryPreferenceFindStatus,
        const ListEquality().hash(userRecentView),
        userRef,
        userEmail,
        userEmailOtp,
        userEmailOtpAttempt,
        phoneNumberCountry,
        userPhoneNumber,
        phoneNumberWithoutDailcode,
        userPhoneOtpOrderId,
        userPhoneOtpAttempt,
        phoneNumberDailcode,
        phoneNumberDailcodeWithPlus
      ]);
}

UserFlowStruct createUserFlowStruct({
  int? refresh,
  int? count,
  bool? userWaiterStatus,
  String? userCategoryPreferenceFindStatus,
  DocumentReference? userRef,
  String? userEmail,
  int? userEmailOtp,
  int? userEmailOtpAttempt,
  String? phoneNumberCountry,
  String? userPhoneNumber,
  String? phoneNumberWithoutDailcode,
  String? userPhoneOtpOrderId,
  int? userPhoneOtpAttempt,
  String? phoneNumberDailcode,
  String? phoneNumberDailcodeWithPlus,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    UserFlowStruct(
      refresh: refresh,
      count: count,
      userWaiterStatus: userWaiterStatus,
      userCategoryPreferenceFindStatus: userCategoryPreferenceFindStatus,
      userRef: userRef,
      userEmail: userEmail,
      userEmailOtp: userEmailOtp,
      userEmailOtpAttempt: userEmailOtpAttempt,
      phoneNumberCountry: phoneNumberCountry,
      userPhoneNumber: userPhoneNumber,
      phoneNumberWithoutDailcode: phoneNumberWithoutDailcode,
      userPhoneOtpOrderId: userPhoneOtpOrderId,
      userPhoneOtpAttempt: userPhoneOtpAttempt,
      phoneNumberDailcode: phoneNumberDailcode,
      phoneNumberDailcodeWithPlus: phoneNumberDailcodeWithPlus,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

UserFlowStruct? updateUserFlowStruct(
  UserFlowStruct? userFlow, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    userFlow
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addUserFlowStructData(
  Map<String, dynamic> firestoreData,
  UserFlowStruct? userFlow,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (userFlow == null) {
    return;
  }
  if (userFlow.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && userFlow.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final userFlowData = getUserFlowFirestoreData(userFlow, forFieldValue);
  final nestedData = userFlowData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = userFlow.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getUserFlowFirestoreData(
  UserFlowStruct? userFlow, [
  bool forFieldValue = false,
]) {
  if (userFlow == null) {
    return {};
  }
  final firestoreData = mapToFirestore(userFlow.toMap());

  // Add any Firestore field values
  mapToFirestore(userFlow.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getUserFlowListFirestoreData(
  List<UserFlowStruct>? userFlows,
) =>
    userFlows?.map((e) => getUserFlowFirestoreData(e, true)).toList() ?? [];
