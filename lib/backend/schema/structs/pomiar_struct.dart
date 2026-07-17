// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PomiarStruct extends BaseStruct {
  PomiarStruct({
    double? temperatura,
    double? cisnienie,
    double? wilgotnosc,
    DateTime? czasOdczytu,
    int? timestamp,
  })  : _temperatura = temperatura,
        _cisnienie = cisnienie,
        _wilgotnosc = wilgotnosc,
        _czasOdczytu = czasOdczytu,
        _timestamp = timestamp;

  // "Temperatura" field.
  double? _temperatura;
  double get temperatura => _temperatura ?? 0.0;
  set temperatura(double? val) => _temperatura = val;

  void incrementTemperatura(double amount) =>
      temperatura = temperatura + amount;

  bool hasTemperatura() => _temperatura != null;

  // "Cisnienie" field.
  double? _cisnienie;
  double get cisnienie => _cisnienie ?? 0.0;
  set cisnienie(double? val) => _cisnienie = val;

  void incrementCisnienie(double amount) => cisnienie = cisnienie + amount;

  bool hasCisnienie() => _cisnienie != null;

  // "Wilgotnosc" field.
  double? _wilgotnosc;
  double get wilgotnosc => _wilgotnosc ?? 0.0;
  set wilgotnosc(double? val) => _wilgotnosc = val;

  void incrementWilgotnosc(double amount) => wilgotnosc = wilgotnosc + amount;

  bool hasWilgotnosc() => _wilgotnosc != null;

  // "CzasOdczytu" field.
  DateTime? _czasOdczytu;
  DateTime? get czasOdczytu => _czasOdczytu;
  set czasOdczytu(DateTime? val) => _czasOdczytu = val;

  bool hasCzasOdczytu() => _czasOdczytu != null;

  // "timestamp" field.
  int? _timestamp;
  int get timestamp => _timestamp ?? 0;
  set timestamp(int? val) => _timestamp = val;

  void incrementTimestamp(int amount) => timestamp = timestamp + amount;

  bool hasTimestamp() => _timestamp != null;

  static PomiarStruct fromMap(Map<String, dynamic> data) => PomiarStruct(
        temperatura: castToType<double>(data['Temperatura']),
        cisnienie: castToType<double>(data['Cisnienie']),
        wilgotnosc: castToType<double>(data['Wilgotnosc']),
        czasOdczytu: data['CzasOdczytu'] as DateTime?,
        timestamp: castToType<int>(data['timestamp']),
      );

  static PomiarStruct? maybeFromMap(dynamic data) =>
      data is Map ? PomiarStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'Temperatura': _temperatura,
        'Cisnienie': _cisnienie,
        'Wilgotnosc': _wilgotnosc,
        'CzasOdczytu': _czasOdczytu,
        'timestamp': _timestamp,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Temperatura': serializeParam(
          _temperatura,
          ParamType.double,
        ),
        'Cisnienie': serializeParam(
          _cisnienie,
          ParamType.double,
        ),
        'Wilgotnosc': serializeParam(
          _wilgotnosc,
          ParamType.double,
        ),
        'CzasOdczytu': serializeParam(
          _czasOdczytu,
          ParamType.DateTime,
        ),
        'timestamp': serializeParam(
          _timestamp,
          ParamType.int,
        ),
      }.withoutNulls;

  static PomiarStruct fromSerializableMap(Map<String, dynamic> data) =>
      PomiarStruct(
        temperatura: deserializeParam(
          data['Temperatura'],
          ParamType.double,
          false,
        ),
        cisnienie: deserializeParam(
          data['Cisnienie'],
          ParamType.double,
          false,
        ),
        wilgotnosc: deserializeParam(
          data['Wilgotnosc'],
          ParamType.double,
          false,
        ),
        czasOdczytu: deserializeParam(
          data['CzasOdczytu'],
          ParamType.DateTime,
          false,
        ),
        timestamp: deserializeParam(
          data['timestamp'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'PomiarStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PomiarStruct &&
        temperatura == other.temperatura &&
        cisnienie == other.cisnienie &&
        wilgotnosc == other.wilgotnosc &&
        czasOdczytu == other.czasOdczytu &&
        timestamp == other.timestamp;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([temperatura, cisnienie, wilgotnosc, czasOdczytu, timestamp]);
}

PomiarStruct createPomiarStruct({
  double? temperatura,
  double? cisnienie,
  double? wilgotnosc,
  DateTime? czasOdczytu,
  int? timestamp,
}) =>
    PomiarStruct(
      temperatura: temperatura,
      cisnienie: cisnienie,
      wilgotnosc: wilgotnosc,
      czasOdczytu: czasOdczytu,
      timestamp: timestamp,
    );
