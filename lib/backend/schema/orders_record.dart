import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OrdersRecord extends FirestoreRecord {
  OrdersRecord._(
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

  // "OrderID" field.
  String? _orderID;
  String get orderID => _orderID ?? '';
  bool hasOrderID() => _orderID != null;

  // "PaymentID" field.
  String? _paymentID;
  String get paymentID => _paymentID ?? '';
  bool hasPaymentID() => _paymentID != null;

  // "PaymentType" field.
  String? _paymentType;
  String get paymentType => _paymentType ?? '';
  bool hasPaymentType() => _paymentType != null;

  // "PaymentMethod" field.
  String? _paymentMethod;
  String get paymentMethod => _paymentMethod ?? '';
  bool hasPaymentMethod() => _paymentMethod != null;

  // "UserRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "SelectedPlan" field.
  PlanStruct? _selectedPlan;
  PlanStruct get selectedPlan => _selectedPlan ?? PlanStruct();
  bool hasSelectedPlan() => _selectedPlan != null;

  // "StartDate" field.
  DateTime? _startDate;
  DateTime? get startDate => _startDate;
  bool hasStartDate() => _startDate != null;

  // "EndDate" field.
  DateTime? _endDate;
  DateTime? get endDate => _endDate;
  bool hasEndDate() => _endDate != null;

  void _initializeFields() {
    _status = snapshotData['Status'] as String?;
    _createdAt = snapshotData['CreatedAt'] as DateTime?;
    _orderID = snapshotData['OrderID'] as String?;
    _paymentID = snapshotData['PaymentID'] as String?;
    _paymentType = snapshotData['PaymentType'] as String?;
    _paymentMethod = snapshotData['PaymentMethod'] as String?;
    _userRef = snapshotData['UserRef'] as DocumentReference?;
    _selectedPlan = snapshotData['SelectedPlan'] is PlanStruct
        ? snapshotData['SelectedPlan']
        : PlanStruct.maybeFromMap(snapshotData['SelectedPlan']);
    _startDate = snapshotData['StartDate'] as DateTime?;
    _endDate = snapshotData['EndDate'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Orders');

  static Stream<OrdersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => OrdersRecord.fromSnapshot(s));

  static Future<OrdersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => OrdersRecord.fromSnapshot(s));

  static OrdersRecord fromSnapshot(DocumentSnapshot snapshot) => OrdersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static OrdersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      OrdersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'OrdersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is OrdersRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createOrdersRecordData({
  String? status,
  DateTime? createdAt,
  String? orderID,
  String? paymentID,
  String? paymentType,
  String? paymentMethod,
  DocumentReference? userRef,
  PlanStruct? selectedPlan,
  DateTime? startDate,
  DateTime? endDate,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Status': status,
      'CreatedAt': createdAt,
      'OrderID': orderID,
      'PaymentID': paymentID,
      'PaymentType': paymentType,
      'PaymentMethod': paymentMethod,
      'UserRef': userRef,
      'SelectedPlan': PlanStruct().toMap(),
      'StartDate': startDate,
      'EndDate': endDate,
    }.withoutNulls,
  );

  // Handle nested data for "SelectedPlan" field.
  addPlanStructData(firestoreData, selectedPlan, 'SelectedPlan');

  return firestoreData;
}

class OrdersRecordDocumentEquality implements Equality<OrdersRecord> {
  const OrdersRecordDocumentEquality();

  @override
  bool equals(OrdersRecord? e1, OrdersRecord? e2) {
    return e1?.status == e2?.status &&
        e1?.createdAt == e2?.createdAt &&
        e1?.orderID == e2?.orderID &&
        e1?.paymentID == e2?.paymentID &&
        e1?.paymentType == e2?.paymentType &&
        e1?.paymentMethod == e2?.paymentMethod &&
        e1?.userRef == e2?.userRef &&
        e1?.selectedPlan == e2?.selectedPlan &&
        e1?.startDate == e2?.startDate &&
        e1?.endDate == e2?.endDate;
  }

  @override
  int hash(OrdersRecord? e) => const ListEquality().hash([
        e?.status,
        e?.createdAt,
        e?.orderID,
        e?.paymentID,
        e?.paymentType,
        e?.paymentMethod,
        e?.userRef,
        e?.selectedPlan,
        e?.startDate,
        e?.endDate
      ]);

  @override
  bool isValidKey(Object? o) => o is OrdersRecord;
}
