import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:smart_pet_care/common/utils/constants.dart';
import 'package:dio/dio.dart';

// Dio can automatically transform a JSON response into Dart data

// Http mostly is manual , Dio have built-in like Built-in BaseOptions
class HttpUtil {
  late Dio dio;
  // 1. Create only one instance
  static final HttpUtil _instance = HttpUtil._internal();
  // 2. Always return that same instance
  factory HttpUtil() {
    return _instance;
  }
  // named constructor
  // _ is private
  // 3. The constructor used to create the instance
  HttpUtil._internal() {
    // BaseOptions is a configuration object that lets you define default settings for your Dio HTTP client. Instead of repeating the same URL prefix, headers, and timeout settings in every request, you configure them once.
    BaseOptions options = BaseOptions(
      //The common beginning of your API URLs.
      baseUrl: AppConstants.SERVER_API_URI,
      //connectTimeout = connecting to the server; receiveTimeout = waiting for response data.
      // The maximum time allowed for establishing a connection to the server.
      connectTimeout: const Duration(seconds: 10),
      //This limits how long Dio waits to receive data from the server.
      // the first request after a server restart is slower : the server downloads google's keys
      // to check the login , and on a slow network that alone took 12 s+ (15 s timed out)
      receiveTimeout: const Duration(seconds: 30),
      // Headers provide extra information about the request. Accept: the response format your app prefers. Authorization: credentials used to authenticate a request.
      headers: {},
      // This sets the default format of the request body.
      contentType: "application/json; charset=utf-8",
      // This tells Dio how to interpret the response data.
      responseType: ResponseType.json,
    );

    dio = Dio(options);
  }

  // the server checks the Firebase ID token , getIdToken() refreshes it when expired
  Future<Map<String, dynamic>?> getAuthorizationHeader() async {
    var headers = <String, dynamic>{};
    var accessToken = await FirebaseAuth.instance.currentUser?.getIdToken();
    if (accessToken != null && accessToken.isNotEmpty) {
      headers['Authorization'] = 'Bearer $accessToken';
    }
    return headers;
  }

  Future post(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    Options requestOptions = options ?? Options();
    requestOptions.headers = requestOptions.headers ?? {};

    Map<String, dynamic>? authorization = await getAuthorizationHeader();
    if (authorization != null) {
      // Adds all key/value pairs of [other] to this map. If a key of [other] is already in this map, its value is overwritten.
      requestOptions.headers!.addAll(authorization);
    }
    var response = await dio.post(
      // path — Where to send the request
      path,
      // data — What data to send
      data: data,
      // queryParameters — Extra information in the URL , EXP : https://example.com/api/pets?type=dog
      queryParameters: queryParameters,
      // options — Extra settings for the request
      options: requestOptions,
    );
    // To get the response data
    if (kDebugMode) {
      print(response.data["msg"]);
    }
    return response.data;
  }

  Future get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    Options requestOptions = options ?? Options();
    requestOptions.headers = requestOptions.headers ?? {};

    Map<String, dynamic>? authorization = await getAuthorizationHeader();
    if (authorization != null) {
      requestOptions.headers!.addAll(authorization);
    }
    var response = await dio.get(
      path,
      queryParameters: queryParameters,
      options: requestOptions,
    );
    return response.data;
  }

  Future put(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    Options requestOptions = options ?? Options();
    requestOptions.headers = requestOptions.headers ?? {};

    Map<String, dynamic>? authorization = await getAuthorizationHeader();
    if (authorization != null) {
      requestOptions.headers!.addAll(authorization);
    }
    var response = await dio.put(
      path,
      data: data,
      queryParameters: queryParameters,
      options: requestOptions,
    );
    return response.data;
  }

  Future delete(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    Options requestOptions = options ?? Options();
    requestOptions.headers = requestOptions.headers ?? {};

    Map<String, dynamic>? authorization = await getAuthorizationHeader();
    if (authorization != null) {
      requestOptions.headers!.addAll(authorization);
    }
    var response = await dio.delete(
      path,
      data: data,
      queryParameters: queryParameters,
      options: requestOptions,
    );
    return response.data;
  }
}

/*
Get : Retrieve Data
Post : Create , Submit data
Put : Update , Replace data
Delete : Remove data
*/

// Different between with and extends
// class Dog extends Animal, Swimming {} // Error
// class Dog extends Animal with Swimming, Walking {}

// dio.interceptors.add(InterceptorsWrapper(...)) lets you intercept a request or response before it continues.
// Dio automatically runs the relevant interceptor callbacks.
// onRequest checks outgoing requests, onResponse checks incoming successful responses, and onError handles failures. handler tells Dio what to do next.
// Should set up the interceptor first, then only do get , post ... , the request before adding the interceptor, that earlier request won't use it.
/*
dio.interceptors.add(
  InterceptorsWrapper(
    onRequest: (options, handler) {
      handler.next(options);
    },
    onResponse: (response, handler) {
      handler.next(response);
    },
    onError: (error, handler) {
      handler.next(error);
    },
  ),
);
*/
