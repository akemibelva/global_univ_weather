// Model Univ digunakan untuk merepresentasikan data universitas
// yang diambil dari API Hipolabs: https://universities.hipolabs.com/
class Univ {
  // =========================
  // 📦 Deklarasi atribut utama
  // =========================

  final String univName;        // Nama universitas
  final String country;         // Nama negara tempat universitas berada
  final String countCode;       // Kode negara (biasanya dua huruf, contoh: 'ID', 'US')
  final List<String> webPage;   // Daftar halaman web resmi universitas
  final List<String> domain;    // Daftar domain universitas (misalnya: ["ui.ac.id"])

  // =========================
  // 🏗️ Konstruktor utama
  // =========================
  Univ({
    required this.univName,
    required this.country,
    required this.countCode,
    required this.webPage,
    required this.domain,
  });

  // =========================
  // 🧩 Factory Constructor
  // =========================
  // Digunakan untuk membuat objek Univ dari data JSON yang dikirim oleh API.
  // Factory constructor ini mempermudah parsing JSON ke model Dart.
  factory Univ.fromJson(Map<String, dynamic> json) {
    // Pastikan struktur key sesuai dengan API Hipolabs:
    // Contoh URL: https://universities.hipolabs.com/search?country=Indonesia
    // Contoh struktur data:
    // {
    //   "alpha_two_code": "ID",
    //   "country": "Indonesia",
    //   "domains": ["ui.ac.id"],
    //   "name": "Universitas Indonesia",
    //   "web_pages": ["https://www.ui.ac.id/"]
    // }

    // Mengambil list web_pages dari JSON, jika null, buat list kosong.
    final webPagesList = (json['web_pages'] as List?) ?? [];

    // Mengambil list domains dari JSON, jika null, buat list kosong.
    final domainsList = (json['domains'] as List?) ?? [];

    // Membuat dan mengembalikan objek Univ berdasarkan data JSON
    return Univ(
      // Ambil nama universitas, jika tidak ada tampilkan default 'Unknown University'
      univName: json['name'] ?? 'Unknown University',

      // Ambil nama negara, jika null tampilkan 'Unknown Country'
      country: json['country'] ?? 'Unknown Country',

      // Ambil kode negara dua huruf, default 'XX' jika tidak tersedia
      countCode: json['alpha_two_code'] ?? 'XX',

      // Konversi setiap elemen list ke String
      webPage: webPagesList.map((e) => e.toString()).toList(),

      // Sama untuk domain
      domain: domainsList.map((e) => e.toString()).toList(),
    );
  }
}
