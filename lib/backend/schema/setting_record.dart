import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SettingRecord extends FirestoreRecord {
  SettingRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "CreatedAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "Type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "Name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "PhoneNo1" field.
  String? _phoneNo1;
  String get phoneNo1 => _phoneNo1 ?? '';
  bool hasPhoneNo1() => _phoneNo1 != null;

  // "PhoneNo2" field.
  String? _phoneNo2;
  String get phoneNo2 => _phoneNo2 ?? '';
  bool hasPhoneNo2() => _phoneNo2 != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "WhatsApp" field.
  String? _whatsApp;
  String get whatsApp => _whatsApp ?? '';
  bool hasWhatsApp() => _whatsApp != null;

  // "Address1" field.
  String? _address1;
  String get address1 => _address1 ?? '';
  bool hasAddress1() => _address1 != null;

  // "Address2" field.
  String? _address2;
  String get address2 => _address2 ?? '';
  bool hasAddress2() => _address2 != null;

  // "Gmap" field.
  String? _gmap;
  String get gmap => _gmap ?? '';
  bool hasGmap() => _gmap != null;

  // "Terms" field.
  String? _terms;
  String get terms => _terms ?? '';
  bool hasTerms() => _terms != null;

  // "Conditions" field.
  String? _conditions;
  String get conditions => _conditions ?? '';
  bool hasConditions() => _conditions != null;

  // "inApp_purchase_status" field.
  bool? _inAppPurchaseStatus;
  bool get inAppPurchaseStatus => _inAppPurchaseStatus ?? false;
  bool hasInAppPurchaseStatus() => _inAppPurchaseStatus != null;

  // "payment_info" field.
  PaymentInfoStruct? _paymentInfo;
  PaymentInfoStruct get paymentInfo => _paymentInfo ?? PaymentInfoStruct();
  bool hasPaymentInfo() => _paymentInfo != null;

  // "social_apple" field.
  bool? _socialApple;
  bool get socialApple => _socialApple ?? false;
  bool hasSocialApple() => _socialApple != null;

  // "social_google" field.
  bool? _socialGoogle;
  bool get socialGoogle => _socialGoogle ?? false;
  bool hasSocialGoogle() => _socialGoogle != null;

  // "main_appDismissibleStatus" field.
  bool? _mainAppDismissibleStatus;
  bool get mainAppDismissibleStatus => _mainAppDismissibleStatus ?? false;
  bool hasMainAppDismissibleStatus() => _mainAppDismissibleStatus != null;

  // "main_appVersionIOS" field.
  int? _mainAppVersionIOS;
  int get mainAppVersionIOS => _mainAppVersionIOS ?? 0;
  bool hasMainAppVersionIOS() => _mainAppVersionIOS != null;

  // "main_appVersionAndroid" field.
  int? _mainAppVersionAndroid;
  int get mainAppVersionAndroid => _mainAppVersionAndroid ?? 0;
  bool hasMainAppVersionAndroid() => _mainAppVersionAndroid != null;

  // "aipromptMessage" field.
  String? _aipromptMessage;
  String get aipromptMessage => _aipromptMessage ?? '';
  bool hasAipromptMessage() => _aipromptMessage != null;

  // "promptOpenAImessage" field.
  String? _promptOpenAImessage;
  String get promptOpenAImessage => _promptOpenAImessage ?? '';
  bool hasPromptOpenAImessage() => _promptOpenAImessage != null;

  // "promptGeminimessage" field.
  String? _promptGeminimessage;
  String get promptGeminimessage => _promptGeminimessage ?? '';
  bool hasPromptGeminimessage() => _promptGeminimessage != null;

  // "promptType" field.
  String? _promptType;
  String get promptType => _promptType ?? '';
  bool hasPromptType() => _promptType != null;

  // "main_appUpdateInfo" field.
  String? _mainAppUpdateInfo;
  String get mainAppUpdateInfo => _mainAppUpdateInfo ?? '';
  bool hasMainAppUpdateInfo() => _mainAppUpdateInfo != null;

  // "home_page_data" field.
  HomePageDataStruct? _homePageData;
  HomePageDataStruct get homePageData => _homePageData ?? HomePageDataStruct();
  bool hasHomePageData() => _homePageData != null;

  // "site_data" field.
  SiteDataStruct? _siteData;
  SiteDataStruct get siteData => _siteData ?? SiteDataStruct();
  bool hasSiteData() => _siteData != null;

  // "membership_purchase_status" field.
  bool? _membershipPurchaseStatus;
  bool get membershipPurchaseStatus => _membershipPurchaseStatus ?? false;
  bool hasMembershipPurchaseStatus() => _membershipPurchaseStatus != null;

  // "setting_Company_Info" field.
  SettingsCompanyInfoStruct? _settingCompanyInfo;
  SettingsCompanyInfoStruct get settingCompanyInfo =>
      _settingCompanyInfo ?? SettingsCompanyInfoStruct();
  bool hasSettingCompanyInfo() => _settingCompanyInfo != null;

  void _initializeFields() {
    _status = snapshotData['Status'] as String?;
    _createdAt = snapshotData['CreatedAt'] as DateTime?;
    _type = snapshotData['Type'] as String?;
    _name = snapshotData['Name'] as String?;
    _phoneNo1 = snapshotData['PhoneNo1'] as String?;
    _phoneNo2 = snapshotData['PhoneNo2'] as String?;
    _email = snapshotData['email'] as String?;
    _whatsApp = snapshotData['WhatsApp'] as String?;
    _address1 = snapshotData['Address1'] as String?;
    _address2 = snapshotData['Address2'] as String?;
    _gmap = snapshotData['Gmap'] as String?;
    _terms = snapshotData['Terms'] as String?;
    _conditions = snapshotData['Conditions'] as String?;
    _inAppPurchaseStatus = snapshotData['inApp_purchase_status'] as bool?;
    _paymentInfo = snapshotData['payment_info'] is PaymentInfoStruct
        ? snapshotData['payment_info']
        : PaymentInfoStruct.maybeFromMap(snapshotData['payment_info']);
    _socialApple = snapshotData['social_apple'] as bool?;
    _socialGoogle = snapshotData['social_google'] as bool?;
    _mainAppDismissibleStatus =
        snapshotData['main_appDismissibleStatus'] as bool?;
    _mainAppVersionIOS = castToType<int>(snapshotData['main_appVersionIOS']);
    _mainAppVersionAndroid =
        castToType<int>(snapshotData['main_appVersionAndroid']);
    _aipromptMessage = snapshotData['aipromptMessage'] as String?;
    _promptOpenAImessage = snapshotData['promptOpenAImessage'] as String?;
    _promptGeminimessage = snapshotData['promptGeminimessage'] as String?;
    _promptType = snapshotData['promptType'] as String?;
    _mainAppUpdateInfo = snapshotData['main_appUpdateInfo'] as String?;
    _homePageData = snapshotData['home_page_data'] is HomePageDataStruct
        ? snapshotData['home_page_data']
        : HomePageDataStruct.maybeFromMap(snapshotData['home_page_data']);
    _siteData = snapshotData['site_data'] is SiteDataStruct
        ? snapshotData['site_data']
        : SiteDataStruct.maybeFromMap(snapshotData['site_data']);
    _membershipPurchaseStatus =
        snapshotData['membership_purchase_status'] as bool?;
    _settingCompanyInfo =
        snapshotData['setting_Company_Info'] is SettingsCompanyInfoStruct
            ? snapshotData['setting_Company_Info']
            : SettingsCompanyInfoStruct.maybeFromMap(
                snapshotData['setting_Company_Info']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Setting');

  static Stream<SettingRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SettingRecord.fromSnapshot(s));

  static Future<SettingRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SettingRecord.fromSnapshot(s));

  static SettingRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SettingRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SettingRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SettingRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SettingRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SettingRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createSettingRecordData({
  String? status,
  DateTime? createdAt,
  String? type,
  String? name,
  String? phoneNo1,
  String? phoneNo2,
  String? email,
  String? whatsApp,
  String? address1,
  String? address2,
  String? gmap,
  String? terms,
  String? conditions,
  bool? inAppPurchaseStatus,
  PaymentInfoStruct? paymentInfo,
  bool? socialApple,
  bool? socialGoogle,
  bool? mainAppDismissibleStatus,
  int? mainAppVersionIOS,
  int? mainAppVersionAndroid,
  String? aipromptMessage,
  String? promptOpenAImessage,
  String? promptGeminimessage,
  String? promptType,
  String? mainAppUpdateInfo,
  HomePageDataStruct? homePageData,
  SiteDataStruct? siteData,
  bool? membershipPurchaseStatus,
  SettingsCompanyInfoStruct? settingCompanyInfo,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Status': status,
      'CreatedAt': createdAt,
      'Type': type,
      'Name': name,
      'PhoneNo1': phoneNo1,
      'PhoneNo2': phoneNo2,
      'email': email,
      'WhatsApp': whatsApp,
      'Address1': address1,
      'Address2': address2,
      'Gmap': gmap,
      'Terms': terms,
      'Conditions': conditions,
      'inApp_purchase_status': inAppPurchaseStatus,
      'payment_info': PaymentInfoStruct().toMap(),
      'social_apple': socialApple,
      'social_google': socialGoogle,
      'main_appDismissibleStatus': mainAppDismissibleStatus,
      'main_appVersionIOS': mainAppVersionIOS,
      'main_appVersionAndroid': mainAppVersionAndroid,
      'aipromptMessage': aipromptMessage,
      'promptOpenAImessage': promptOpenAImessage,
      'promptGeminimessage': promptGeminimessage,
      'promptType': promptType,
      'main_appUpdateInfo': mainAppUpdateInfo,
      'home_page_data': HomePageDataStruct().toMap(),
      'site_data': SiteDataStruct().toMap(),
      'membership_purchase_status': membershipPurchaseStatus,
      'setting_Company_Info': SettingsCompanyInfoStruct().toMap(),
    }.withoutNulls,
  );

  // Handle nested data for "payment_info" field.
  addPaymentInfoStructData(firestoreData, paymentInfo, 'payment_info');

  // Handle nested data for "home_page_data" field.
  addHomePageDataStructData(firestoreData, homePageData, 'home_page_data');

  // Handle nested data for "site_data" field.
  addSiteDataStructData(firestoreData, siteData, 'site_data');

  // Handle nested data for "setting_Company_Info" field.
  addSettingsCompanyInfoStructData(
      firestoreData, settingCompanyInfo, 'setting_Company_Info');

  return firestoreData;
}

