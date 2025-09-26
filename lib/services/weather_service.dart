// lib/services/weather_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

class WeatherService {
  // OpenWeather endpoints
  static const _baseWeather = 'https://api.openweathermap.org/data/2.5/weather';
  static const _baseReverseGeo =
      'https://api.openweathermap.org/geo/1.0/reverse';

  // ✅ ใส่ API key ของคุณตรงนี้ (ทดสอบได้ทันที)
  // หมายเหตุ: อย่า commit key นี้ขึ้น repo สาธารณะ
  static const String _apiKey = 'db96a60b2969ef636df90cc5cd3d35a3';

  /// ดึงสภาพอากาศปัจจุบันจาก lat/lon
  /// จะพยายาม reverse geocoding เพื่อดึงชื่อสถานที่ (TH ถ้ามี)
  Future<Weather> getCurrentByLatLon(
    double lat,
    double lon, {
    String units = 'metric',
    String lang = 'th',
    Duration timeout = const Duration(seconds: 15),
  }) async {
    if (_apiKey.isEmpty) {
      throw Exception('Missing API key. Please set _apiKey in WeatherService.');
    }

    final weatherUri = Uri.parse(_baseWeather).replace(
      queryParameters: <String, String>{
        'lat': '$lat',
        'lon': '$lon',
        'units': units,
        'lang': lang,
        'appid': _apiKey,
      },
    );

    final reverseGeoUri = Uri.parse(_baseReverseGeo).replace(
      queryParameters: <String, String>{
        'lat': '$lat',
        'lon': '$lon',
        'limit': '1',
        'appid': _apiKey,
      },
    );

    // ยิง 2 คำขอพร้อมกัน (weather + reverse geocoding)
    final responses = await Future.wait<http.Response>([
      http.get(weatherUri).timeout(timeout),
      http.get(reverseGeoUri).timeout(timeout),
    ]);

    final weatherRes = responses[0];
    final geoRes = responses[1];

    // ตรวจ error ของ weather ก่อน (สำคัญสุด)
    if (weatherRes.statusCode != 200) {
      // ส่งข้อความ error ดิบกลับไปเพื่อ debug ง่าย
      throw Exception('HTTP ${weatherRes.statusCode}: ${weatherRes.body}');
    }

    // แปลงข้อมูลสภาพอากาศ
    final dynamic weatherJson = jsonDecode(weatherRes.body);
    final weather = Weather.fromJson(weatherJson as Map<String, dynamic>);

    // พยายามหาชื่อสถานที่จาก reverse geo (ภาษาไทยถ้ามี)
    String? placeName;
    if (geoRes.statusCode == 200) {
      final dynamic geoJson = jsonDecode(geoRes.body);
      if (geoJson is List && geoJson.isNotEmpty) {
        final m = geoJson.first as Map<String, dynamic>;
        final localNames = m['local_names'];
        if (localNames is Map<String, dynamic>) {
          placeName = (localNames['th'] as String?) ?? (m['name'] as String?);
        } else {
          placeName = m['name'] as String?;
        }
      }
    }

    // ถ้าได้ชื่อจาก geo ให้ใช้แทน name ใน weather
    return weather.copyWith(cityName: placeName ?? weather.cityName);
  }
}
