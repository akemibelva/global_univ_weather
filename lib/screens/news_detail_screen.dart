import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Package untuk membuka link eksternal
import 'package:global_univ_weather/model/news_model.dart'; // Model News untuk menampung data berita

// Halaman detail berita
class NewsDetailScreen extends StatelessWidget {
  final News news; // Objek berita yang diterima dari halaman sebelumnya
  const NewsDetailScreen({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFe9f5db), // Warna background halaman
      appBar: AppBar(
        title: Text(news.titleNews ?? 'Detail Berita'), // Judul AppBar, fallback jika null
        backgroundColor: Color(0xFFe9f5db), // Warna AppBar sama dengan background
        // panah back otomatis muncul saat menggunakan Navigator.push
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16), // Memberi jarak di sekeliling konten
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Konten rata kiri
          children: [
            // Gambar berita, jika ada
            if (news.imageLink != null)
              Image.network(
                news.imageLink!, // URL gambar
                fit: BoxFit.cover, // Membuat gambar mengisi lebar container
                errorBuilder: (context, error, stackTrace) { // Jika gagal memuat gambar
                  return const Icon(Icons.broken_image, size: 100); // Tampilkan icon rusak
                },
              ),
            const SizedBox(height: 12), // Jarak antar widget

            // Judul berita
            Text(
              news.titleNews ?? '(Tanpa Judul)', // Jika judul null, tampilkan placeholder
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Sumber berita
            Text('Sumber: ${news.source}'), // Menampilkan sumber berita
            const SizedBox(height: 12),

            // Deskripsi berita
            Text(
              news.newsDesc ?? 'Deskripsi tidak tersedia.', // Jika deskripsi null
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            // Tombol untuk membuka link asli berita, jika ada
            if (news.link != null)
              ElevatedButton.icon(
                onPressed: () async {
                  final url = Uri.parse(news.link!); // Mengubah string menjadi URI
                  if (await canLaunchUrl(url)) { // Cek apakah URL bisa dibuka
                    await launchUrl(url, mode: LaunchMode.externalApplication);
                    // Membuka link di browser eksternal
                  }
                },
                icon: const Icon(Icons.link), // Icon tombol
                label: const Text('Baca di Sumber Asli'), // Label tombol
              ),
          ],
        ),
      ),
    );
  }
}
