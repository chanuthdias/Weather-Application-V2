// weather_service.dart
import 'package:dio/dio.dart';
import 'package:weather_app_v2/const.dart';
import 'package:weather_app_v2/model/weather_model.dart';

class WeatherService {
  final Dio dio = Dio();

  Future<WeatherData> getWeather(double lat, double lon) async {
    try {
      final response = await dio.get(
        API.weatherUrl,
        queryParameters: {
          'lat': lat,
          'lon': lon,
          'appid': API.apiKey,
          'units': 'metric', // for Celsius
        },
      );
      return WeatherData.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception('Failed to load weather: ${e.message}');
    }
  }

  Future<WeatherData> getWeatherByCityName(String cityName) async {
    try {
      // First get coordinates for the city name
      final geoResponse = await dio.get(
        API.geoUrl,
        queryParameters: {'q': cityName, 'limit': 1, 'appid': API.apiKey},
      );

      if (geoResponse.data == null || geoResponse.data.isEmpty) {
        throw Exception('Location not found');
      }

      final lat = geoResponse.data[0]['lat'];
      final lon = geoResponse.data[0]['lon'];

      // Then get weather for those coordinates
      return await getWeather(lat, lon);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        throw Exception('Location not found');
      } else {
        throw Exception('Failed to load weather: ${e.message}');
      }
    } catch (e) {
      throw Exception('Failed to process location data');
    }
  }

  // Optional: Add reverse geocoding if needed
  Future<String> getLocationName(double lat, double lon) async {
    try {
      final response = await dio.get(
        'http://api.openweathermap.org/geo/1.0/reverse',
        queryParameters: {
          'lat': lat,
          'lon': lon,
          'limit': 1,
          'appid': API.apiKey,
        },
      );

      if (response.data == null || response.data.isEmpty) {
        return 'Unknown Location';
      }

      return response.data[0]['name'] ?? 'Unknown Location';
    } catch (e) {
      return 'Unknown Location';
    }
  }
}
