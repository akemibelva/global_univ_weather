import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Package untuk membuka link eksternal
import 'package:global_univ_weather/model/univ_model.dart'; // Model Universitas
import 'package:global_univ_weather/services/weather_service.dart'; // Service untuk mengambil data cuaca

// Halaman detail universitas
class UnivDetailScreen extends StatefulWidget {
  final Univ university; // Objek universitas yang diterima dari halaman sebelumnya
  const UnivDetailScreen({super.key, required this.university});

  @override
  State<UnivDetailScreen> createState() => _UnivDetailScreenState();
}

class _UnivDetailScreenState extends State<UnivDetailScreen> {
  String? _weatherInfo; // Menyimpan info cuaca sementara

  @override
  void initState() {
    super.initState();
    _fetchWeather(); // Memanggil fungsi fetch cuaca saat halaman pertama kali dibuat
  }

  // Fungsi untuk mengambil data cuaca berdasarkan negara universitas
  Future<void> _fetchWeather() async {
    final weather = await WeatherService.fetchWeatherByCity(widget.university.country);
    setState(() {
      // Mengupdate state dengan info cuaca: deskripsi + temperatur
      _weatherInfo =
      '${weather.description}, ${weather.temperature.toStringAsFixed(1)}°C';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFe9f5db), // Warna background halaman
      appBar: AppBar(
        title: Text(widget.university.univName), // Judul AppBar: nama universitas
        backgroundColor: Color(0xFFe9f5db), // Warna AppBar sama dengan background
      ),
      body: Padding(
        padding: const EdgeInsets.all(16), // Memberi jarak di sekeliling konten
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Konten rata kiri
          children: [
            // Nama universitas
            Text(
              widget.university.univName,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10), // Jarak antar widget

            // Negara universitas
            Text('Negara: ${widget.university.country}'),
            const SizedBox(height: 10),

            // Informasi cuaca, sementara menampilkan 'Memuat...' jika data belum ada
            Text('Cuaca: ${_weatherInfo ?? 'Memuat...'}'),
            const SizedBox(height: 20),

            // Tombol untuk membuka situs web universitas
            ElevatedButton.icon(
              onPressed: () async {
                final url = Uri.parse(widget.university.webPage.first); // Ambil link pertama
                if (await canLaunchUrl(url)) { // Cek apakah URL bisa dibuka
                  await launchUrl(
                    url,
                    mode: LaunchMode.externalApplication, // Buka di browser eksternal
                  );
                }
              },
              icon: const Icon(Icons.public), // Icon globe
              label: const Text('Kunjungi Situs Universitas'), // Label tombol
            ),
          ],
        ),
      ),
    );
  }
}
