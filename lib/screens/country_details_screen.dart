// Import paket Flutter untuk membuat UI
import 'package:flutter/material.dart';

// Import model yang dibutuhkan
import 'package:global_univ_weather/model/country_model.dart';   // Model data negara
import 'package:global_univ_weather/model/weather_model.dart';   // Model data cuaca saat ini
import 'package:global_univ_weather/model/forecast_model.dart';  // Model data prakiraan cuaca
import 'package:global_univ_weather/services/weather_service.dart'; // Service untuk memanggil API cuaca


// ==============================================
// 🌍 CountryDetailScreen: Halaman detail negara
// ==============================================
class CountryDetailScreen extends StatefulWidget {
  final Country country; // Data negara yang dikirim dari halaman sebelumnya

  const CountryDetailScreen({
    super.key,
    required this.country,
  });

  @override
  State<CountryDetailScreen> createState() => _CountryDetailScreenState();
}

// ==============================================
// 🧩 State dari CountryDetailScreen
// ==============================================
class _CountryDetailScreenState extends State<CountryDetailScreen> {
  // Future untuk menyimpan data cuaca saat ini dan prakiraan cuaca
  late Future<Weather> _futureWeather;
  late Future<List<Forecast>> _futureForecast;

  @override
  void initState() {
    super.initState();

    // Saat halaman pertama kali dibuka, langsung ambil data cuaca dan forecast
    // berdasarkan koordinat (latitude, longitude) dari negara yang dikirim
    _futureWeather = WeatherService.fetchWeatherByLatLon(
      widget.country.latitude,
      widget.country.longitude,
    );

    _futureForecast = WeatherService.fetchForecastByLatLon(
      widget.country.latitude,
      widget.country.longitude,
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.country; // Shortcut agar lebih mudah akses data negara

    return Scaffold(
      backgroundColor: const Color(0xFFe9f5db), // Warna latar belakang halaman

      appBar: AppBar(
        title: Text('${c.countryName} Details'),
        backgroundColor: const Color(0xFFe9f5db),
      ),

      // Gunakan SingleChildScrollView agar halaman bisa digulir ke bawah
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==========================
            // 🇨🇮 Bagian Header Negara
            // ==========================
            Center(
              child: Image.network(
                c.flagsUrl, // URL gambar bendera negara
                width: 120,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),

            // Nama negara
            Text(
              c.countryName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Informasi dasar negara
            Text('Ibu Kota: ${c.capital ?? '-'}',
                style: const TextStyle(fontSize: 16)),
            Text('Kode Negara: ${c.countryCode}',
                style: const TextStyle(fontSize: 16)),
            Text('Wilayah: ${c.region}', style: const TextStyle(fontSize: 16)),
            Text('Populasi: ${c.population}',
                style: const TextStyle(fontSize: 16)),

            const SizedBox(height: 16),

            // ==========================
            // 🌦 Cuaca Saat Ini
            // ==========================
            const Text(
              '🌦 Cuaca Saat Ini',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            // FutureBuilder: menampilkan data dari Future (async)
            FutureBuilder<Weather>(
              future: _futureWeather,
              builder: (context, snapshot) {
                // Saat masih loading data dari API
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                // Jika terjadi error saat fetch data
                else if (snapshot.hasError) {
                  return Text('⚠️ ${snapshot.error}');
                }
                // Jika data kosong
                else if (!snapshot.hasData) {
                  return const Text('Data cuaca tidak tersedia.');
                }
                // Jika data berhasil diambil
                else {
                  final w = snapshot.data!; // Ambil data cuaca

                  // Tampilkan dalam bentuk kartu (Card)
                  return Card(
                    color: const Color(0xFF606c38), // Warna latar kartu
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      // Gambar ikon cuaca dari OpenWeatherMap
                      leading: Image.network(
                        'https://openweathermap.org/img/wn/${w.iconCode}@2x.png',
                        width: 50,
                      ),
                      textColor: Colors.white,
                      title: Text('${w.temperature}°C, ${w.description}'),
                      subtitle: Text(
                        'Kelembapan: ${w.humidity}% • Angin: ${w.windSpeed} m/s',
                      ),
                    ),
                  );
                }
              },
            ),

            const SizedBox(height: 16),

            // ==========================
            // 📅 Prakiraan Cuaca (Forecast)
            // ==========================
            const Text(
              '📅 Perkiraan Cuaca per 3 Jam',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            // FutureBuilder untuk menampilkan list prakiraan cuaca
            FutureBuilder<List<Forecast>>(
              future: _futureForecast,
              builder: (context, snapshot) {
                // Saat masih loading
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                // Jika error
                else if (snapshot.hasError) {
                  return Text('⚠️ ${snapshot.error}');
                }
                // Jika tidak ada data
                else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Text('Data prakiraan cuaca tidak tersedia.');
                }
                // Jika data berhasil diambil
                else {
                  final forecastList = snapshot.data!;
                  // Ambil 5 data pertama dari forecast (misal untuk ringkasan)
                  final first5 = forecastList.take(5).toList();

                  // Menampilkan setiap item forecast dalam bentuk kartu
                  return Column(
                    children: first5.map((f) {
                      return Card(
                        color: const Color(0xFF606c38),
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        child: ListTile(
                          leading: Image.network(
                            'https://openweathermap.org/img/wn/${f.iconCode}@2x.png',
                            width: 50,
                          ),
                          textColor: Colors.white,
                          title: Text(
                            '${f.temperature.toStringAsFixed(1)}°C, ${f.description}',
                          ),
                          // Menampilkan waktu prakiraan (dikonversi ke waktu lokal)
                          subtitle: Text('${f.date.toLocal()}'),
                        ),
                      );
                    }).toList(),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
