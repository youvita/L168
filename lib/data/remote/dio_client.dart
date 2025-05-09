
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../interceptor/token_interceptor.dart';

class DioClient {

  Dio buildDioClient(String baseUrl) {
    final dio = Dio()..options = BaseOptions(baseUrl: baseUrl);
    dio.interceptors.addAll(
      [
        TokenInterceptor(),
        PrettyDioLogger(
            requestHeader: true,
            requestBody: true,
            responseBody: true,
            responseHeader: true,
            error: true,
            compact: true,
            maxWidth: 90),
        /*LoggyDioInterceptor(),*/
      ]
    );
    return dio;
  }

  Dio buildPublicDioClient(String baseUrl) {
    final dio = Dio()..options = BaseOptions(baseUrl: baseUrl);
    dio.interceptors.addAll(
        [
          PrettyDioLogger(
              requestHeader: true,
              requestBody: true,
              responseBody: true,
              responseHeader: true,
              error: true,
              compact: true,
              maxWidth: 90),
          /*LoggyDioInterceptor(),*/
        ]
    );
    return dio;
  }

}