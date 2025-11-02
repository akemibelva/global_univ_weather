// Import library Flutter utama untuk membuat UI
import 'package:flutter/material.dart';

// Import model yang berisi struktur data
import 'package:global_univ_weather/model/country_model.dart';  // Data negara
import 'package:global_univ_weather/model/weather_model.dart';  // Data cuaca
import 'package:global_univ_weather/model/news_model.dart';     // Data berita
import 'package:global_univ_weather/model/univ_model.dart';     // Data universitas

// Import service (lapisan API)
import 'package:global_univ_weather/services/weather_service.dart';  // Service API cuaca
import 'package:global_univ_weather/services/news_service.dart';     // Service API berita
import 'package:global_univ_weather/services/univ_service.dart';     // Service API universitas

// Import screen lain yang akan dipanggil dari halaman ini
import 'univ_detail_screen.dart';       // Halaman detail universitas
import 'news_detail_screen.dart';       // Halaman detail berita
import 'country_details_screen.dart';   // Halaman detail negara


// ================================================
// 🌍 DETAILSCREEN
// Menampilkan semua data terkait satu negara:
// 1️⃣ Info dasar negara
// 2️⃣ Cuaca saat ini
// 3️⃣ Berita terkini
// 4️⃣ Daftar universitas
// ================================================
class DetailScreen extends StatefulWidget {
  final Country country; // Data negara yang dikirim dari halaman sebelumnya

  const DetailScreen({super.key, required this.country});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

// =================================================
// 🧩 STATE CLASS
// Di sini proses fetch data dan tampilannya dilakukan
// =================================================
class _DetailScreenState extends State<DetailScreen> {
  // Future untuk menyimpan hasil panggilan API (asynchronous)
  late Future<Weather> _futureWeather;     // Data cuaca
  late Future<List<News>> _futureNews;     // Data berita
  late Future<List<Univ>> _futureUniv;     // Data universitas

  @override
  void initState() {
    super.initState();

    // Saat halaman pertama kali dimuat, langsung ambil data dari API

    // 🔹 Ambil data cuaca berdasarkan latitude & longitude
    _futureWeather = WeatherService.fetchWeatherByLatLon(
      widget.country.latitude,
      widget.country.longitude,
    );

    // 🔹 Ambil berita berdasarkan kode negara (ISO 2 huruf)
    _futureNews = NewsService.fetchNewsByCountryCode(
      widget.country.countryCode.toLowerCase(),
    );

    // 🔹 Ambil daftar universitas berdasarkan nama negara
    _futureUniv = UnivService.fetchUniversities(
      countryName: widget.country.countryName,
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.country; // Alias agar akses data negara lebih mudah

    return Scaffold(
      backgroundColor: const Color(0xFFe9f5db), // Warna dasar halaman

      appBar: AppBar(
        backgroundColor: const Color(0xFFe9f5db),
        title: Text('${c.countryName} Details'), // Judul di AppBar
      ),

      // Gunakan SingleChildScrollView agar halaman bisa digulir
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ====================================================
            // 🇨🇮 BAGIAN HEADER NEGARA
            // ====================================================
            Card(
              color: const Color(0xFF606c38),
              child: ListTile(
                // Gambar bendera negara
                leading: Image.network(
                  c.flagsUrl,
                  width: 60,
                  height: 40,
                  fit: BoxFit.cover,
                  // Jika gagal memuat gambar, tampilkan ikon default
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.flag, size: 40);
                  },
                ),
                textColor: Colors.white,
                title: Text(
                  c.countryName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('${c.capital ?? '-'} • ${c.region}'),

                // Klik untuk melihat detail negara lebih lengkap
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CountryDetailScreen(country: c),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),

            // ====================================================
            // 🌦 BAGIAN CUACA
            // ====================================================
            const Text(
              '🌦 Cuaca Saat Ini',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            // FutureBuilder digunakan untuk menunggu hasil dari API cuaca
            FutureBuilder<Weather>(
              future: _futureWeather,
              builder: (context, snapshot) {
                // Saat sedang memuat data
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                // Jika ada error
                else if (snapshot.hasError) {
                  return Text('⚠️ ${snapshot.error}');
                }
                // Jika tidak ada data
                else if (!snapshot.hasData) {
                  return const Text('Data cuaca tidak tersedia.');
                }
                // Jika berhasil mendapatkan data
                else {
                  final w = snapshot.data!; // Ambil data cuaca
                  return Card(
                    color: const Color(0xFF606c38),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: Image.network(
                        // Ikon cuaca dari OpenWeatherMap
                        'https://openweathermap.org/img/wn/${w.iconCode}@2x.png',
                        width: 50,
                        // Jika ikon gagal dimuat
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.cloud, size: 40);
                        },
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
            const SizedBox(height: 12),

            // ====================================================
            // 📰 BAGIAN BERITA TERKINI
            // ====================================================
            const Text(
              '📰 Berita Terkini',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            // FutureBuilder untuk menampilkan berita
            FutureBuilder<List<News>>(
              future: _futureNews,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Text('⚠️ ${snapshot.error}');
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Text('Tidak ada berita ditemukan.');
                } else {
                  final newsList = snapshot.data!;
                  // Ambil 3 berita teratas
                  return Column(
                    children: newsList.take(3).map((news) {
                      return Card(
                        color: const Color(0xFF606c38),
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        child: ListTile(
                          leading: news.imageLink != null
                          // Tampilkan gambar berita jika ada
                              ? Image.network(
                            news.imageLink!,
                            width: 60,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.broken_image, size: 60);
                            },
                          )
                          // Jika tidak ada gambar
                              : const Icon(Icons.article_outlined),
                          textColor: Colors.white,
                          title: Text(news.titleNews ?? '(Tanpa Judul)'),
                          subtitle: Text(news.source),

                          // Klik untuk buka halaman detail berita
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    NewsDetailScreen(news: news),
                              ),
                            );
                          },
                        ),
                      );
                    }).toList(),
                  );
                }
              },
            ),
            const SizedBox(height: 12),

            // ====================================================
            // 🎓 BAGIAN UNIVERSITAS
            // ====================================================
            const Text(
              '🎓 Daftar Universitas',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            // FutureBuilder untuk menampilkan daftar universitas
            FutureBuilder<List<Univ>>(
              future: _futureUniv,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Text('⚠️ ${snapshot.error}');
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Text('Tidak ada universitas ditemukan.');
                } else {
                  final univList = snapshot.data!;
                  // Tampilkan hanya 5 universitas pertama
                  return Column(
                    children: univList.take(5).map((univ) {
                      return Card(
                        color: const Color(0xFF606c38),
                        child: ListTile(
                          textColor: Colors.white,
                          title: Text(univ.univName),
                          subtitle: Text(univ.country),
                          trailing: const Icon(Icons.arrow_forward_ios, size: 14),

                          // Klik untuk melihat detail universitas
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    UnivDetailScreen(university: univ),
                              ),
                            );
                          },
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
