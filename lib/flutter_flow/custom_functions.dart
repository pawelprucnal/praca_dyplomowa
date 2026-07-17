import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/auth/custom_auth/auth_util.dart';

List<PomiarStruct>? parseFirebaseToPomiar(dynamic jsonResponse) {
  List<PomiarStruct> listaPomiarow = [];

  if (jsonResponse == null) return listaPomiarow;

  try {
    Map<String, dynamic> dataMap = Map<String, dynamic>.from(jsonResponse);

    dataMap.forEach((key, value) {
      if (value == null) return;

      var tempRaw = value['temperatura'];
      var czasRaw = value['timestamp']; // Zgodnie z kluczem w Firebase

      // Twarda bramka (brak czasu lub temperatury odrzuca ramkę)
      if (tempRaw == null || czasRaw == null) return;

      double temp = double.tryParse(tempRaw.toString()) ?? 0.0;
      int czas = int.tryParse(czasRaw.toString()) ?? 0;

      if (temp == 0.0 || czas == 0) return;

      double wilg =
          double.tryParse(value['wilgotnosc']?.toString() ?? '0') ?? 0.0;
      double cisn =
          double.tryParse(value['cisnienie']?.toString() ?? '0') ?? 0.0;

      DateTime czasData = DateTime.fromMillisecondsSinceEpoch(czas * 1000);

      // MAPOWANIE NA STRUKTURĘ FLUTTERFLOW
      // Nazwy po lewej (np. timestamp:) muszą w 100% zgadzać się z tymi w Data Types
      listaPomiarow.add(PomiarStruct(
        temperatura: temp,
        wilgotnosc: wilg,
        cisnienie: cisn,
        timestamp: czas, // Zmieniono na poprawne "timestamp" z literą m
        czasOdczytu:
            czasData, // Upewnij się, że masz to pole w Data Types (typ DateTime)
      ));
    });

    // Sortowanie dla wykresu HMI
    listaPomiarow.sort((a, b) {
      int czasA = a.timestamp ?? 0; // Zmieniono na "timestamp"
      int czasB = b.timestamp ?? 0; // Zmieniono na "timestamp"
      return czasA.compareTo(czasB);
    });

    return listaPomiarow;
  } catch (e) {
    print("Błąd struktury danych: $e");
    return listaPomiarow;
  }
}

DateTime? unixToDateTime(int? timestamp) {
// Zabezpieczenie przed brakiem danych (Sound Null Safety)
  if (timestamp == null) {
    return null;
  }

  // W ESP32 generujemy czas w sekundach.
  // Dart (i wiele innych języków wysokiego poziomu) wymaga milisekund,
  // dlatego mnożymy wartość przez 1000.
  return DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
}
