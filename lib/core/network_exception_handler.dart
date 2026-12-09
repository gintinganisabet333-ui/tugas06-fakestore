import 'dart:async';
import 'package:dio/dio.dart';

class NetworkExceptionHandler {
  static bool isOffline(Object error) =>
      error is TimeoutException ||
      (error is DioException && error.type == DioExceptionType.connectionError);

  static String parseError(Object error) {
    if (error is TimeoutException) {
      return 'Tidak ada koneksi internet atau server tidak merespons. Periksa jaringan Anda.';
    }
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return 'Koneksi habis waktu (Timeout). Periksa kecepatan internet Anda.';
        case DioExceptionType.connectionError:
          return 'Tidak ada koneksi internet. Pastikan Wi-Fi atau data seluler aktif.';
        case DioExceptionType.badResponse:
          final code = error.response?.statusCode;
          return switch (code) {
            400 => 'Permintaan tidak valid (HTTP 400).',
            401 => 'Sesi tidak sah atau kedaluwarsa (HTTP 401).',
            404 => 'Data atau endpoint tidak ditemukan (HTTP 404).',
            500 || 502 || 503 => 'Terjadi gangguan pada server (HTTP $code).',
            _ => 'Server mengembalikan galat dengan kode status: $code.',
          };
        default:
          return 'Terjadi kesalahan jaringan yang tidak terduga.';
      }
    }
    return 'Terjadi kesalahan saat memproses data. Silakan coba lagi.';
  }
}