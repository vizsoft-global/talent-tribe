import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TranslationRecord extends FirestoreRecord {
  TranslationRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "translation_id" field.
  String? _translationId;
  String get translationId => _translationId ?? '';
  bool hasTranslationId() => _translationId != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "translate_content" field.
  TranslateContentStruct? _translateContent;
  TranslateContentStruct get translateContent =>
      _translateContent ?? TranslateContentStruct();
  bool hasTranslateContent() => _translateContent != null;

  // "translate_content_custom" field.
  TranslateContentAutoStruct? _translateContentCustom;
  TranslateContentAutoStruct get translateContentCustom =>
      _translateContentCustom ?? TranslateContentAutoStruct();
  bool hasTranslateContentCustom() => _translateContentCustom != null;

  // "translate_content_auto" field.
  TranslateContentAutoStruct? _translateContentAuto;
  TranslateContentAutoStruct get translateContentAuto =>
      _translateContentAuto ?? TranslateContentAutoStruct();
  bool hasTranslateContentAuto() => _translateContentAuto != null;

  void _initializeFields() {
    _translationId = snapshotData['translation_id'] as String?;
    _name = snapshotData['name'] as String?;
    _type = snapshotData['type'] as String?;
    _translateContent =
        snapshotData['translate_content'] is TranslateContentStruct
            ? snapshotData['translate_content']
            : TranslateContentStruct.maybeFromMap(
                snapshotData['translate_content']);
    _translateContentCustom =
        snapshotData['translate_content_custom'] is TranslateContentAutoStruct
            ? snapshotData['translate_content_custom']
            : TranslateContentAutoStruct.maybeFromMap(
                snapshotData['translate_content_custom']);
    _translateContentAuto =
        snapshotData['translate_content_auto'] is TranslateContentAutoStruct
            ? snapshotData['translate_content_auto']
            : TranslateContentAutoStruct.maybeFromMap(
                snapshotData['translate_content_auto']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Translation');

  static Stream<TranslationRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TranslationRecord.fromSnapshot(s));

  static Future<TranslationRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TranslationRecord.fromSnapshot(s));

  static TranslationRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TranslationRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TranslationRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TranslationRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TranslationRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TranslationRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createTranslationRecordData({
  String? translationId,
  String? name,
  String? type,
  TranslateContentStruct? translateContent,
  TranslateContentAutoStruct? translateContentCustom,
  TranslateContentAutoStruct? translateContentAuto,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'translation_id': translationId,
      'name': name,
      'type': type,
      'translate_content': TranslateContentStruct().toMap(),
      'translate_content_custom': TranslateContentAutoStruct().toMap(),
      'translate_content_auto': TranslateContentAutoStruct().toMap(),
    }.withoutNulls,
  );

  // Handle nested data for "translate_content" field.
  addTranslateContentStructData(
      firestoreData, translateContent, 'translate_content');

  // Handle nested data for "translate_content_custom" field.
  addTranslateContentAutoStructData(
      firestoreData, translateContentCustom, 'translate_content_custom');

  // Handle nested data for "translate_content_auto" field.
  addTranslateContentAutoStructData(
      firestoreData, translateContentAuto, 'translate_content_auto');

  return firestoreData;
}

class TranslationRecordDocumentEquality implements Equality<TranslationRecord> {
  const TranslationRecordDocumentEquality();

  @override
  bool equals(TranslationRecord? e1, TranslationRecord? e2) {
    return e1?.translationId == e2?.translationId &&
        e1?.name == e2?.name &&
        e1?.type == e2?.type &&
        e1?.translateContent == e2?.translateContent &&
        e1?.translateContentCustom == e2?.translateContentCustom &&
        e1?.translateContentAuto == e2?.translateContentAuto;
  }

  @override
  int hash(TranslationRecord? e) => const ListEquality().hash([
        e?.translationId,
        e?.name,
        e?.type,
        e?.translateContent,
        e?.translateContentCustom,
        e?.translateContentAuto
      ]);

  @override
  bool isValidKey(Object? o) => o is TranslationRecord;
}
