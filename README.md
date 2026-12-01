# Nurul Quran App

Aplikasi mobile Al-Qur'an berbasis **Flutter** yang dibangun untuk memenuhi tugas pemrograman mobile dengan alur navigasi terstruktur, autentikasi pengguna, daftar surah beserta pencarian, tampilan detail ayat, serta halaman informasi aplikasi.

## Fitur Utama
* **Splash Screen** sebagai halaman pembuka aplikasi.
* **Halaman Login & Register** untuk alur masuk dan pendaftaran akun pengguna.
* **List Informasi Surah (`ListView`)** lengkap dengan fitur pencarian surah serta informasi jumlah ayat dan tempat turunnya.
* **Halaman Detail Surah / Ayat** untuk membaca ayat-ayat pada surah yang dipilih.
* **Navigasi Aplikasi** menggunakan navigasi bawah (`BottomNavigationBar`) untuk berpindah antar halaman utama.
* **Halaman About** yang memuat informasi aplikasi dan keterangan hak cipta (`Copyright by Nama_NPM`).

## Library yang Digunakan
* **Flutter SDK**
* **`quran`** (library Al-Qur'an untuk data surah, ayat, dan informasi terkait)

## Screenshots Aplikasi

| Halaman Login | List Surah (Al-Qur'an) |
| :---: | :---: |
| ![Halaman Login](screenshots/login%20Quran.png) | ![List Surah](screenshots/list%20Quran.png) |

| Detail Surah / Ayat | Halaman About |
| :---: | :---: |
| ![Detail Surah](screenshots/Surat%20Quran.png) | ![Halaman About](screenshots/About%20Quran.png) |

## Cara Menjalankan Project
1. Clone repository ini:
   ```bash
   git clone [https://github.com/jajang4x4/nurul_quran_app.git](https://github.com/jajang4x4/nurul_quran_app.git)
   ```
2. Masuk ke direktori project:
   ```bash
   cd nurul_quran_app
   ```
3. Ambil semua *dependencies* yang dibutuhkan:
   ```bash
   flutter pub get
   ```
4. Jalankan aplikasi pada emulator atau perangkat fisik yang terhubung:
   ```bash
   flutter run
   ```

## Copyright
Copyright by **jajang nurjaman_24552011012**