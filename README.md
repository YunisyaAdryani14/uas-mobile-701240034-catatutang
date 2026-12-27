# CatatUtang

Aplikasi mobile Flutter untuk mencatat utang dan piutang.

## Masalah yang Diselesaikan

Catatan utang-piutang sering tercecer di buku, chat, atau hanya diingat, sehingga
sulit ditagih atau dibayar tepat waktu. CatatUtang menyimpan semuanya dalam satu
aplikasi, lengkap dengan total dan riwayat pelunasan.

## Identitas

| | |
|---|---|
| Nama | Yunisya Adryani |
| NIM | 701240034 |
| Kelas | SI 5B |
| Mata kuliah | Pemrograman Mobile (SIF65005) |
| Dosen | Ahmad Nasukha, S.Hum., M.S.I |
| Kampus | UIN Sulthan Thaha Saifuddin Jambi |

## Fitur

- Tambah, lihat, ubah, dan hapus catatan utang/piutang (CRUD)
- Form dengan validasi (nama, nominal, jatuh tempo)
- Dialog konfirmasi sebelum menghapus
- Tandai lunas dan halaman riwayat lunas
- Ringkasan total utang dan total piutang
- Pencarian nama dan filter Utang/Piutang
- Data tersimpan permanen di SQLite
- Penanganan keadaan memuat, kosong, dan galat

## Screenshot

| Beranda | Form | Detail |
|---|---|---|
| ![Beranda](screenshots/01-Beranda.jpeg) | ![Form](screenshots/02-Form.jpeg) | ![Detail](screenshots/03-Detail.jpeg) |

| Riwayat | Hapus |
|---|---|
| ![Riwayat](screenshots/04-Riwayat.jpeg) | ![Hapus](screenshots/05-Hapus.jpeg) |

## Teknologi dan Paket

- Flutter 3.27.1, Dart 3.6.0 (Material 3)
- Penyimpanan: SQLite
- Paket pub.dev:
  - `sqflite` (database SQLite)
  - `path` (lokasi file database)
  - `provider` (state management)
  - `intl` (format rupiah dan tanggal)
  - `flutter_launcher_icons` (pembuat ikon aplikasi)
- Ikon aplikasi: dibuat dengan ChatGPT

## Struktur Folder

```
lib/
├── main.dart
├── models/      (class Catatan)
├── database/    (DatabaseHelper SQLite)
├── providers/   (CatatanProvider)
├── screens/     (beranda, form, detail, riwayat)
└── widgets/
```

## Cara Menjalankan

1. Pastikan Flutter sudah terpasang (`flutter doctor`).
2. Clone repositori:
   ```
   git clone https://github.com/YunisyaAdryani14/uas-mobile-701240034-catatutang.git
   cd uas-mobile-701240034-catatutang
   ```
3. Ambil paket:
   ```
   flutter pub get
   ```
4. Jalankan di HP atau emulator:
   ```
   flutter run
   ```

Aplikasi ini tidak memakai login, API, atau Firebase, jadi tidak ada konfigurasi tambahan.

## Unduh dan Video

- APK release: https://github.com/YunisyaAdryani14/uas-mobile-701240034-catatutang/releases/tag/v1.0.0
- Video penjelasan: https://youtu.be/w2FpWQe6k0Y?si=slSx24uz7ZKkV-X2

## Pemakaian AI

Sebagian kode dibantu Claude (Anthropic) dan dipahami serta diuji oleh penulis.
Rincian bagian yang dibantu ada di laporan.