class SettingRecordDocumentEquality implements Equality<SettingRecord> {
  const SettingRecordDocumentEquality();

  @override
  bool equals(SettingRecord? e1, SettingRecord? e2) {
    return e1?.status == e2?.status &&
        e1?.createdAt == e2?.createdAt &&
        e1?.type == e2?.type &&
        e1?.name == e2?.name &&
        e1?.phoneNo1 == e2?.phoneNo1 &&
        e1?.phoneNo2 == e2?.phoneNo2 &&
        e1?.email == e2?.email &&
        e1?.whatsApp == e2?.whatsApp &&
        e1?.address1 == e2?.address1 &&
        e1?.address2 == e2?.address2 &&
        e1?.gmap == e2?.gmap &&
        e1?.terms == e2?.terms &&
        e1?.conditions == e2?.conditions &&
        e1?.inAppPurchaseStatus == e2?.inAppPurchaseStatus &&
        e1?.paymentInfo == e2?.paymentInfo &&
        e1?.socialApple == e2?.socialApple &&
        e1?.socialGoogle == e2?.socialGoogle &&
        e1?.mainAppDismissibleStatus == e2?.mainAppDismissibleStatus &&
        e1?.mainAppVersionIOS == e2?.mainAppVersionIOS &&
        e1?.mainAppVersionAndroid == e2?.mainAppVersionAndroid &&
        e1?.aipromptMessage == e2?.aipromptMessage &&
        e1?.promptOpenAImessage == e2?.promptOpenAImessage &&
        e1?.promptGeminimessage == e2?.promptGeminimessage &&
        e1?.promptType == e2?.promptType &&
        e1?.mainAppUpdateInfo == e2?.mainAppUpdateInfo &&
        e1?.homePageData == e2?.homePageData &&
        e1?.siteData == e2?.siteData &&
        e1?.membershipPurchaseStatus == e2?.membershipPurchaseStatus &&
        e1?.settingCompanyInfo == e2?.settingCompanyInfo;
  }

  @override
  int hash(SettingRecord? e) => const ListEquality().hash([
        e?.status,
        e?.createdAt,
        e?.type,
        e?.name,
        e?.phoneNo1,
        e?.phoneNo2,
        e?.email,
        e?.whatsApp,
        e?.address1,
        e?.address2,
        e?.gmap,
        e?.terms,
        e?.conditions,
        e?.inAppPurchaseStatus,
        e?.paymentInfo,
        e?.socialApple,
        e?.socialGoogle,
        e?.mainAppDismissibleStatus,
        e?.mainAppVersionIOS,
        e?.mainAppVersionAndroid,
        e?.aipromptMessage,
        e?.promptOpenAImessage,
        e?.promptGeminimessage,
        e?.promptType,
        e?.mainAppUpdateInfo,
        e?.homePageData,
        e?.siteData,
        e?.membershipPurchaseStatus,
        e?.settingCompanyInfo
      ]);

  @override
  bool isValidKey(Object? o) => o is SettingRecord;
}
