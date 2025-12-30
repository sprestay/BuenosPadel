import 'dart:convert';
import 'package:flutter/foundation.dart';

import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class CreatePaymentMethodCall {
  static Future<ApiCallResponse> call({
    String? url = '',
  }) async {
    final ffApiRequestBody = '''
{
  "return_url": "${escapeStringForJson(url)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'createPaymentMethod',
      apiUrl:
          'https://us-central1-grabz-f6982.cloudfunctions.net/yookassacreatepaymentmethod/create-payment-method',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetCardInfoCall {
  static Future<ApiCallResponse> call({
    String? paymentMethodId = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'getCardInfo',
      apiUrl:
          'https://us-central1-grabz-f6982.cloudfunctions.net/getPaymentMethod/payment-method/${paymentMethodId}',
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
}

class PaymentCall {
  static Future<ApiCallResponse> call({
    String? paymentMethodId = '',
    double? value,
    String? orderNumber = '',
    String? desk = '',
  }) async {
    final ffApiRequestBody = '''
{
  "value": "${value}",
  "payment_method_id": "${escapeStringForJson(paymentMethodId)}",
  "orderNumber": "${escapeStringForJson(orderNumber)}",
  "description": "${escapeStringForJson(desk)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'payment',
      apiUrl:
          'https://us-central1-grabz-f6982.cloudfunctions.net/payment/create-payment',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SendMessageNotificationCall {
  static Future<ApiCallResponse> call({
    String? name = '',
    int? telegramId,
  }) async {
    final ffApiRequestBody = '''
{
  "byWhom": "${escapeStringForJson(name)}",
  "telegramId": ${telegramId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'sendMessageNotification',
      apiUrl: 'https://app.buenospadel.ru/functions/v1/smsnotifications',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SendInviteNotificationCall {
  static Future<ApiCallResponse> call({
    int? telegramId,
  }) async {
    final ffApiRequestBody = '''
{
  "telegramId": ${telegramId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'sendInviteNotification',
      apiUrl: 'https://app.buenospadel.ru/functions/v1/gameinvite',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SendGameEndNotificationCall {
  static Future<ApiCallResponse> call({
    int? telegramId,
  }) async {
    final ffApiRequestBody = '''
{
  "telegramId": ${telegramId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'sendGameEndNotification',
      apiUrl: 'https://app.buenospadel.ru/functions/v1/gameend',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SendNotificationCall {
  static Future<ApiCallResponse> call({
    int? telegramId,
    String? text = '',
  }) async {
    final ffApiRequestBody = '''
{
  "telegramId": ${telegramId},
   "text": "${escapeStringForJson(text)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'sendNotification',
      apiUrl: 'https://app.buenospadel.ru/functions/v1/sendNotification',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class TelegramAuthCall {
  static Future<ApiCallResponse> call({
    String? initData = '',
  }) async {
    final ffApiRequestBody = '''
{
  "initData": "${escapeStringForJson(initData)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'telegramAuth',
      apiUrl: 'https://app.buenospadel.ru/functions/v1/telegramauth',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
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

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
