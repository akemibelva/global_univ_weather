import 'dart:convert'; // Untuk decode JSON
import 'package:http/http.dart' as http; // HTTP request
import 'package:flutter_dotenv/flutter_dotenv.dart'; // Untuk membaca API key dari .env
import 'package:global_univ_weather/model/weather_model.dart'; // Model Weather
import 'package:global_univ_weather/model/forecast_model.dart'; // Model Forecast

class WeatherService {
  // Ambil API Key dari file .env
  static final String _apiKey = dotenv.env['OPENWEATHER_KEY'] ?? '';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5'; // Base URL API

  /// 🔐 Validasi API Key
  static void _checkApiKey() {
    if (_apiKey.isEmpty || _apiKey == 'KEY_NOT_FOUND') {
      throw Exception('❌ API Key OpenWeather belum diatur di file .env');
    }
  }

  /// 🌆 Fetch data cuaca berdasarkan nama kota
  static Future<Weather> fetchWeatherByCity(String cityName) async {
    _checkApiKey(); // Pastikan API Key ada
    final encodedCity = Uri.encodeComponent(cityName); // Encode agar aman untuk URL
    final url = Uri.parse('$_baseUrl/weather?q=$encodedCity&appid=$_apiKey&units=metric&lang=id');

    try {
      final response = await http.get(url); // Kirim GET request

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body); // Decode JSON
        return Weather.fromJson(data); // Mapping ke model Weather
      } else if (response.statusCode == 404) {
        throw Exception('Kota "$cityName" tidak ditemukan.');
      } else if (response.statusCode == 401) {
        throw Exception('API Key tidak valid. Silakan periksa file .env.');
      } else {
        throw Exception('Gagal memuat cuaca (Status ${response.statusCode}).');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e'); // Tangani error jaringan/parsing
    }
  }

  /// 📍 Fetch data cuaca berdasarkan koordinat (opsional)
  static Future<Weather> fetchWeatherByLatLon(double lat, double lon) async {
    _checkApiKey(); // Pastikan API Key ada
    final url = Uri.parse('$_baseUrl/weather?lat=$lat&lon=$lon&appid=$_apiKey&units=metric&lang=id');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Weather.fromJson(data);
      } else {
        throw Exception('Gagal memuat cuaca berdasarkan koordinat (${response.statusCode}).');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan jaringan: $e');
    }
  }

  /// 📅 Fetch perkiraan cuaca (forecast) berdasarkan koordinat
  static Future<List<Forecast>> fetchForecastByLatLon(double lat, double lon) async {
    final url = Uri.parse(
        'https://api.openweathermap.org/data/2.5/forecast?lat=$lat&lon=$lon&units=metric&appid=$_apiKey');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List list = data['list']; // Ambil daftar forecast
      return list.map((json) => Forecast.fromJson(json)).toList(); // Mapping ke model Forecast
    } else {
      throw Exception('Failed to load forecast'); // Tangani error
    }
  }
}
