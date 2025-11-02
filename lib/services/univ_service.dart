import 'dart:convert'; // Untuk decode JSON
import 'package:http/http.dart' as http; // HTTP request
import 'package:global_univ_weather/model/univ_model.dart'; // Model Universitas

class UnivService {
  static const String _baseUrl = 'http://universities.hipolabs.com'; // Base URL API

  /// 🎓 Ambil daftar universitas berdasarkan nama negara (opsional)
  static Future<List<Univ>> fetchUniversities({String? countryName}) async {
    String url = '$_baseUrl/search'; // Endpoint search

    // Jika parameter countryName diberikan, tambahkan query ?country=
    if (countryName != null && countryName.isNotEmpty) {
      final encodedCountry = Uri.encodeComponent(countryName); // Encode agar aman untuk URL
      url += '?country=$encodedCountry';
    }

    try {
      final response = await http.get(Uri.parse(url)); // Kirim HTTP GET request

      if (response.statusCode == 200) {
        // Jika sukses, decode JSON menjadi list dynamic
        final List<dynamic> jsonList = jsonDecode(response.body);

        // Mapping JSON ke model Univ
        return jsonList.map((item) => Univ.fromJson(item)).toList();
      } else {
        // Jika status code bukan 200, lempar error
        throw Exception('Gagal memuat universitas (Status ${response.statusCode})');
      }
    } catch (e) {
      // Tangani error jaringan atau parsing
      throw Exception('Terjadi kesalahan jaringan atau parsing data: $e');
    }
  }

  /// 🌐 Ambil semua universitas tanpa filter negara (opsional)
  static Future<List<Univ>> fetchAllUniversities() async {
    return fetchUniversities(); // Panggil fetchUniversities tanpa parameter
  }
}
