import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ColorRecord extends FirestoreRecord {
  ColorRecord._(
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

  // "Main" field.
  ColorTypeStruct? _main;
  ColorTypeStruct get main => _main ?? ColorTypeStruct();
  bool hasMain() => _main != null;

  // "Text" field.
  ColorTypeStruct? _text;
  ColorTypeStruct get text => _text ?? ColorTypeStruct();
  bool hasText() => _text != null;

  // "Background" field.
  ColorTypeStruct? _background;
  ColorTypeStruct get background => _background ?? ColorTypeStruct();
  bool hasBackground() => _background != null;

  // "Alternative" field.
  ColorTypeStruct? _alternative;
  ColorTypeStruct get alternative => _alternative ?? ColorTypeStruct();
  bool hasAlternative() => _alternative != null;

  void _initializeFields() {
    _status = snapshotData['Status'] as String?;
    _createdAt = snapshotData['CreatedAt'] as DateTime?;
    _name = snapshotData['Name'] as String?;
    _main = snapshotData['Main'] is ColorTypeStruct
        ? snapshotData['Main']
        : ColorTypeStruct.maybeFromMap(snapshotData['Main']);
    _text = snapshotData['Text'] is ColorTypeStruct
        ? snapshotData['Text']
        : ColorTypeStruct.maybeFromMap(snapshotData['Text']);
    _background = snapshotData['Background'] is ColorTypeStruct
        ? snapshotData['Background']
        : ColorTypeStruct.maybeFromMap(snapshotData['Background']);
    _alternative = snapshotData['Alternative'] is ColorTypeStruct
        ? snapshotData['Alternative']
        : ColorTypeStruct.maybeFromMap(snapshotData['Alternative']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Color');

  static Stream<ColorRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ColorRecord.fromSnapshot(s));

  static Future<ColorRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ColorRecord.fromSnapshot(s));

  static ColorRecord fromSnapshot(DocumentSnapshot snapshot) => ColorRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ColorRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ColorRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ColorRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ColorRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createColorRecordData({
  String? status,
  DateTime? createdAt,
  String? name,
  ColorTypeStruct? main,
  ColorTypeStruct? text,
  ColorTypeStruct? background,
  ColorTypeStruct? alternative,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Status': status,
      'CreatedAt': createdAt,
      'Name': name,
      'Main': ColorTypeStruct().toMap(),
      'Text': ColorTypeStruct().toMap(),
      'Background': ColorTypeStruct().toMap(),
      'Alternative': ColorTypeStruct().toMap(),
    }.withoutNulls,
  );

  // Handle nested data for "Main" field.
  addColorTypeStructData(firestoreData, main, 'Main');

  // Handle nested data for "Text" field.
  addColorTypeStructData(firestoreData, text, 'Text');

  // Handle nested data for "Background" field.
  addColorTypeStructData(firestoreData, background, 'Background');

  // Handle nested data for "Alternative" field.
  addColorTypeStructData(firestoreData, alternative, 'Alternative');

  return firestoreData;
}

class ColorRecordDocumentEquality implements Equality<ColorRecord> {
  const ColorRecordDocumentEquality();

  @override
  bool equals(ColorRecord? e1, ColorRecord? e2) {
    return e1?.status == e2?.status &&
        e1?.createdAt == e2?.createdAt &&
        e1?.name == e2?.name &&
        e1?.main == e2?.main &&
        e1?.text == e2?.text &&
        e1?.background == e2?.background &&
        e1?.alternative == e2?.alternative;
  }

  @override
  int hash(ColorRecord? e) => const ListEquality().hash([
        e?.status,
        e?.createdAt,
        e?.name,
        e?.main,
        e?.text,
        e?.background,
        e?.alternative
      ]);

  @override
  bool isValidKey(Object? o) => o is ColorRecord;
}
