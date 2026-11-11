// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class HomePageDataStruct extends FFFirebaseStruct {
  HomePageDataStruct({
    bool? isFwSharedStatus,
    int? featureWidgetShared,
    bool? isFwCompaniesStatus,
    int? featureWidgetCompanies,
    bool? isFwJobStatus,
    int? featureWidgetJobs,
    bool? isTestimonialStatus,
    List<TestimonialStruct>? testimonials,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _isFwSharedStatus = isFwSharedStatus,
        _featureWidgetShared = featureWidgetShared,
        _isFwCompaniesStatus = isFwCompaniesStatus,
        _featureWidgetCompanies = featureWidgetCompanies,
        _isFwJobStatus = isFwJobStatus,
        _featureWidgetJobs = featureWidgetJobs,
        _isTestimonialStatus = isTestimonialStatus,
        _testimonials = testimonials,
        super(firestoreUtilData);

  // "is_fw_shared_status" field.
  bool? _isFwSharedStatus;
  bool get isFwSharedStatus => _isFwSharedStatus ?? false;
  set isFwSharedStatus(bool? val) => _isFwSharedStatus = val;

  bool hasIsFwSharedStatus() => _isFwSharedStatus != null;

  // "feature_widget_shared" field.
  int? _featureWidgetShared;
  int get featureWidgetShared => _featureWidgetShared ?? 0;
  set featureWidgetShared(int? val) => _featureWidgetShared = val;

  void incrementFeatureWidgetShared(int amount) =>
      featureWidgetShared = featureWidgetShared + amount;

  bool hasFeatureWidgetShared() => _featureWidgetShared != null;

  // "is_fw_companies_status" field.
  bool? _isFwCompaniesStatus;
  bool get isFwCompaniesStatus => _isFwCompaniesStatus ?? false;
  set isFwCompaniesStatus(bool? val) => _isFwCompaniesStatus = val;

  bool hasIsFwCompaniesStatus() => _isFwCompaniesStatus != null;

  // "feature_widget_companies" field.
  int? _featureWidgetCompanies;
  int get featureWidgetCompanies => _featureWidgetCompanies ?? 0;
  set featureWidgetCompanies(int? val) => _featureWidgetCompanies = val;

  void incrementFeatureWidgetCompanies(int amount) =>
      featureWidgetCompanies = featureWidgetCompanies + amount;

  bool hasFeatureWidgetCompanies() => _featureWidgetCompanies != null;

  // "is_fw_job_status" field.
  bool? _isFwJobStatus;
  bool get isFwJobStatus => _isFwJobStatus ?? false;
  set isFwJobStatus(bool? val) => _isFwJobStatus = val;

  bool hasIsFwJobStatus() => _isFwJobStatus != null;

  // "feature_widget_jobs" field.
  int? _featureWidgetJobs;
  int get featureWidgetJobs => _featureWidgetJobs ?? 0;
  set featureWidgetJobs(int? val) => _featureWidgetJobs = val;

  void incrementFeatureWidgetJobs(int amount) =>
      featureWidgetJobs = featureWidgetJobs + amount;

  bool hasFeatureWidgetJobs() => _featureWidgetJobs != null;

  // "is_testimonial_status" field.
  bool? _isTestimonialStatus;
  bool get isTestimonialStatus => _isTestimonialStatus ?? false;
  set isTestimonialStatus(bool? val) => _isTestimonialStatus = val;

  bool hasIsTestimonialStatus() => _isTestimonialStatus != null;

  // "testimonials" field.
  List<TestimonialStruct>? _testimonials;
  List<TestimonialStruct> get testimonials => _testimonials ?? const [];
  set testimonials(List<TestimonialStruct>? val) => _testimonials = val;

  void updateTestimonials(Function(List<TestimonialStruct>) updateFn) {
    updateFn(_testimonials ??= []);
  }

  bool hasTestimonials() => _testimonials != null;

  static HomePageDataStruct fromMap(Map<String, dynamic> data) =>
      HomePageDataStruct(
        isFwSharedStatus: data['is_fw_shared_status'] as bool?,
        featureWidgetShared: castToType<int>(data['feature_widget_shared']),
        isFwCompaniesStatus: data['is_fw_companies_status'] as bool?,
        featureWidgetCompanies:
            castToType<int>(data['feature_widget_companies']),
        isFwJobStatus: data['is_fw_job_status'] as bool?,
        featureWidgetJobs: castToType<int>(data['feature_widget_jobs']),
        isTestimonialStatus: data['is_testimonial_status'] as bool?,
        testimonials: getStructList(
          data['testimonials'],
          TestimonialStruct.fromMap,
        ),
      );

  static HomePageDataStruct? maybeFromMap(dynamic data) => data is Map
      ? HomePageDataStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'is_fw_shared_status': _isFwSharedStatus,
        'feature_widget_shared': _featureWidgetShared,
        'is_fw_companies_status': _isFwCompaniesStatus,
        'feature_widget_companies': _featureWidgetCompanies,
        'is_fw_job_status': _isFwJobStatus,
        'feature_widget_jobs': _featureWidgetJobs,
        'is_testimonial_status': _isTestimonialStatus,
        'testimonials': _testimonials?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'is_fw_shared_status': serializeParam(
          _isFwSharedStatus,
          ParamType.bool,
        ),
        'feature_widget_shared': serializeParam(
          _featureWidgetShared,
          ParamType.int,
        ),
        'is_fw_companies_status': serializeParam(
          _isFwCompaniesStatus,
          ParamType.bool,
        ),
        'feature_widget_companies': serializeParam(
          _featureWidgetCompanies,
          ParamType.int,
        ),
        'is_fw_job_status': serializeParam(
          _isFwJobStatus,
          ParamType.bool,
        ),
        'feature_widget_jobs': serializeParam(
          _featureWidgetJobs,
          ParamType.int,
        ),
        'is_testimonial_status': serializeParam(
          _isTestimonialStatus,
          ParamType.bool,
        ),
        'testimonials': serializeParam(
          _testimonials,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static HomePageDataStruct fromSerializableMap(Map<String, dynamic> data) =>
      HomePageDataStruct(
        isFwSharedStatus: deserializeParam(
          data['is_fw_shared_status'],
          ParamType.bool,
          false,
        ),
        featureWidgetShared: deserializeParam(
          data['feature_widget_shared'],
          ParamType.int,
          false,
        ),
        isFwCompaniesStatus: deserializeParam(
          data['is_fw_companies_status'],
          ParamType.bool,
          false,
        ),
        featureWidgetCompanies: deserializeParam(
          data['feature_widget_companies'],
          ParamType.int,
          false,
        ),
        isFwJobStatus: deserializeParam(
          data['is_fw_job_status'],
          ParamType.bool,
          false,
        ),
        featureWidgetJobs: deserializeParam(
          data['feature_widget_jobs'],
          ParamType.int,
          false,
        ),
        isTestimonialStatus: deserializeParam(
          data['is_testimonial_status'],
          ParamType.bool,
          false,
        ),
        testimonials: deserializeStructParam<TestimonialStruct>(
          data['testimonials'],
          ParamType.DataStruct,
          true,
          structBuilder: TestimonialStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'HomePageDataStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is HomePageDataStruct &&
        isFwSharedStatus == other.isFwSharedStatus &&
        featureWidgetShared == other.featureWidgetShared &&
        isFwCompaniesStatus == other.isFwCompaniesStatus &&
        featureWidgetCompanies == other.featureWidgetCompanies &&
        isFwJobStatus == other.isFwJobStatus &&
        featureWidgetJobs == other.featureWidgetJobs &&
        isTestimonialStatus == other.isTestimonialStatus &&
        listEquality.equals(testimonials, other.testimonials);
  }

  @override
  int get hashCode => const ListEquality().hash([
        isFwSharedStatus,
        featureWidgetShared,
        isFwCompaniesStatus,
        featureWidgetCompanies,
        isFwJobStatus,
        featureWidgetJobs,
        isTestimonialStatus,
        const ListEquality().hash(testimonials)
      ]);
}

HomePageDataStruct createHomePageDataStruct({
  bool? isFwSharedStatus,
  int? featureWidgetShared,
  bool? isFwCompaniesStatus,
  int? featureWidgetCompanies,
  bool? isFwJobStatus,
  int? featureWidgetJobs,
  bool? isTestimonialStatus,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    HomePageDataStruct(
      isFwSharedStatus: isFwSharedStatus,
      featureWidgetShared: featureWidgetShared,
      isFwCompaniesStatus: isFwCompaniesStatus,
      featureWidgetCompanies: featureWidgetCompanies,
      isFwJobStatus: isFwJobStatus,
      featureWidgetJobs: featureWidgetJobs,
      isTestimonialStatus: isTestimonialStatus,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

HomePageDataStruct? updateHomePageDataStruct(
  HomePageDataStruct? homePageData, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    homePageData
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addHomePageDataStructData(
  Map<String, dynamic> firestoreData,
  HomePageDataStruct? homePageData,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (homePageData == null) {
    return;
  }
  if (homePageData.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && homePageData.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final homePageDataData =
      getHomePageDataFirestoreData(homePageData, forFieldValue);
  final nestedData =
      homePageDataData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = homePageData.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getHomePageDataFirestoreData(
  HomePageDataStruct? homePageData, [
  bool forFieldValue = false,
]) {
  if (homePageData == null) {
    return {};
  }
  final firestoreData = mapToFirestore(homePageData.toMap());

  // Add any Firestore field values
  mapToFirestore(homePageData.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getHomePageDataListFirestoreData(
  List<HomePageDataStruct>? homePageDatas,
) =>
    homePageDatas?.map((e) => getHomePageDataFirestoreData(e, true)).toList() ??
    [];
