import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PlanRecord extends FirestoreRecord {
  PlanRecord._(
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

  // "Name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "Id" field.
  String? _id;
  String get id => _id ?? '';
  bool hasId() => _id != null;

  // "Price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  // "SalesPrice" field.
  double? _salesPrice;
  double get salesPrice => _salesPrice ?? 0.0;
  bool hasSalesPrice() => _salesPrice != null;

  // "SalesType" field.
  String? _salesType;
  String get salesType => _salesType ?? '';
  bool hasSalesType() => _salesType != null;

  // "Duration" field.
  int? _duration;
  int get duration => _duration ?? 0;
  bool hasDuration() => _duration != null;

  // "TagName" field.
  String? _tagName;
  String get tagName => _tagName ?? '';
  bool hasTagName() => _tagName != null;

  // "Description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "DescriptionAutoTranslate" field.
  TranslateInfoStruct? _descriptionAutoTranslate;
  TranslateInfoStruct get descriptionAutoTranslate =>
      _descriptionAutoTranslate ?? TranslateInfoStruct();
  bool hasDescriptionAutoTranslate() => _descriptionAutoTranslate != null;

  // "NameAutoTranslate" field.
  TranslateInfoStruct? _nameAutoTranslate;
  TranslateInfoStruct get nameAutoTranslate =>
      _nameAutoTranslate ?? TranslateInfoStruct();
  bool hasNameAutoTranslate() => _nameAutoTranslate != null;

  // "SalesTypeAutoTranslate" field.
  TranslateInfoStruct? _salesTypeAutoTranslate;
  TranslateInfoStruct get salesTypeAutoTranslate =>
      _salesTypeAutoTranslate ?? TranslateInfoStruct();
  bool hasSalesTypeAutoTranslate() => _salesTypeAutoTranslate != null;

  // "TagNameAutoTranslate" field.
  TranslateInfoStruct? _tagNameAutoTranslate;
  TranslateInfoStruct get tagNameAutoTranslate =>
      _tagNameAutoTranslate ?? TranslateInfoStruct();
  bool hasTagNameAutoTranslate() => _tagNameAutoTranslate != null;

  // "DescriptionCustomTranslate" field.
  TranslateInfoStruct? _descriptionCustomTranslate;
  TranslateInfoStruct get descriptionCustomTranslate =>
      _descriptionCustomTranslate ?? TranslateInfoStruct();
  bool hasDescriptionCustomTranslate() => _descriptionCustomTranslate != null;

  // "NameCustomTranslate" field.
  TranslateInfoStruct? _nameCustomTranslate;
  TranslateInfoStruct get nameCustomTranslate =>
      _nameCustomTranslate ?? TranslateInfoStruct();
  bool hasNameCustomTranslate() => _nameCustomTranslate != null;

  // "SalesTypeCustomTranslate" field.
  TranslateInfoStruct? _salesTypeCustomTranslate;
  TranslateInfoStruct get salesTypeCustomTranslate =>
      _salesTypeCustomTranslate ?? TranslateInfoStruct();
  bool hasSalesTypeCustomTranslate() => _salesTypeCustomTranslate != null;

  // "TagNameCustomTranslate" field.
  TranslateInfoStruct? _tagNameCustomTranslate;
  TranslateInfoStruct get tagNameCustomTranslate =>
      _tagNameCustomTranslate ?? TranslateInfoStruct();
  bool hasTagNameCustomTranslate() => _tagNameCustomTranslate != null;

  void _initializeFields() {
    _status = snapshotData['Status'] as String?;
    _createdAt = snapshotData['CreatedAt'] as DateTime?;
    _name = snapshotData['Name'] as String?;
    _id = snapshotData['Id'] as String?;
    _price = castToType<double>(snapshotData['Price']);
    _salesPrice = castToType<double>(snapshotData['SalesPrice']);
    _salesType = snapshotData['SalesType'] as String?;
    _duration = castToType<int>(snapshotData['Duration']);
    _tagName = snapshotData['TagName'] as String?;
    _description = snapshotData['Description'] as String?;
    _descriptionAutoTranslate =
        snapshotData['DescriptionAutoTranslate'] is TranslateInfoStruct
            ? snapshotData['DescriptionAutoTranslate']
            : TranslateInfoStruct.maybeFromMap(
                snapshotData['DescriptionAutoTranslate']);
    _nameAutoTranslate = snapshotData['NameAutoTranslate']
            is TranslateInfoStruct
        ? snapshotData['NameAutoTranslate']
        : TranslateInfoStruct.maybeFromMap(snapshotData['NameAutoTranslate']);
    _salesTypeAutoTranslate =
        snapshotData['SalesTypeAutoTranslate'] is TranslateInfoStruct
            ? snapshotData['SalesTypeAutoTranslate']
            : TranslateInfoStruct.maybeFromMap(
                snapshotData['SalesTypeAutoTranslate']);
    _tagNameAutoTranslate =
        snapshotData['TagNameAutoTranslate'] is TranslateInfoStruct
            ? snapshotData['TagNameAutoTranslate']
            : TranslateInfoStruct.maybeFromMap(
                snapshotData['TagNameAutoTranslate']);
    _descriptionCustomTranslate =
        snapshotData['DescriptionCustomTranslate'] is TranslateInfoStruct
            ? snapshotData['DescriptionCustomTranslate']
            : TranslateInfoStruct.maybeFromMap(
                snapshotData['DescriptionCustomTranslate']);
    _nameCustomTranslate = snapshotData['NameCustomTranslate']
            is TranslateInfoStruct
        ? snapshotData['NameCustomTranslate']
        : TranslateInfoStruct.maybeFromMap(snapshotData['NameCustomTranslate']);
    _salesTypeCustomTranslate =
        snapshotData['SalesTypeCustomTranslate'] is TranslateInfoStruct
            ? snapshotData['SalesTypeCustomTranslate']
            : TranslateInfoStruct.maybeFromMap(
                snapshotData['SalesTypeCustomTranslate']);
    _tagNameCustomTranslate =
        snapshotData['TagNameCustomTranslate'] is TranslateInfoStruct
            ? snapshotData['TagNameCustomTranslate']
            : TranslateInfoStruct.maybeFromMap(
                snapshotData['TagNameCustomTranslate']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Plan');

  static Stream<PlanRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PlanRecord.fromSnapshot(s));

  static Future<PlanRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PlanRecord.fromSnapshot(s));

  static PlanRecord fromSnapshot(DocumentSnapshot snapshot) => PlanRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PlanRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PlanRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PlanRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PlanRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createPlanRecordData({
  String? status,
  DateTime? createdAt,
  String? name,
  String? id,
  double? price,
  double? salesPrice,
  String? salesType,
  int? duration,
  String? tagName,
  String? description,
  TranslateInfoStruct? descriptionAutoTranslate,
  TranslateInfoStruct? nameAutoTranslate,
  TranslateInfoStruct? salesTypeAutoTranslate,
  TranslateInfoStruct? tagNameAutoTranslate,
  TranslateInfoStruct? descriptionCustomTranslate,
  TranslateInfoStruct? nameCustomTranslate,
  TranslateInfoStruct? salesTypeCustomTranslate,
  TranslateInfoStruct? tagNameCustomTranslate,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Status': status,
      'CreatedAt': createdAt,
      'Name': name,
      'Id': id,
      'Price': price,
      'SalesPrice': salesPrice,
      'SalesType': salesType,
      'Duration': duration,
      'TagName': tagName,
      'Description': description,
      'DescriptionAutoTranslate': TranslateInfoStruct().toMap(),
      'NameAutoTranslate': TranslateInfoStruct().toMap(),
      'SalesTypeAutoTranslate': TranslateInfoStruct().toMap(),
      'TagNameAutoTranslate': TranslateInfoStruct().toMap(),
      'DescriptionCustomTranslate': TranslateInfoStruct().toMap(),
      'NameCustomTranslate': TranslateInfoStruct().toMap(),
      'SalesTypeCustomTranslate': TranslateInfoStruct().toMap(),
      'TagNameCustomTranslate': TranslateInfoStruct().toMap(),
    }.withoutNulls,
  );

  // Handle nested data for "DescriptionAutoTranslate" field.
  addTranslateInfoStructData(
      firestoreData, descriptionAutoTranslate, 'DescriptionAutoTranslate');

  // Handle nested data for "NameAutoTranslate" field.
  addTranslateInfoStructData(
      firestoreData, nameAutoTranslate, 'NameAutoTranslate');

  // Handle nested data for "SalesTypeAutoTranslate" field.
  addTranslateInfoStructData(
      firestoreData, salesTypeAutoTranslate, 'SalesTypeAutoTranslate');

  // Handle nested data for "TagNameAutoTranslate" field.
  addTranslateInfoStructData(
      firestoreData, tagNameAutoTranslate, 'TagNameAutoTranslate');

  // Handle nested data for "DescriptionCustomTranslate" field.
  addTranslateInfoStructData(
      firestoreData, descriptionCustomTranslate, 'DescriptionCustomTranslate');

  // Handle nested data for "NameCustomTranslate" field.
  addTranslateInfoStructData(
      firestoreData, nameCustomTranslate, 'NameCustomTranslate');

  // Handle nested data for "SalesTypeCustomTranslate" field.
  addTranslateInfoStructData(
      firestoreData, salesTypeCustomTranslate, 'SalesTypeCustomTranslate');

  // Handle nested data for "TagNameCustomTranslate" field.
  addTranslateInfoStructData(
      firestoreData, tagNameCustomTranslate, 'TagNameCustomTranslate');

  return firestoreData;
}

class PlanRecordDocumentEquality implements Equality<PlanRecord> {
  const PlanRecordDocumentEquality();

  @override
  bool equals(PlanRecord? e1, PlanRecord? e2) {
    return e1?.status == e2?.status &&
        e1?.createdAt == e2?.createdAt &&
        e1?.name == e2?.name &&
        e1?.id == e2?.id &&
        e1?.price == e2?.price &&
        e1?.salesPrice == e2?.salesPrice &&
        e1?.salesType == e2?.salesType &&
        e1?.duration == e2?.duration &&
        e1?.tagName == e2?.tagName &&
        e1?.description == e2?.description &&
        e1?.descriptionAutoTranslate == e2?.descriptionAutoTranslate &&
        e1?.nameAutoTranslate == e2?.nameAutoTranslate &&
        e1?.salesTypeAutoTranslate == e2?.salesTypeAutoTranslate &&
        e1?.tagNameAutoTranslate == e2?.tagNameAutoTranslate &&
        e1?.descriptionCustomTranslate == e2?.descriptionCustomTranslate &&
        e1?.nameCustomTranslate == e2?.nameCustomTranslate &&
        e1?.salesTypeCustomTranslate == e2?.salesTypeCustomTranslate &&
        e1?.tagNameCustomTranslate == e2?.tagNameCustomTranslate;
  }

  @override
  int hash(PlanRecord? e) => const ListEquality().hash([
        e?.status,
        e?.createdAt,
        e?.name,
        e?.id,
        e?.price,
        e?.salesPrice,
        e?.salesType,
        e?.duration,
        e?.tagName,
        e?.description,
        e?.descriptionAutoTranslate,
        e?.nameAutoTranslate,
        e?.salesTypeAutoTranslate,
        e?.tagNameAutoTranslate,
        e?.descriptionCustomTranslate,
        e?.nameCustomTranslate,
        e?.salesTypeCustomTranslate,
        e?.tagNameCustomTranslate
      ]);

  @override
  bool isValidKey(Object? o) => o is PlanRecord;
}
