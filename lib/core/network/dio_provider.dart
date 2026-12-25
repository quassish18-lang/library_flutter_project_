import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'mock_interceptor.dart';

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
receiveTimeout: const Duration(seconds: 10),
      baseUrl: 'http://10.0.2.2:8000/api/v1', // للـ Emulator المحلي
      headers: {
        'Accept': 'application/json',
        'Accept-Language': 'ar',
      },
    ),
  );

  const useMockData = true; // غيّرها إلى false وقت الربط مع الباك إند الحقيقي
  if (useMockData) {
    dio.interceptors.add(MockInterceptor());
  }

  return dio;
});