import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class DioClient {
  late final Dio _dio;

  DioClient() {
    // [INPUT] Konfigurasi terpusat
    _dio = Dio(
      BaseOptions(
        baseUrl: 'https://fakestoreapi.com',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // [PROSES] Interceptor: simulasi header versi + logging + waktu eksekusi
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers['X-App-Version'] = '1.0.0';
          options.extra['startTime'] = DateTime.now().millisecondsSinceEpoch;
          debugPrint('➡️ [HTTP ${options.method}] ${options.uri}');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          final ms = _elapsed(response.requestOptions);
          debugPrint(
              '✅ [STATUS ${response.statusCode}] ${response.requestOptions.path} (${ms}ms)');
          return handler.next(response);
        },
        onError: (DioException err, handler) {
          final ms = _elapsed(err.requestOptions);
          debugPrint(
              '❌ [DIO ERROR ${err.response?.statusCode ?? '-'}] ${err.type} ${err.requestOptions.path} (${ms}ms)');
          return handler.next(err);
        },
      ),
    );
  }

  int _elapsed(RequestOptions o) {
    final start = o.extra['startTime'] as int?;
    return start == null ? 0 : DateTime.now().millisecondsSinceEpoch - start;
  }

  Dio get client => _dio;
}
