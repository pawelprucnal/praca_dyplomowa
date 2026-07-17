import 'dart:convert';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class GetESPDataCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'GetESPData',
      apiUrl: 'http://10.21.37.30',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic temperatura(dynamic response) => getJsonField(
        response,
        r'''$.temperature''',
      );
  static dynamic wilgotnosc(dynamic response) => getJsonField(
        response,
        r'''$.humidity''',
      );
  static dynamic cisnienie(dynamic response) => getJsonField(
        response,
        r'''$.pressure''',
      );
  static dynamic status(dynamic response) => getJsonField(
        response,
        r'''$.status''',
      );
}

class GetSensorDataCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'GetSensorData',
      apiUrl:
          'https://inzynierka-7ad42-default-rtdb.europe-west1.firebasedatabase.app/pomiary.json',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static double? wilgotnosc(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.hum''',
      ));
  static int? cisnienie(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pres''',
      ));
  static int? temperatura(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.temp''',
      ));
  static dynamic timestamp(dynamic response) => getJsonField(
        response,
        r'''$.timestamp''',
      );
}

class WyczyscArchwumPomiarowCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'WyczyscArchwumPomiarow',
      apiUrl:
          'https://inzynierka-7ad42-default-rtdb.europe-west1.firebasedatabase.app/pomiary.json',
      callType: ApiCallType.DELETE,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}
