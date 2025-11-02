import 'dart:convert'; // Untuk decode JSON
import 'package:http/http.dart' as http; // HTTP request
import 'package:flutter_dotenv/flutter_dotenv.dart'; // Untuk membaca .env
import 'package:global_univ_weather/model/news_model.dart'; // Model News

class NewsService {
  // Ambil API Key dari file .env
  static final String _apiKey = dotenv.env['NEWSAPI_KEY'] ?? '';

  // Base URL NewsAPI
  static const String _baseUrl = 'https://newsapi.org/v2/top-headlines';

  /// 🔐 Validasi API Key
  static void _checkApiKey() {
    if (_apiKey.isEmpty || _apiKey == 'KEY_NOT_FOUND') {
      throw Exception('❌ API Key NewsAPI belum diatur di file .env');
    }
  }

  /// 📰 Ambil daftar berita berdasarkan kode negara (misal: 'id', 'us', 'jp')
  static Future<List<News>> fetchNewsByCountryCode(String countryCode) async {
    _checkApiKey(); // Pastikan API Key valid

    // Buat URL request dengan parameter country dan apiKey
    final url = Uri.parse('$_baseUrl?country=$countryCode&apiKey=$_apiKey');

    try {
      final response = await http.get(url); // Kirim GET request

      if (response.statusCode == 200) {
        // Jika sukses, decode JSON
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final articles = data['articles'] as List<dynamic>;

        // Mapping JSON menjadi list News
        return articles.map((json) => News.fromJson(json)).toList();
      } else if (response.statusCode == 401) {
        // Jika API Key salah / tidak valid
        throw Exception('API Key tidak valid. Periksa file .env Anda.');
      } else {
        // Error lain (misal 400, 500)
        throw Exception('Gagal memuat berita (Status ${response.statusCode}).');
      }
    } catch (e) {
      // Tangani error jaringan atau parsing
      throw Exception('Terjadi kesalahan jaringan atau parsing data: $e');
    }
  }
}
