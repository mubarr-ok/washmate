<div align="center">
  <img src="assets/images/washmate_logo.jpeg" alt="Logo WashMate" width="132" />
  <h1>WashMate</h1>
  <p>Cari laundry, atur penjemputan, dan pantau pesanan dalam satu aplikasi.</p>
  <p>
    <a href="https://flutter.dev"><img src="https://img.shields.io/badge/Flutter-App-2491CB?logo=flutter&logoColor=white" alt="Flutter app" /></a>
    <a href="https://firebase.google.com"><img src="https://img.shields.io/badge/Backend-Firebase-FFCA28?logo=firebase&logoColor=202124" alt="Firebase" /></a>
  </p>
</div>

<p align="center">
  <a href="#fitur">Fitur</a> ·
  <a href="#teknologi">Teknologi</a> ·
  <a href="#menjalankan-aplikasi">Menjalankan aplikasi</a> ·
  <a href="#struktur-proyek">Struktur proyek</a> ·
  <a href="DESIGN.md">Design direction</a>
</p>

---

## Fitur

| Area | Yang bisa dilakukan |
| --- | --- |
| Laundry | Cari mitra berdasarkan nama atau alamat, lalu lihat layanan dan harga. |
| Pemesanan | Pilih jadwal dan lokasi penjemputan, lalu lanjutkan ke pembayaran. |
| Pesanan | Lihat riwayat dan pantau status pesanan. |
| Akun | Gunakan autentikasi, chat, notifikasi, promo, dan profil. |

Data akun, mitra, pesanan, chat, dan promo menggunakan Firebase.

## Teknologi

- Flutter dan Dart
- Firebase Authentication, Cloud Firestore, Firebase Storage, dan Firebase Messaging
- Provider untuk state management
- Google Maps dan Geolocator untuk lokasi

## Menjalankan aplikasi

### Persiapan

- Pasang Flutter SDK dan siapkan emulator atau perangkat.
- Siapkan proyek Firebase dengan Authentication, Firestore, Storage, dan Cloud Messaging.
- Siapkan Google Maps API key yang dibatasi untuk platform dan API yang digunakan.

### Instalasi

Ambil dependensi:

```sh
flutter pub get
```

Hubungkan aplikasi ke proyek Firebase milikmu. Perintah ini membuat konfigurasi untuk platform yang dipilih:

```sh
flutterfire configure
```

Jalankan aplikasi di perangkat atau emulator:

```sh
flutter run
```

Jalankan versi web di Chrome:

```sh
flutter run -d chrome
```

## Struktur proyek

```text
lib/
├── core/          # Tema, konstanta, utilitas, dan layanan inti
├── models/        # Model data
├── repositories/  # Akses data
├── routes/        # Rute aplikasi
├── viewmodels/    # State dan logika tampilan
├── views/         # Layar aplikasi
└── widgets/       # Komponen tampilan bersama
assets/            # Gambar, ikon, dan font
```

## Pemeriksaan

```sh
flutter analyze
flutter test
```
