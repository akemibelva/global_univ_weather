import 'dart:convert'; // Untuk decode JSON
import 'package:http/http.dart' as http; // Package HTTP untuk request API
import 'package:global_univ_weather/model/country_model.dart'; // Model Country

class CountryService {
  /// Mengambil daftar semua negara dari REST API
  static Future<List<Country>> fetchAllCountries() async {
    try {
      // URL API Rest Countries dengan field yang dibutuhkan
      final url = Uri.parse(
          'https://restcountries.com/v3.1/all?fields=name,capital,cca2,population,region,latlng,flags');

      // Mengirim HTTP GET request
      final response = await http.get(url);

      // Debug: tampilkan status code
      print('Status code: ${response.statusCode}');

      // Debug: tampilkan snippet awal body response (maks 100 karakter)
      final snippetLength = response.body.length < 100 ? response.body.length : 100;
      print('Body snippet: ${response.body.substring(0, snippetLength)}');

      if (response.statusCode == 200) {
        // Jika request sukses, decode JSON
        final List data = jsonDecode(response.body);
        print('Jumlah negara: ${data.length}');

        // Mapping JSON menjadi list Country
        return data.map((json) => Country.fromJson(json)).toList();
      } else {
        // Jika status code bukan 200, lempar exception
        throw Exception('Gagal memuat data negara, status: ${response.statusCode}');
      }
    } catch (e) {
      // Tangani error jaringan / parsing
      print('Fetch error: $e');
      rethrow; // Lempar lagi error agar bisa ditangani di UI
    }
  }
}
