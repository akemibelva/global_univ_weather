// Import package Flutter utama untuk membuat UI
import 'package:flutter/material.dart';

// Import package dotenv untuk membaca file .env (menyimpan API key, dsb)
import 'package:flutter_dotenv/flutter_dotenv.dart';

// Import file HomeScreen (halaman utama aplikasi)
import 'package:global_univ_weather/screens/home_screen.dart';


// ==============================
// 🏁 FUNGSI UTAMA (ENTRY POINT)
// ==============================

void main() async {
  // Wajib dipanggil sebelum menjalankan kode async yang berhubungan dengan Flutter
  // Tujuannya agar binding engine Flutter sudah siap sebelum operasi lain dilakukan.
  WidgetsFlutterBinding.ensureInitialized();

  // Memuat file .env yang berisi variabel lingkungan (environment variables)
  // Misalnya: API_KEY=xxxxxxxxxx
  // File .env disimpan di root project.
  await dotenv.load(fileName: ".env");

  // Menjalankan aplikasi Flutter utama
  runApp(const MyApp());
}


// ==============================
// 🌱 CLASS ROOT APLIKASI
// ==============================

// MyApp adalah widget utama (root) dari seluruh aplikasi Flutter.
// Bersifat Stateless karena tidak menyimpan state apa pun.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Fungsi build() akan dijalankan untuk menampilkan tampilan awal aplikasi.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Judul aplikasi (akan tampil di task manager atau di header di Android)
      title: 'Flutter Demo',

      // ==============================
      // 🎨 Tema aplikasi (warna global)
      // ==============================
      theme: ThemeData(
        // Menggunakan sistem warna yang dihasilkan dari satu warna dasar (seed)
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF283618)),

        // (Opsional) Tambahkan gaya global lainnya seperti fontFamily, textTheme, dsb.
      ),

      // ==============================
      // 🏠 Halaman utama aplikasi
      // ==============================
      // HomeScreen adalah layar pertama yang akan ditampilkan ketika aplikasi dijalankan.
      home: const HomeScreen(),
    );
  }
}
