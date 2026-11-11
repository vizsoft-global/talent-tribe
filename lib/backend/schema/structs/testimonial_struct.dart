// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class TestimonialStruct extends FFFirebaseStruct {
  TestimonialStruct({
    String? status,
    DateTime? createdAt,
    int? priority,
    String? testimoniaMessage,
    String? testimoniaName,
    String? testimoniaDesignation,
    String? testimoniaImage,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _status = status,
        _createdAt = createdAt,
        _priority = priority,
        _testimoniaMessage = testimoniaMessage,
        _testimoniaName = testimoniaName,
        _testimoniaDesignation = testimoniaDesignation,
        _testimoniaImage = testimoniaImage,
        super(firestoreUtilData);

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  set status(String? val) => _status = val;

  bool hasStatus() => _status != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  set createdAt(DateTime? val) => _createdAt = val;

  bool hasCreatedAt() => _createdAt != null;

  // "priority" field.
  int? _priority;
  int get priority => _priority ?? 0;
  set priority(int? val) => _priority = val;

  void incrementPriority(int amount) => priority = priority + amount;

  bool hasPriority() => _priority != null;

  // "testimonia_message" field.
  String? _testimoniaMessage;
  String get testimoniaMessage => _testimoniaMessage ?? '';
  set testimoniaMessage(String? val) => _testimoniaMessage = val;

  bool hasTestimoniaMessage() => _testimoniaMessage != null;

  // "testimonia_name" field.
  String? _testimoniaName;
  String get testimoniaName => _testimoniaName ?? '';
  set testimoniaName(String? val) => _testimoniaName = val;

  bool hasTestimoniaName() => _testimoniaName != null;

  // "testimonia_designation" field.
  String? _testimoniaDesignation;
  String get testimoniaDesignation => _testimoniaDesignation ?? '';
  set testimoniaDesignation(String? val) => _testimoniaDesignation = val;

  bool hasTestimoniaDesignation() => _testimoniaDesignation != null;

  // "testimonia_image" field.
  String? _testimoniaImage;
  String get testimoniaImage => _testimoniaImage ?? '';
  set testimoniaImage(String? val) => _testimoniaImage = val;

  bool hasTestimoniaImage() => _testimoniaImage != null;

  static TestimonialStruct fromMap(Map<String, dynamic> data) =>
      TestimonialStruct(
        status: data['status'] as String?,
        createdAt: data['created_at'] as DateTime?,
        priority: castToType<int>(data['priority']),
        testimoniaMessage: data['testimonia_message'] as String?,
        testimoniaName: data['testimonia_name'] as String?,
        testimoniaDesignation: data['testimonia_designation'] as String?,
        testimoniaImage: data['testimonia_image'] as String?,
      );

  static TestimonialStruct? maybeFromMap(dynamic data) => data is Map
      ? TestimonialStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'status': _status,
        'created_at': _createdAt,
        'priority': _priority,
        'testimonia_message': _testimoniaMessage,
        'testimonia_name': _testimoniaName,
        'testimonia_designation': _testimoniaDesignation,
        'testimonia_image': _testimoniaImage,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'status': serializeParam(
          _status,
          ParamType.String,
        ),
        'created_at': serializeParam(
          _createdAt,
          ParamType.DateTime,
        ),
        'priority': serializeParam(
          _priority,
          ParamType.int,
        ),
        'testimonia_message': serializeParam(
          _testimoniaMessage,
          ParamType.String,
        ),
        'testimonia_name': serializeParam(
          _testimoniaName,
          ParamType.String,
        ),
        'testimonia_designation': serializeParam(
          _testimoniaDesignation,
          ParamType.String,
        ),
        'testimonia_image': serializeParam(
          _testimoniaImage,
          ParamType.String,
        ),
      }.withoutNulls;

  static TestimonialStruct fromSerializableMap(Map<String, dynamic> data) =>
      TestimonialStruct(
        status: deserializeParam(
          data['status'],
          ParamType.String,
          false,
        ),
        createdAt: deserializeParam(
          data['created_at'],
          ParamType.DateTime,
          false,
        ),
        priority: deserializeParam(
          data['priority'],
          ParamType.int,
          false,
        ),
        testimoniaMessage: deserializeParam(
          data['testimonia_message'],
          ParamType.String,
          false,
        ),
        testimoniaName: deserializeParam(
          data['testimonia_name'],
          ParamType.String,
          false,
        ),
        testimoniaDesignation: deserializeParam(
          data['testimonia_designation'],
          ParamType.String,
          false,
        ),
        testimoniaImage: deserializeParam(
          data['testimonia_image'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'TestimonialStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TestimonialStruct &&
        status == other.status &&
        createdAt == other.createdAt &&
        priority == other.priority &&
        testimoniaMessage == other.testimoniaMessage &&
        testimoniaName == other.testimoniaName &&
        testimoniaDesignation == other.testimoniaDesignation &&
        testimoniaImage == other.testimoniaImage;
  }

  @override
  int get hashCode => const ListEquality().hash([
        status,
        createdAt,
        priority,
        testimoniaMessage,
        testimoniaName,
        testimoniaDesignation,
        testimoniaImage
      ]);
}

TestimonialStruct createTestimonialStruct({
  String? status,
  DateTime? createdAt,
  int? priority,
  String? testimoniaMessage,
  String? testimoniaName,
  String? testimoniaDesignation,
  String? testimoniaImage,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    TestimonialStruct(
      status: status,
      createdAt: createdAt,
      priority: priority,
      testimoniaMessage: testimoniaMessage,
      testimoniaName: testimoniaName,
      testimoniaDesignation: testimoniaDesignation,
      testimoniaImage: testimoniaImage,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

TestimonialStruct? updateTestimonialStruct(
  TestimonialStruct? testimonial, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    testimonial
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addTestimonialStructData(
  Map<String, dynamic> firestoreData,
  TestimonialStruct? testimonial,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (testimonial == null) {
    return;
  }
  if (testimonial.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && testimonial.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final testimonialData =
      getTestimonialFirestoreData(testimonial, forFieldValue);
  final nestedData =
      testimonialData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = testimonial.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getTestimonialFirestoreData(
  TestimonialStruct? testimonial, [
  bool forFieldValue = false,
]) {
  if (testimonial == null) {
    return {};
  }
  final firestoreData = mapToFirestore(testimonial.toMap());

  // Add any Firestore field values
  mapToFirestore(testimonial.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getTestimonialListFirestoreData(
  List<TestimonialStruct>? testimonials,
) =>
    testimonials?.map((e) => getTestimonialFirestoreData(e, true)).toList() ??
    [];
