import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _Refresh = prefs.getInt('ff_Refresh') ?? _Refresh;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_backupUserCreation')) {
        try {
          final serializedData =
              prefs.getString('ff_backupUserCreation') ?? '{}';
          _backupUserCreation = UsercreationStruct.fromSerializableMap(
              jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _TAPsecretKey = prefs.getString('ff_TAPsecretKey') ?? _TAPsecretKey;
    });
    _safeInit(() {
      _ChargeID = prefs.getString('ff_ChargeID') ?? _ChargeID;
    });
    _safeInit(() {
      _ChargeURL = prefs.getString('ff_ChargeURL') ?? _ChargeURL;
    });
    _safeInit(() {
      _PaymentURL = prefs.getString('ff_PaymentURL') ?? _PaymentURL;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_userCartPlan')) {
        try {
          final serializedData = prefs.getString('ff_userCartPlan') ?? '{}';
          _userCartPlan =
              PlanStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      if (prefs.containsKey('ff_UploadResumePDFJSON')) {
        try {
          _UploadResumePDFJSON =
              jsonDecode(prefs.getString('ff_UploadResumePDFJSON') ?? '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _animationlink = prefs.getString('ff_animationlink') ?? _animationlink;
    });
    _safeInit(() {
      _currentUserRef =
          prefs.getString('ff_currentUserRef')?.ref ?? _currentUserRef;
    });
    _safeInit(() {
      _loginUserStatus =
          prefs.getString('ff_loginUserStatus') ?? _loginUserStatus;
    });
    _safeInit(() {
      _onboard = prefs.getString('ff_onboard') ?? _onboard;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_UserDataFlow')) {
        try {
          final serializedData = prefs.getString('ff_UserDataFlow') ?? '{}';
          _UserDataFlow =
              UserFlowStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  int _Refresh = 0;
  int get Refresh => _Refresh;
  set Refresh(int value) {
    _Refresh = value;
    prefs.setInt('ff_Refresh', value);
  }

  UsercreationStruct _UserCreation = UsercreationStruct();
  UsercreationStruct get UserCreation => _UserCreation;
  set UserCreation(UsercreationStruct value) {
    _UserCreation = value;
  }

  void updateUserCreationStruct(Function(UsercreationStruct) updateFn) {
    updateFn(_UserCreation);
  }

  UsercreationStruct _backupUserCreation = UsercreationStruct();
  UsercreationStruct get backupUserCreation => _backupUserCreation;
  set backupUserCreation(UsercreationStruct value) {
    _backupUserCreation = value;
    prefs.setString('ff_backupUserCreation', value.serialize());
  }

  void updateBackupUserCreationStruct(Function(UsercreationStruct) updateFn) {
    updateFn(_backupUserCreation);
    prefs.setString('ff_backupUserCreation', _backupUserCreation.serialize());
  }

  String _TAPsecretKey = '';
  String get TAPsecretKey => _TAPsecretKey;
  set TAPsecretKey(String value) {
    _TAPsecretKey = value;
    prefs.setString('ff_TAPsecretKey', value);
  }

  String _ChargeID = '';
  String get ChargeID => _ChargeID;
  set ChargeID(String value) {
    _ChargeID = value;
    prefs.setString('ff_ChargeID', value);
  }

  String _ChargeURL = '';
  String get ChargeURL => _ChargeURL;
  set ChargeURL(String value) {
    _ChargeURL = value;
    prefs.setString('ff_ChargeURL', value);
  }

  String _PaymentURL = '';
  String get PaymentURL => _PaymentURL;
  set PaymentURL(String value) {
    _PaymentURL = value;
    prefs.setString('ff_PaymentURL', value);
  }

  LocationListStruct _Locationlist = LocationListStruct();
  LocationListStruct get Locationlist => _Locationlist;
  set Locationlist(LocationListStruct value) {
    _Locationlist = value;
  }

  void updateLocationlistStruct(Function(LocationListStruct) updateFn) {
    updateFn(_Locationlist);
  }

  PlanStruct _userCartPlan = PlanStruct();
  PlanStruct get userCartPlan => _userCartPlan;
  set userCartPlan(PlanStruct value) {
    _userCartPlan = value;
    prefs.setString('ff_userCartPlan', value.serialize());
  }

  void updateUserCartPlanStruct(Function(PlanStruct) updateFn) {
    updateFn(_userCartPlan);
    prefs.setString('ff_userCartPlan', _userCartPlan.serialize());
  }

  dynamic _UploadResumePDFJSON;
  dynamic get UploadResumePDFJSON => _UploadResumePDFJSON;
  set UploadResumePDFJSON(dynamic value) {
    _UploadResumePDFJSON = value;
    prefs.setString('ff_UploadResumePDFJSON', jsonEncode(value));
  }

  String _animationlink =
      'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/talent-tribe-bmgk15/assets/tdk51psftwb4/Animation_-_1734592303579_(1).json';
  String get animationlink => _animationlink;
  set animationlink(String value) {
    _animationlink = value;
    prefs.setString('ff_animationlink', value);
  }

  DocumentReference? _currentUserRef;
  DocumentReference? get currentUserRef => _currentUserRef;
  set currentUserRef(DocumentReference? value) {
    _currentUserRef = value;
    value != null
        ? prefs.setString('ff_currentUserRef', value.path)
        : prefs.remove('ff_currentUserRef');
  }

  String _loginUserStatus = 'Email';
  String get loginUserStatus => _loginUserStatus;
  set loginUserStatus(String value) {
    _loginUserStatus = value;
    prefs.setString('ff_loginUserStatus', value);
  }

  String _onboard = 'start';
  String get onboard => _onboard;
  set onboard(String value) {
    _onboard = value;
    prefs.setString('ff_onboard', value);
  }

  String _ClearData = 'clear';
  String get ClearData => _ClearData;
  set ClearData(String value) {
    _ClearData = value;
  }

  String _phoneVerificationCode = '';
  String get phoneVerificationCode => _phoneVerificationCode;
  set phoneVerificationCode(String value) {
    _phoneVerificationCode = value;
  }

  String _afterLoginPopupStatus = 'show';
  String get afterLoginPopupStatus => _afterLoginPopupStatus;
  set afterLoginPopupStatus(String value) {
    _afterLoginPopupStatus = value;
  }

  UserFlowStruct _UserDataFlow = UserFlowStruct();
  UserFlowStruct get UserDataFlow => _UserDataFlow;
  set UserDataFlow(UserFlowStruct value) {
    _UserDataFlow = value;
    prefs.setString('ff_UserDataFlow', value.serialize());
  }

  void updateUserDataFlowStruct(Function(UserFlowStruct) updateFn) {
    updateFn(_UserDataFlow);
    prefs.setString('ff_UserDataFlow', _UserDataFlow.serialize());
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
