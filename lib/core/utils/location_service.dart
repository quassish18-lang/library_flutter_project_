import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

class LocationException implements Exception {
  final String message;

  const LocationException(this.message);

  @override
  String toString() => message;
}

class LocationService {
  /// جلب الإحداثيات الحالية مع التحقق من تفعيل الـ GPS ومنح الصلاحيات
  static Future<Position> getCurrentLocation() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw const LocationException(
        'خدمة الموقع (GPS) مغلقة، يرجى تفعيلها من إعدادات الجهاز',
      );
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw const LocationException(
          'تم رفض صلاحية الوصول إلى الموقع',
        );
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw const LocationException(
        'صلاحية الموقع مرفوضة بشكل دائم، يرجى تفعيلها من إعدادات التطبيق',
      );
    }

    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );
  }

  /// تحويل الإحداثيات إلى عنوان نصي بالعربية (Reverse Geocoding)
  static Future<String?> getAddressFromCoordinates(
    double lat,
    double lng,
  ) async {
    try {
      // ننشئ نسخة Dio مستقلة حتى لا تمر عبر MockInterceptor أو baseUrl
      final dio = Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 6),
          receiveTimeout: const Duration(seconds: 6),
          headers: {
            'Accept': 'application/json',
            if (!kIsWeb) 'User-Agent': 'LibraryBorrowerApp/1.0',
          },
        ),
      );

      final response = await dio.get(
        'https://nominatim.openstreetmap.org/reverse',
        queryParameters: {
          'format': 'jsonv2',
          'lat': lat,
          'lon': lng,
          'accept-language': 'ar',
        },
      );

      final data = response.data;
      if (data is Map<String, dynamic>) {
        final addr = data['address'];
        if (addr is Map<String, dynamic>) {
          String? firstOf(List<String> keys) {
            for (final key in keys) {
              final value = addr[key]?.toString().trim();
              if (value != null && value.isNotEmpty) return value;
            }
            return null;
          }

          final city = firstOf(['city', 'town', 'village', 'state']);
          final area =
              firstOf(['suburb', 'neighbourhood', 'quarter', 'city_district']);
          final road = firstOf(['road', 'pedestrian', 'street']);

          final parts = <String>[];
          for (final p in [city, area, road]) {
            if (p != null && !parts.contains(p)) {
              parts.add(p);
            }
          }
          if (parts.isNotEmpty) {
            return parts.join(' - ');
          }
        }

        final displayName = data['display_name']?.toString().trim();
        if (displayName != null && displayName.isNotEmpty) {
          return displayName;
        }
      }
    } catch (_) {
      // في حال تعذّر الوصول للخدمة يرجع null ليُستخدم النص البديل
    }
    return null;
  }
}