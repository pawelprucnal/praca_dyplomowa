import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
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
      _HistoriaPomiarow = prefs
              .getStringList('ff_HistoriaPomiarow')
              ?.map((x) {
                try {
                  return PomiarStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _HistoriaPomiarow;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  List<PomiarStruct> _HistoriaPomiarow = [];
  List<PomiarStruct> get HistoriaPomiarow => _HistoriaPomiarow;
  set HistoriaPomiarow(List<PomiarStruct> value) {
    _HistoriaPomiarow = value;
    prefs.setStringList(
        'ff_HistoriaPomiarow', value.map((x) => x.serialize()).toList());
  }

  void addToHistoriaPomiarow(PomiarStruct value) {
    HistoriaPomiarow.add(value);
    prefs.setStringList('ff_HistoriaPomiarow',
        _HistoriaPomiarow.map((x) => x.serialize()).toList());
  }

  void removeFromHistoriaPomiarow(PomiarStruct value) {
    HistoriaPomiarow.remove(value);
    prefs.setStringList('ff_HistoriaPomiarow',
        _HistoriaPomiarow.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromHistoriaPomiarow(int index) {
    HistoriaPomiarow.removeAt(index);
    prefs.setStringList('ff_HistoriaPomiarow',
        _HistoriaPomiarow.map((x) => x.serialize()).toList());
  }

  void updateHistoriaPomiarowAtIndex(
    int index,
    PomiarStruct Function(PomiarStruct) updateFn,
  ) {
    HistoriaPomiarow[index] = updateFn(_HistoriaPomiarow[index]);
    prefs.setStringList('ff_HistoriaPomiarow',
        _HistoriaPomiarow.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInHistoriaPomiarow(int index, PomiarStruct value) {
    HistoriaPomiarow.insert(index, value);
    prefs.setStringList('ff_HistoriaPomiarow',
        _HistoriaPomiarow.map((x) => x.serialize()).toList());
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
