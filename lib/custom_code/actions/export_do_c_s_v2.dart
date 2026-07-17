// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert';
import 'dart:typed_data';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb; // Flaga detekcji środowiska

Future exportDoCSV2(List<PomiarStruct>? listaPomiarow) async {
  // Zabezpieczenie przed wywołaniem na pustym buforze
  if (listaPomiarow == null || listaPomiarow.isEmpty) {
    print("Bufor jest pusty, przerywam eksport.");
    return;
  }

  try {
    StringBuffer csvBuffer = StringBuffer();
    // Generowanie nagłówków zgodnych z arkuszami kalkulacyjnymi
    csvBuffer
        .writeln("Data i czas,Temperatura (°C),Cisnienie (hPa),Wilgotnosc (%)");

    // Serializacja wektorów
    for (var pomiar in listaPomiarow) {
      String data = pomiar.czasOdczytu?.toString() ?? "Brak danych";
      String temp = pomiar.temperatura?.toString() ?? "0.0";
      String cisn = pomiar.cisnienie?.toString() ?? "0.0";
      String wilg = pomiar.wilgotnosc?.toString() ?? "0.0";

      csvBuffer.writeln("$data,$temp,$cisn,$wilg");
    }

    final List<int> bytes = utf8.encode(csvBuffer.toString());
    final Uint8List uint8list = Uint8List.fromList(bytes);

    // ROZGAŁĘZIENIE LOGIKI (Platform Branching)
    if (kIsWeb) {
      // Maszyna wirtualna Web (Test Mode / Przeglądarka) - ciche pobieranie
      await FileSaver.instance.saveFile(
        name: 'raport_pomiary',
        bytes: uint8list,
        ext: 'csv',
        mimeType: MimeType.csv,
      );
    } else {
      // Aplikacja Natywna (Android APK / iOS) - wymuszenie okna wyboru folderu
      await FileSaver.instance.saveAs(
        name: 'raport_pomiary',
        bytes: uint8list,
        ext: 'csv',
        mimeType: MimeType.csv,
      );
    }

    print("Zapis pliku zakończony pomyślnie.");
  } catch (e) {
    print("Krytyczny błąd generatora CSV: $e");
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
