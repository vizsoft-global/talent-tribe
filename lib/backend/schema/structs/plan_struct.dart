// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PlanStruct extends FFFirebaseStruct {
  PlanStruct({
    String? name,
    String? id,
    double? price,
    double? salesPrice,
    String? salesType,
    int? duration,
    String? tagName,
    String? description,
    DocumentReference? planRef,
    DocumentReference? orderRef,
    DateTime? startDate,
    DateTime? endDate,
    TranslateInfoStruct? nameAutoTranslate,
    TranslateInfoStruct? nameCustomTranslate,
    TranslateInfoStruct? descriptionAutoTranslate,
    TranslateInfoStruct? descriptionCustomTranslate,
    TranslateInfoStruct? salesTypeAutoTranslate,
    TranslateInfoStruct? salesTypeCustomTranslate,
    TranslateInfoStruct? tagNameAutoTranslate,
    TranslateInfoStruct? tagNameCustomTranslate,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _id = id,
        _price = price,
        _salesPrice = salesPrice,
        _salesType = salesType,
        _duration = duration,
        _tagName = tagName,
        _description = description,
        _planRef = planRef,
        _orderRef = orderRef,
        _startDate = startDate,
        _endDate = endDate,
        _nameAutoTranslate = nameAutoTranslate,
        _nameCustomTranslate = nameCustomTranslate,
        _descriptionAutoTranslate = descriptionAutoTranslate,
        _descriptionCustomTranslate = descriptionCustomTranslate,
        _salesTypeAutoTranslate = salesTypeAutoTranslate,
        _salesTypeCustomTranslate = salesTypeCustomTranslate,
        _tagNameAutoTranslate = tagNameAutoTranslate,
        _tagNameCustomTranslate = tagNameCustomTranslate,
        super(firestoreUtilData);

  // "Name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "Id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  // "Price" field.
  double? _price;
  double get price => _price ?? 0.0;
  set price(double? val) => _price = val;

  void incrementPrice(double amount) => price = price + amount;

  bool hasPrice() => _price != null;

  // "SalesPrice" field.
  double? _salesPrice;
  double get salesPrice => _salesPrice ?? 0.0;
  set salesPrice(double? val) => _salesPrice = val;

  void incrementSalesPrice(double amount) => salesPrice = salesPrice + amount;

  bool hasSalesPrice() => _salesPrice != null;

  // "SalesType" field.
  String? _salesType;
  String get salesType => _salesType ?? '';
  set salesType(String? val) => _salesType = val;

  bool hasSalesType() => _salesType != null;

  // "Duration" field.
  int? _duration;
  int get duration => _duration ?? 0;
  set duration(int? val) => _duration = val;

  void incrementDuration(int amount) => duration = duration + amount;

  bool hasDuration() => _duration != null;

  // "TagName" field.
  String? _tagName;
  String get tagName => _tagName ?? '';
  set tagName(String? val) => _tagName = val;

  bool hasTagName() => _tagName != null;

  // "Description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "PlanRef" field.
  DocumentReference? _planRef;
  DocumentReference? get planRef => _planRef;
  set planRef(DocumentReference? val) => _planRef = val;

  bool hasPlanRef() => _planRef != null;

  // "OrderRef" field.
  DocumentReference? _orderRef;
  DocumentReference? get orderRef => _orderRef;
  set orderRef(DocumentReference? val) => _orderRef = val;

  bool hasOrderRef() => _orderRef != null;

  // "StartDate" field.
  DateTime? _startDate;
  DateTime? get startDate => _startDate;
  set startDate(DateTime? val) => _startDate = val;

  bool hasStartDate() => _startDate != null;

  // "EndDate" field.
  DateTime? _endDate;
  DateTime? get endDate => _endDate;
  set endDate(DateTime? val) => _endDate = val;

  bool hasEndDate() => _endDate != null;

  // "NameAutoTranslate" field.
  TranslateInfoStruct? _nameAutoTranslate;
  TranslateInfoStruct get nameAutoTranslate =>
      _nameAutoTranslate ?? TranslateInfoStruct();
  set nameAutoTranslate(TranslateInfoStruct? val) => _nameAutoTranslate = val;

  void updateNameAutoTranslate(Function(TranslateInfoStruct) updateFn) {
    updateFn(_nameAutoTranslate ??= TranslateInfoStruct());
  }

  bool hasNameAutoTranslate() => _nameAutoTranslate != null;

  // "NameCustomTranslate" field.
  TranslateInfoStruct? _nameCustomTranslate;
  TranslateInfoStruct get nameCustomTranslate =>
      _nameCustomTranslate ?? TranslateInfoStruct();
  set nameCustomTranslate(TranslateInfoStruct? val) =>
      _nameCustomTranslate = val;

  void updateNameCustomTranslate(Function(TranslateInfoStruct) updateFn) {
    updateFn(_nameCustomTranslate ??= TranslateInfoStruct());
  }

  bool hasNameCustomTranslate() => _nameCustomTranslate != null;

  // "DescriptionAutoTranslate" field.
  TranslateInfoStruct? _descriptionAutoTranslate;
  TranslateInfoStruct get descriptionAutoTranslate =>
      _descriptionAutoTranslate ?? TranslateInfoStruct();
  set descriptionAutoTranslate(TranslateInfoStruct? val) =>
      _descriptionAutoTranslate = val;

  void updateDescriptionAutoTranslate(Function(TranslateInfoStruct) updateFn) {
    updateFn(_descriptionAutoTranslate ??= TranslateInfoStruct());
  }

  bool hasDescriptionAutoTranslate() => _descriptionAutoTranslate != null;

  // "DescriptionCustomTranslate" field.
  TranslateInfoStruct? _descriptionCustomTranslate;
  TranslateInfoStruct get descriptionCustomTranslate =>
      _descriptionCustomTranslate ?? TranslateInfoStruct();
  set descriptionCustomTranslate(TranslateInfoStruct? val) =>
      _descriptionCustomTranslate = val;

  void updateDescriptionCustomTranslate(
      Function(TranslateInfoStruct) updateFn) {
    updateFn(_descriptionCustomTranslate ??= TranslateInfoStruct());
  }

  bool hasDescriptionCustomTranslate() => _descriptionCustomTranslate != null;

  // "SalesTypeAutoTranslate" field.
  TranslateInfoStruct? _salesTypeAutoTranslate;
  TranslateInfoStruct get salesTypeAutoTranslate =>
      _salesTypeAutoTranslate ?? TranslateInfoStruct();
  set salesTypeAutoTranslate(TranslateInfoStruct? val) =>
      _salesTypeAutoTranslate = val;

  void updateSalesTypeAutoTranslate(Function(TranslateInfoStruct) updateFn) {
    updateFn(_salesTypeAutoTranslate ??= TranslateInfoStruct());
  }

  bool hasSalesTypeAutoTranslate() => _salesTypeAutoTranslate != null;

  // "SalesTypeCustomTranslate" field.
  TranslateInfoStruct? _salesTypeCustomTranslate;
  TranslateInfoStruct get salesTypeCustomTranslate =>
      _salesTypeCustomTranslate ?? TranslateInfoStruct();
  set salesTypeCustomTranslate(TranslateInfoStruct? val) =>
      _salesTypeCustomTranslate = val;

  void updateSalesTypeCustomTranslate(Function(TranslateInfoStruct) updateFn) {
    updateFn(_salesTypeCustomTranslate ??= TranslateInfoStruct());
  }

  bool hasSalesTypeCustomTranslate() => _salesTypeCustomTranslate != null;

  // "TagNameAutoTranslate" field.
  TranslateInfoStruct? _tagNameAutoTranslate;
  TranslateInfoStruct get tagNameAutoTranslate =>
      _tagNameAutoTranslate ?? TranslateInfoStruct();
  set tagNameAutoTranslate(TranslateInfoStruct? val) =>
      _tagNameAutoTranslate = val;

  void updateTagNameAutoTranslate(Function(TranslateInfoStruct) updateFn) {
    updateFn(_tagNameAutoTranslate ??= TranslateInfoStruct());
  }

  bool hasTagNameAutoTranslate() => _tagNameAutoTranslate != null;

  // "TagNameCustomTranslate" field.
  TranslateInfoStruct? _tagNameCustomTranslate;
  TranslateInfoStruct get tagNameCustomTranslate =>
      _tagNameCustomTranslate ?? TranslateInfoStruct();
  set tagNameCustomTranslate(TranslateInfoStruct? val) =>
      _tagNameCustomTranslate = val;

  void updateTagNameCustomTranslate(Function(TranslateInfoStruct) updateFn) {
    updateFn(_tagNameCustomTranslate ??= TranslateInfoStruct());
  }

  bool hasTagNameCustomTranslate() => _tagNameCustomTranslate != null;

  static PlanStruct fromMap(Map<String, dynamic> data) => PlanStruct(
        name: data['Name'] as String?,
        id: data['Id'] as String?,
        price: castToType<double>(data['Price']),
        salesPrice: castToType<double>(data['SalesPrice']),
        salesType: data['SalesType'] as String?,
        duration: castToType<int>(data['Duration']),
        tagName: data['TagName'] as String?,
        description: data['Description'] as String?,
        planRef: data['PlanRef'] as DocumentReference?,
        orderRef: data['OrderRef'] as DocumentReference?,
        startDate: data['StartDate'] as DateTime?,
        endDate: data['EndDate'] as DateTime?,
        nameAutoTranslate: data['NameAutoTranslate'] is TranslateInfoStruct
            ? data['NameAutoTranslate']
            : TranslateInfoStruct.maybeFromMap(data['NameAutoTranslate']),
        nameCustomTranslate: data['NameCustomTranslate'] is TranslateInfoStruct
            ? data['NameCustomTranslate']
            : TranslateInfoStruct.maybeFromMap(data['NameCustomTranslate']),
        descriptionAutoTranslate:
            data['DescriptionAutoTranslate'] is TranslateInfoStruct
                ? data['DescriptionAutoTranslate']
                : TranslateInfoStruct.maybeFromMap(
                    data['DescriptionAutoTranslate']),
        descriptionCustomTranslate:
            data['DescriptionCustomTranslate'] is TranslateInfoStruct
                ? data['DescriptionCustomTranslate']
                : TranslateInfoStruct.maybeFromMap(
                    data['DescriptionCustomTranslate']),
        salesTypeAutoTranslate: data['SalesTypeAutoTranslate']
                is TranslateInfoStruct
            ? data['SalesTypeAutoTranslate']
            : TranslateInfoStruct.maybeFromMap(data['SalesTypeAutoTranslate']),
        salesTypeCustomTranslate:
            data['SalesTypeCustomTranslate'] is TranslateInfoStruct
                ? data['SalesTypeCustomTranslate']
                : TranslateInfoStruct.maybeFromMap(
                    data['SalesTypeCustomTranslate']),
        tagNameAutoTranslate: data['TagNameAutoTranslate']
                is TranslateInfoStruct
            ? data['TagNameAutoTranslate']
            : TranslateInfoStruct.maybeFromMap(data['TagNameAutoTranslate']),
        tagNameCustomTranslate: data['TagNameCustomTranslate']
                is TranslateInfoStruct
            ? data['TagNameCustomTranslate']
            : TranslateInfoStruct.maybeFromMap(data['TagNameCustomTranslate']),
      );

  static PlanStruct? maybeFromMap(dynamic data) =>
      data is Map ? PlanStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'Name': _name,
        'Id': _id,
        'Price': _price,
        'SalesPrice': _salesPrice,
        'SalesType': _salesType,
        'Duration': _duration,
        'TagName': _tagName,
        'Description': _description,
        'PlanRef': _planRef,
        'OrderRef': _orderRef,
        'StartDate': _startDate,
        'EndDate': _endDate,
        'NameAutoTranslate': _nameAutoTranslate?.toMap(),
        'NameCustomTranslate': _nameCustomTranslate?.toMap(),
        'DescriptionAutoTranslate': _descriptionAutoTranslate?.toMap(),
        'DescriptionCustomTranslate': _descriptionCustomTranslate?.toMap(),
        'SalesTypeAutoTranslate': _salesTypeAutoTranslate?.toMap(),
        'SalesTypeCustomTranslate': _salesTypeCustomTranslate?.toMap(),
        'TagNameAutoTranslate': _tagNameAutoTranslate?.toMap(),
        'TagNameCustomTranslate': _tagNameCustomTranslate?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Name': serializeParam(
          _name,
          ParamType.String,
        ),
        'Id': serializeParam(
          _id,
          ParamType.String,
        ),
        'Price': serializeParam(
          _price,
          ParamType.double,
        ),
        'SalesPrice': serializeParam(
          _salesPrice,
          ParamType.double,
        ),
        'SalesType': serializeParam(
          _salesType,
          ParamType.String,
        ),
        'Duration': serializeParam(
          _duration,
          ParamType.int,
        ),
        'TagName': serializeParam(
          _tagName,
          ParamType.String,
        ),
        'Description': serializeParam(
          _description,
          ParamType.String,
        ),
        'PlanRef': serializeParam(
          _planRef,
          ParamType.DocumentReference,
        ),
        'OrderRef': serializeParam(
          _orderRef,
          ParamType.DocumentReference,
        ),
        'StartDate': serializeParam(
          _startDate,
          ParamType.DateTime,
        ),
        'EndDate': serializeParam(
          _endDate,
          ParamType.DateTime,
        ),
        'NameAutoTranslate': serializeParam(
          _nameAutoTranslate,
          ParamType.DataStruct,
        ),
        'NameCustomTranslate': serializeParam(
          _nameCustomTranslate,
          ParamType.DataStruct,
        ),
        'DescriptionAutoTranslate': serializeParam(
          _descriptionAutoTranslate,
          ParamType.DataStruct,
        ),
        'DescriptionCustomTranslate': serializeParam(
          _descriptionCustomTranslate,
          ParamType.DataStruct,
        ),
        'SalesTypeAutoTranslate': serializeParam(
          _salesTypeAutoTranslate,
          ParamType.DataStruct,
        ),
        'SalesTypeCustomTranslate': serializeParam(
          _salesTypeCustomTranslate,
          ParamType.DataStruct,
        ),
        'TagNameAutoTranslate': serializeParam(
          _tagNameAutoTranslate,
          ParamType.DataStruct,
        ),
        'TagNameCustomTranslate': serializeParam(
          _tagNameCustomTranslate,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static PlanStruct fromSerializableMap(Map<String, dynamic> data) =>
      PlanStruct(
        name: deserializeParam(
          data['Name'],
          ParamType.String,
          false,
        ),
        id: deserializeParam(
          data['Id'],
          ParamType.String,
          false,
        ),
        price: deserializeParam(
          data['Price'],
          ParamType.double,
          false,
        ),
        salesPrice: deserializeParam(
          data['SalesPrice'],
          ParamType.double,
          false,
        ),
        salesType: deserializeParam(
          data['SalesType'],
          ParamType.String,
          false,
        ),
        duration: deserializeParam(
          data['Duration'],
          ParamType.int,
          false,
        ),
        tagName: deserializeParam(
          data['TagName'],
          ParamType.String,
          false,
        ),
        description: deserializeParam(
          data['Description'],
          ParamType.String,
          false,
        ),
        planRef: deserializeParam(
          data['PlanRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['Plan'],
        ),
        orderRef: deserializeParam(
          data['OrderRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['Orders'],
        ),
        startDate: deserializeParam(
          data['StartDate'],
          ParamType.DateTime,
          false,
        ),
        endDate: deserializeParam(
          data['EndDate'],
          ParamType.DateTime,
          false,
        ),
        nameAutoTranslate: deserializeStructParam(
          data['NameAutoTranslate'],
          ParamType.DataStruct,
          false,
          structBuilder: TranslateInfoStruct.fromSerializableMap,
        ),
        nameCustomTranslate: deserializeStructParam(
          data['NameCustomTranslate'],
          ParamType.DataStruct,
          false,
          structBuilder: TranslateInfoStruct.fromSerializableMap,
        ),
        descriptionAutoTranslate: deserializeStructParam(
          data['DescriptionAutoTranslate'],
          ParamType.DataStruct,
          false,
          structBuilder: TranslateInfoStruct.fromSerializableMap,
        ),
        descriptionCustomTranslate: deserializeStructParam(
          data['DescriptionCustomTranslate'],
          ParamType.DataStruct,
          false,
          structBuilder: TranslateInfoStruct.fromSerializableMap,
        ),
        salesTypeAutoTranslate: deserializeStructParam(
          data['SalesTypeAutoTranslate'],
          ParamType.DataStruct,
          false,
          structBuilder: TranslateInfoStruct.fromSerializableMap,
        ),
        salesTypeCustomTranslate: deserializeStructParam(
          data['SalesTypeCustomTranslate'],
          ParamType.DataStruct,
          false,
          structBuilder: TranslateInfoStruct.fromSerializableMap,
        ),
        tagNameAutoTranslate: deserializeStructParam(
          data['TagNameAutoTranslate'],
          ParamType.DataStruct,
          false,
          structBuilder: TranslateInfoStruct.fromSerializableMap,
        ),
        tagNameCustomTranslate: deserializeStructParam(
          data['TagNameCustomTranslate'],
          ParamType.DataStruct,
          false,
          structBuilder: TranslateInfoStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'PlanStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PlanStruct &&
        name == other.name &&
        id == other.id &&
        price == other.price &&
        salesPrice == other.salesPrice &&
        salesType == other.salesType &&
        duration == other.duration &&
        tagName == other.tagName &&
        description == other.description &&
        planRef == other.planRef &&
        orderRef == other.orderRef &&
        startDate == other.startDate &&
        endDate == other.endDate &&
        nameAutoTranslate == other.nameAutoTranslate &&
        nameCustomTranslate == other.nameCustomTranslate &&
        descriptionAutoTranslate == other.descriptionAutoTranslate &&
        descriptionCustomTranslate == other.descriptionCustomTranslate &&
        salesTypeAutoTranslate == other.salesTypeAutoTranslate &&
        salesTypeCustomTranslate == other.salesTypeCustomTranslate &&
        tagNameAutoTranslate == other.tagNameAutoTranslate &&
        tagNameCustomTranslate == other.tagNameCustomTranslate;
  }

  @override
  int get hashCode => const ListEquality().hash([
        name,
        id,
        price,
        salesPrice,
        salesType,
        duration,
        tagName,
        description,
        planRef,
        orderRef,
        startDate,
        endDate,
        nameAutoTranslate,
        nameCustomTranslate,
        descriptionAutoTranslate,
        descriptionCustomTranslate,
        salesTypeAutoTranslate,
        salesTypeCustomTranslate,
        tagNameAutoTranslate,
        tagNameCustomTranslate
      ]);
}

PlanStruct createPlanStruct({
  String? name,
  String? id,
  double? price,
  double? salesPrice,
  String? salesType,
  int? duration,
  String? tagName,
  String? description,
  DocumentReference? planRef,
  DocumentReference? orderRef,
  DateTime? startDate,
  DateTime? endDate,
  TranslateInfoStruct? nameAutoTranslate,
  TranslateInfoStruct? nameCustomTranslate,
  TranslateInfoStruct? descriptionAutoTranslate,
  TranslateInfoStruct? descriptionCustomTranslate,
  TranslateInfoStruct? salesTypeAutoTranslate,
  TranslateInfoStruct? salesTypeCustomTranslate,
  TranslateInfoStruct? tagNameAutoTranslate,
  TranslateInfoStruct? tagNameCustomTranslate,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PlanStruct(
      name: name,
      id: id,
      price: price,
      salesPrice: salesPrice,
      salesType: salesType,
      duration: duration,
      tagName: tagName,
      description: description,
      planRef: planRef,
      orderRef: orderRef,
      startDate: startDate,
      endDate: endDate,
      nameAutoTranslate: nameAutoTranslate ??
          (clearUnsetFields ? TranslateInfoStruct() : null),
      nameCustomTranslate: nameCustomTranslate ??
          (clearUnsetFields ? TranslateInfoStruct() : null),
      descriptionAutoTranslate: descriptionAutoTranslate ??
          (clearUnsetFields ? TranslateInfoStruct() : null),
      descriptionCustomTranslate: descriptionCustomTranslate ??
          (clearUnsetFields ? TranslateInfoStruct() : null),
      salesTypeAutoTranslate: salesTypeAutoTranslate ??
          (clearUnsetFields ? TranslateInfoStruct() : null),
      salesTypeCustomTranslate: salesTypeCustomTranslate ??
          (clearUnsetFields ? TranslateInfoStruct() : null),
      tagNameAutoTranslate: tagNameAutoTranslate ??
          (clearUnsetFields ? TranslateInfoStruct() : null),
      tagNameCustomTranslate: tagNameCustomTranslate ??
          (clearUnsetFields ? TranslateInfoStruct() : null),
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PlanStruct? updatePlanStruct(
  PlanStruct? plan, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    plan
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPlanStructData(
  Map<String, dynamic> firestoreData,
  PlanStruct? plan,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (plan == null) {
    return;
  }
  if (plan.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue && plan.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final planData = getPlanFirestoreData(plan, forFieldValue);
  final nestedData = planData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = plan.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPlanFirestoreData(
  PlanStruct? plan, [
  bool forFieldValue = false,
]) {
  if (plan == null) {
    return {};
  }
  final firestoreData = mapToFirestore(plan.toMap());

  // Handle nested data for "NameAutoTranslate" field.
  addTranslateInfoStructData(
    firestoreData,
    plan.hasNameAutoTranslate() ? plan.nameAutoTranslate : null,
    'NameAutoTranslate',
    forFieldValue,
  );

  // Handle nested data for "NameCustomTranslate" field.
  addTranslateInfoStructData(
    firestoreData,
    plan.hasNameCustomTranslate() ? plan.nameCustomTranslate : null,
    'NameCustomTranslate',
    forFieldValue,
  );

  // Handle nested data for "DescriptionAutoTranslate" field.
  addTranslateInfoStructData(
    firestoreData,
    plan.hasDescriptionAutoTranslate() ? plan.descriptionAutoTranslate : null,
    'DescriptionAutoTranslate',
    forFieldValue,
  );

  // Handle nested data for "DescriptionCustomTranslate" field.
  addTranslateInfoStructData(
    firestoreData,
    plan.hasDescriptionCustomTranslate()
        ? plan.descriptionCustomTranslate
        : null,
    'DescriptionCustomTranslate',
    forFieldValue,
  );

  // Handle nested data for "SalesTypeAutoTranslate" field.
  addTranslateInfoStructData(
    firestoreData,
    plan.hasSalesTypeAutoTranslate() ? plan.salesTypeAutoTranslate : null,
    'SalesTypeAutoTranslate',
    forFieldValue,
  );

  // Handle nested data for "SalesTypeCustomTranslate" field.
  addTranslateInfoStructData(
    firestoreData,
    plan.hasSalesTypeCustomTranslate() ? plan.salesTypeCustomTranslate : null,
    'SalesTypeCustomTranslate',
    forFieldValue,
  );

  // Handle nested data for "TagNameAutoTranslate" field.
  addTranslateInfoStructData(
    firestoreData,
    plan.hasTagNameAutoTranslate() ? plan.tagNameAutoTranslate : null,
    'TagNameAutoTranslate',
    forFieldValue,
  );

  // Handle nested data for "TagNameCustomTranslate" field.
  addTranslateInfoStructData(
    firestoreData,
    plan.hasTagNameCustomTranslate() ? plan.tagNameCustomTranslate : null,
    'TagNameCustomTranslate',
    forFieldValue,
  );

  // Add any Firestore field values
  mapToFirestore(plan.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPlanListFirestoreData(
  List<PlanStruct>? plans,
) =>
    plans?.map((e) => getPlanFirestoreData(e, true)).toList() ?? [];
