// Model Country merepresentasikan data negara yang diambil dari API (misal dari restcountries.com)
class Country {
  // Deklarasi atribut utama negara
  final String countryName;   // Nama negara
  final String? capital;      // Nama ibu kota (nullable karena beberapa negara tidak punya data capital)
  final String countryCode;   // Kode negara (misalnya 'US' untuk Amerika Serikat)
  final int population;       // Jumlah penduduk
  final String region;        // Wilayah (contoh: Asia, Europe, Americas)
  final double latitude;      // Koordinat lintang (digunakan untuk lokasi peta/cuaca)
  final double longitude;     // Koordinat bujur
  final String flagsUrl;      // URL gambar bendera negara

  // Konstruktor utama untuk inisialisasi objek Country
  Country({
    required this.countryName,
    this.capital,
    required this.countryCode,
    required this.population,
    required this.region,
    required this.latitude,
    required this.longitude,
    required this.flagsUrl,
  });

  // Factory constructor untuk membuat objek Country dari data JSON
  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      // Mengambil nama negara dari field 'name' → 'common'
      // Contoh: {"name": {"common": "Indonesia"}}
      countryName: json['name']['common'] ?? '-',

      // Mengambil ibu kota dari array 'capital'
      // Jika ada, ambil elemen pertama; jika tidak, isi dengan '-'
      capital: (json['capital'] != null && (json['capital'] as List).isNotEmpty)
          ? json['capital'][0]
          : '-',

      // Kode negara dua huruf, contoh: 'ID', 'US'
      countryCode: json['cca2'] ?? '-',

      // Jumlah penduduk, kalau tidak ada diisi 0
      population: json['population'] ?? 0,

      // Wilayah utama (region) negara, misalnya: Asia, Europe
      region: json['region'] ?? '-',

      // Koordinat lintang dari array 'latlng'
      // Jika ada data, konversi menjadi double
      latitude: (json['latlng'] != null && (json['latlng'] as List).isNotEmpty)
          ? (json['latlng'][0] as num).toDouble()
          : 0.0,

      // Koordinat bujur dari elemen kedua array 'latlng'
      longitude: (json['latlng'] != null && (json['latlng'] as List).length > 1)
          ? (json['latlng'][1] as num).toDouble()
          : 0.0,

      // URL bendera negara dari field 'flags' → 'png'
      flagsUrl: json['flags']['png'] ?? '',
    );
  }
}
