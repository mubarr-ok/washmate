# WashMate

WashMate adalah aplikasi Flutter untuk mencari layanan laundry, membuat pesanan penjemputan, dan memantau pesanan.

## Fitur

- Daftar laundry dan pencarian berdasarkan nama atau alamat
- Detail mitra, layanan, dan harga
- Pemesanan laundry dengan jadwal dan lokasi penjemputan
- Pembayaran dan riwayat pesanan
- Promo, notifikasi, chat, dan profil pengguna

Data akun, mitra, pesanan, chat, dan promo terhubung ke Firebase. Fitur yang memerlukan data Firebase perlu konfigurasi proyek yang valid.

## Teknologi

- Flutter dan Dart
- Firebase Authentication, Cloud Firestore, Firebase Messaging, dan Firebase Storage
- Provider untuk state management
- Google Maps dan Geolocator untuk lokasi

## Menjalankan aplikasi

Pastikan Flutter SDK sudah terpasang, lalu ambil dependensi:

```sh
flutter pub get
```

Konfigurasi Firebase untuk platform yang ingin dijalankan. Proyek menggunakan `lib/firebase_options.dart`; perbarui konfigurasi itu dengan FlutterFire CLI jika memakai proyek Firebase lain:

```sh
flutterfire configure
```

Kemudian jalankan aplikasi:

```sh
flutter run
```

Untuk menjalankan versi web:

```sh
flutter run -d chrome
```

Google Maps memerlukan konfigurasi API key pada platform terkait. Aktifkan juga Firebase Authentication, Firestore, Storage, dan Cloud Messaging sesuai fitur yang digunakan.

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

## Perintah Flutter

```sh
flutter analyze
flutter test
```
