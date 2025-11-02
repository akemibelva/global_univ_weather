import 'package:flutter/material.dart';
import 'package:global_univ_weather/model/country_model.dart';
import 'package:global_univ_weather/services/country_service.dart';
import 'data_screen.dart';

/// Widget utama (HomeScreen) yang menampilkan daftar negara.
/// Pengguna bisa mencari negara berdasarkan nama atau ibu kota.
class HomeScreen extends StatefulWidget {
  // Warna AppBar dan latar belakang dapat dikustomisasi dari luar.
  final Color appBarColor;
  final Color backgroundColor;

  const HomeScreen({
    super.key,
    this.appBarColor = const Color(0xFF606c38),
    this.backgroundColor = const Color(0xFFe9f5db),
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Future untuk memuat semua data negara dari API
  late Future<List<Country>> _futureCountries;

  // Controller untuk mengelola teks pencarian
  final TextEditingController _searchController = TextEditingController();

  // Menyimpan daftar negara yang difilter berdasarkan input pengguna
  List<Country> _filteredCountries = [];

  @override
  void initState() {
    super.initState();

    // Panggil service untuk mengambil semua negara saat pertama kali halaman dimuat
    _futureCountries = CountryService.fetchAllCountries();

    // Setelah data negara diambil, simpan ke variabel _filteredCountries
    _futureCountries.then((countries) {
      _filteredCountries = countries;
    });
  }

  /// Fungsi untuk memfilter hasil pencarian berdasarkan input teks
  void _filterResults(String query) {
    setState(() {
      _filteredCountries = _filteredCountries
          .where((c) =>
      // Filter berdasarkan nama negara
      c.countryName.toLowerCase().contains(query.toLowerCase()) ||
          // Atau berdasarkan ibu kota
          (c.capital ?? '').toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      widget.backgroundColor, // Mengatur warna latar belakang utama

      // ------------------ BAGIAN APPBAR ------------------
      appBar: AppBar(
        titleTextStyle: const TextStyle(color: Colors.white, fontSize: 25),
        title: const Text('🌍 Global University with Weather Forecast'),
        centerTitle: true,
        backgroundColor: widget.appBarColor, // Mengatur warna AppBar
      ),

      // ------------------ BAGIAN BODY ------------------
      body: Column(
        children: [
          // --- Kotak pencarian (search bar) ---
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: 'Cari negara...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged:
              _filterResults, // Jalankan fungsi filter setiap kali teks berubah
            ),
          ),

          // --- Daftar negara yang diambil dari API ---
          Expanded(
            child: FutureBuilder<List<Country>>(
              future: _futureCountries,
              builder: (context, snapshot) {
                // 1️⃣ Tampilkan loading indicator saat data masih dimuat
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                // 2️⃣ Jika terjadi error saat ambil data
                else if (snapshot.hasError) {
                  return Center(
                      child: Text(
                          '⚠️ Error ambil negara: ${snapshot.error}'));
                }

                // 3️⃣ Jika data kosong
                else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Tidak ada data negara.'));
                }

                // 4️⃣ Jika data berhasil dimuat
                else {
                  final countries = _filteredCountries.isEmpty
                      ? snapshot.data! // jika belum difilter
                      : _filteredCountries; // jika sudah difilter

                  // ListView menampilkan daftar negara
                  return ListView.builder(
                    itemCount: countries.length,
                    itemBuilder: (context, index) {
                      final country = countries[index];
                      return Card(
                        color: const Color(0xFF606c38),
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        child: ListTile(
                          // --- Gambar bendera negara ---
                          leading: Image.network(
                            country.flagsUrl,
                            width: 50,
                            height: 35,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.flag_outlined),
                          ),

                          // --- Teks di dalam list ---
                          textColor: Colors.white,
                          title: Text(country.countryName),
                          subtitle: Text(country.capital ?? '-'),
                          trailing: const Icon(Icons.arrow_forward_ios,
                              size: 16),

                          // --- Aksi saat diklik ---
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailScreen(
                                    country:
                                    country), // Navigasi ke halaman detail
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
