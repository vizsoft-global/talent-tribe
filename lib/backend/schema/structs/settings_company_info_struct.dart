// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class SettingsCompanyInfoStruct extends FFFirebaseStruct {
  SettingsCompanyInfoStruct({
    String? phoneNumber,
    String? phoneOtpType,
    String? companyName,
    String? companyLogo,
    String? companyWebsite,
    String? address,
    String? contactEmail,
    String? whatsapp,
    String? contactFormUrl,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _phoneNumber = phoneNumber,
        _phoneOtpType = phoneOtpType,
        _companyName = companyName,
        _companyLogo = companyLogo,
        _companyWebsite = companyWebsite,
        _address = address,
        _contactEmail = contactEmail,
        _whatsapp = whatsapp,
        _contactFormUrl = contactFormUrl,
        super(firestoreUtilData);

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  set phoneNumber(String? val) => _phoneNumber = val;

  bool hasPhoneNumber() => _phoneNumber != null;

  // "phone_otp_type" field.
  String? _phoneOtpType;
  String get phoneOtpType => _phoneOtpType ?? '';
  set phoneOtpType(String? val) => _phoneOtpType = val;

  bool hasPhoneOtpType() => _phoneOtpType != null;

  // "company_name" field.
  String? _companyName;
  String get companyName => _companyName ?? '';
  set companyName(String? val) => _companyName = val;

  bool hasCompanyName() => _companyName != null;

  // "company_logo" field.
  String? _companyLogo;
  String get companyLogo => _companyLogo ?? '';
  set companyLogo(String? val) => _companyLogo = val;

  bool hasCompanyLogo() => _companyLogo != null;

  // "company_website" field.
  String? _companyWebsite;
  String get companyWebsite => _companyWebsite ?? '';
  set companyWebsite(String? val) => _companyWebsite = val;

  bool hasCompanyWebsite() => _companyWebsite != null;

  // "address" field.
  String? _address;
  String get address => _address ?? '';
  set address(String? val) => _address = val;

  bool hasAddress() => _address != null;

  // "contact_email" field.
  String? _contactEmail;
  String get contactEmail => _contactEmail ?? '';
  set contactEmail(String? val) => _contactEmail = val;

  bool hasContactEmail() => _contactEmail != null;

  // "whatsapp" field.
  String? _whatsapp;
  String get whatsapp => _whatsapp ?? '';
  set whatsapp(String? val) => _whatsapp = val;

  bool hasWhatsapp() => _whatsapp != null;

  // "contact_form_url" field.
  String? _contactFormUrl;
  String get contactFormUrl => _contactFormUrl ?? '';
  set contactFormUrl(String? val) => _contactFormUrl = val;

  bool hasContactFormUrl() => _contactFormUrl != null;

  static SettingsCompanyInfoStruct fromMap(Map<String, dynamic> data) =>
      SettingsCompanyInfoStruct(
        phoneNumber: data['phone_number'] as String?,
        phoneOtpType: data['phone_otp_type'] as String?,
        companyName: data['company_name'] as String?,
        companyLogo: data['company_logo'] as String?,
        companyWebsite: data['company_website'] as String?,
        address: data['address'] as String?,
        contactEmail: data['contact_email'] as String?,
        whatsapp: data['whatsapp'] as String?,
        contactFormUrl: data['contact_form_url'] as String?,
      );

  static SettingsCompanyInfoStruct? maybeFromMap(dynamic data) => data is Map
      ? SettingsCompanyInfoStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'phone_number': _phoneNumber,
        'phone_otp_type': _phoneOtpType,
        'company_name': _companyName,
        'company_logo': _companyLogo,
        'company_website': _companyWebsite,
        'address': _address,
        'contact_email': _contactEmail,
        'whatsapp': _whatsapp,
        'contact_form_url': _contactFormUrl,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'phone_number': serializeParam(
          _phoneNumber,
          ParamType.String,
        ),
        'phone_otp_type': serializeParam(
          _phoneOtpType,
          ParamType.String,
        ),
        'company_name': serializeParam(
          _companyName,
          ParamType.String,
        ),
        'company_logo': serializeParam(
          _companyLogo,
          ParamType.String,
        ),
        'company_website': serializeParam(
          _companyWebsite,
          ParamType.String,
        ),
        'address': serializeParam(
          _address,
          ParamType.String,
        ),
        'contact_email': serializeParam(
          _contactEmail,
          ParamType.String,
        ),
        'whatsapp': serializeParam(
          _whatsapp,
          ParamType.String,
        ),
        'contact_form_url': serializeParam(
          _contactFormUrl,
          ParamType.String,
        ),
      }.withoutNulls;

  static SettingsCompanyInfoStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      SettingsCompanyInfoStruct(
        phoneNumber: deserializeParam(
          data['phone_number'],
          ParamType.String,
          false,
        ),
        phoneOtpType: deserializeParam(
          data['phone_otp_type'],
          ParamType.String,
          false,
        ),
        companyName: deserializeParam(
          data['company_name'],
          ParamType.String,
          false,
        ),
        companyLogo: deserializeParam(
          data['company_logo'],
          ParamType.String,
          false,
        ),
        companyWebsite: deserializeParam(
          data['company_website'],
          ParamType.String,
          false,
        ),
        address: deserializeParam(
          data['address'],
          ParamType.String,
          false,
        ),
        contactEmail: deserializeParam(
          data['contact_email'],
          ParamType.String,
          false,
        ),
        whatsapp: deserializeParam(
          data['whatsapp'],
          ParamType.String,
          false,
        ),
        contactFormUrl: deserializeParam(
          data['contact_form_url'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'SettingsCompanyInfoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SettingsCompanyInfoStruct &&
        phoneNumber == other.phoneNumber &&
        phoneOtpType == other.phoneOtpType &&
        companyName == other.companyName &&
        companyLogo == other.companyLogo &&
        companyWebsite == other.companyWebsite &&
        address == other.address &&
        contactEmail == other.contactEmail &&
        whatsapp == other.whatsapp &&
        contactFormUrl == other.contactFormUrl;
  }

  @override
  int get hashCode => const ListEquality().hash([
        phoneNumber,
        phoneOtpType,
        companyName,
        companyLogo,
        companyWebsite,
        address,
        contactEmail,
        whatsapp,
        contactFormUrl
      ]);
}

SettingsCompanyInfoStruct createSettingsCompanyInfoStruct({
  String? phoneNumber,
  String? phoneOtpType,
  String? companyName,
  String? companyLogo,
  String? companyWebsite,
  String? address,
  String? contactEmail,
  String? whatsapp,
  String? contactFormUrl,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    SettingsCompanyInfoStruct(
      phoneNumber: phoneNumber,
      phoneOtpType: phoneOtpType,
      companyName: companyName,
      companyLogo: companyLogo,
      companyWebsite: companyWebsite,
      address: address,
      contactEmail: contactEmail,
      whatsapp: whatsapp,
      contactFormUrl: contactFormUrl,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

SettingsCompanyInfoStruct? updateSettingsCompanyInfoStruct(
  SettingsCompanyInfoStruct? settingsCompanyInfo, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    settingsCompanyInfo
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addSettingsCompanyInfoStructData(
  Map<String, dynamic> firestoreData,
  SettingsCompanyInfoStruct? settingsCompanyInfo,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (settingsCompanyInfo == null) {
    return;
  }
  if (settingsCompanyInfo.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && settingsCompanyInfo.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final settingsCompanyInfoData =
      getSettingsCompanyInfoFirestoreData(settingsCompanyInfo, forFieldValue);
  final nestedData =
      settingsCompanyInfoData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      settingsCompanyInfo.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getSettingsCompanyInfoFirestoreData(
  SettingsCompanyInfoStruct? settingsCompanyInfo, [
  bool forFieldValue = false,
]) {
  if (settingsCompanyInfo == null) {
    return {};
  }
  final firestoreData = mapToFirestore(settingsCompanyInfo.toMap());

  // Add any Firestore field values
  mapToFirestore(settingsCompanyInfo.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getSettingsCompanyInfoListFirestoreData(
  List<SettingsCompanyInfoStruct>? settingsCompanyInfos,
) =>
    settingsCompanyInfos
        ?.map((e) => getSettingsCompanyInfoFirestoreData(e, true))
        .toList() ??
    [];
