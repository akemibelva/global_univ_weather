# global_univ_weather
Aplikasi ini adalah aplikasi yang berfungsi sebagai portal informasi atau agregator data yang menyajikan berbagai jenis data kepada pengguna.

## Fitur Utama yang Diperkirakan
aplikasi ini kemungkinan besar memiliki fitur-fitur berikut:
1. Informasi Negara (Country): Menampilkan data atau detail tentang berbagai negara.
2. Ramalan Cuaca (Forecast/Weather): Menyajikan prakiraan dan informasi cuaca.
3. Berita (News): Menampilkan berita-berita terkini.
4. Informasi Universitas (Univ): Menyediakan detail atau daftar universitas.

## Penjelasan File per Dart
Struktur proyek Anda membagi fungsionalitas aplikasi menjadi tiga kategori utama: Model (Struktur Data), Screens (Antarmuka Pengguna), dan Services (Pengambilan Data).

1. Folder model (Definisi Data)
File-file di sini berfungsi sebagai cetak biru untuk data yang akan digunakan di seluruh aplikasi. Mereka mendefinisikan bagaimana data mentah dari API akan dipetakan (map) menjadi objek Dart yang terstruktur dan mudah digunakan.
- country_model.dart: Mendefinisikan struktur data lengkap untuk objek Negara (misalnya, nama negara, ibu kota, URL bendera, dll.).
- forecast_model.dart: Mendefinisikan struktur data untuk data Prakiraan Cuaca (misalnya, data cuaca per jam atau per hari).
- news_model.dart: Mendefinisikan struktur data untuk objek Berita (misalnya, judul, konten, tanggal publikasi, sumber).
- univ_model.dart: Mendefinisikan struktur data untuk informasi Universitas (misalnya, nama universitas, domain, negara).
- weather_model.dart: Mendefinisikan struktur data untuk data Cuaca saat ini (misalnya, suhu, kelembapan, kondisi cuaca).

2. Folder screens (Antarmuka Pengguna/UI)
File-file ini adalah halaman atau widget yang dilihat dan diinteraksikan oleh pengguna. Mereka bertanggung jawab untuk menampilkan data yang diterima dari lapisan Service.
- country_details_screen.dart: Halaman yang menampilkan detail spesifik tentang satu Negara yang dipilih pengguna.
- data_screen.dart: Berdasarkan implementasi home_screen.dart yang kita lihat, file ini kemungkinan adalah halaman detail generik (DetailScreen) yang akan digunakan untuk menampilkan informasi lebih lanjut (seperti daftar Universitas dan Prakiraan Cuaca) setelah sebuah Negara dipilih.
- home_screen.dart: Halaman utama aplikasi. Halaman ini menampilkan daftar Negara dan menyediakan fungsi pencarian (seperti yang sudah kita analisis).
- news_detail_screen.dart: Halaman yang menampilkan konten lengkap dari satu Berita yang dipilih.
- univ_detail_screen.dart: Halaman yang menampilkan detail spesifik mengenai satu Universitas.

3. Folder services (Pengambilan Data/Logika Bisnis)
File-file ini adalah lapisan di mana komunikasi data dengan dunia luar (API) terjadi. Mereka menangani permintaan data dari Screens dan mengembalikan data yang sudah diproses.
- country_service.dart: Berisi semua fungsi yang diperlukan untuk mengambil data Negara dari API eksternal dan mengubahnya menjadi objek CountryModel.
- news_service.dart: Bertanggung jawab untuk mengambil data Berita dari API dan memprosesnya menjadi objek NewsModel.
- univ_service.dart: Bertanggung jawab untuk mengambil data Universitas dari API. Fungsi di sini kemungkinan menerima kode negara sebagai parameter.
- weather_service.dart: Bertanggung jawab untuk mengambil data Cuaca dan Prakiraan dari API (mungkin berdasarkan koordinat atau nama ibu kota).

4. File Utama
main.dart: Ini adalah titik masuk (entry point) aplikasi. File ini berisi fungsi main() yang memulai aplikasi (runApp()) dan biasanya mengatur widget awal aplikasi (kemungkinan besar HomeScreen) serta tema aplikasi secara keseluruhan.

## Cara kerja aplikasi 
1. pada saat awal masuk aplikasi, nanti akan ada homescreen yang menampilkan banyak negara serta search untuk mencari negara.
2. Ketika salah satu negara di klik, akan masuk ke halaman diaman itu adalah datascreen, menampilkan itu negara apa, cuacanya bagaimana disana, berita di negara tersebut, dana universitas apa saja yang ada disana.
3. Lalu, untuk lebih detilnya, anda bisa klik negara yang ada di bagian atas halaman datascreen, lalu bisa pindah ke halaman detil negara tersebut, beserta cuaca dana perkiraan cuaca di negara tersebut per 3 jam nya .
4. Kembali ke halaman datascreen, kalau klik berita yang muncul, nanti bisa muncul ke halamn mengenai detil berita itu, bahkan ada link ke website berita itu, contoh di negarfa united states nanti ada beritanya muncul.
5. Lalu setelah itu, kembali ke halaman datascreen lagi, bagian universitas, bisa di klik untuk menampilkan detil univesitas, lalu akan muncul link ke website universitas tersebut juga.

Sekian penjelasan aplikasi ini, terima kasih.
