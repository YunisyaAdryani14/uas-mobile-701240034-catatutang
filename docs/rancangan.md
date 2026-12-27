# Rancangan CatatUtang

## Fitur Utama
1. Kelola catatan utang/piutang (tambah, lihat, ubah, hapus)
2. Tandai lunas dan riwayat
3. Ringkasan total utang dan piutang
4. Pencarian dan filter

## Peta Navigasi
- Beranda -> Form Tambah (tombol +)
- Beranda -> Detail (ketuk data)
- Beranda -> Riwayat (ikon riwayat)
- Detail -> Form Ubah (tombol Ubah)
- Detail -> Dialog Konfirmasi Hapus (ikon hapus)
- Riwayat -> Detail (ketuk data)

## Rancangan Data
Tabel `catatan` pada SQLite (`catat_utang.db`):

| Kolom | Tipe | Keterangan |
|---|---|---|
| id | INTEGER | Primary key, autoincrement |
| nama | TEXT | Nama orang |
| nominal | REAL | Jumlah rupiah |
| jenis | TEXT | utang atau piutang |
| tanggal | TEXT | Format ISO 8601 |
| jatuh_tempo | TEXT | Boleh kosong, ISO 8601 |
| catatan | TEXT | Boleh kosong |
| lunas | INTEGER | 0 belum lunas, 1 lunas |

## Aturan Validasi Form
- Nama wajib diisi, minimal 2 huruf
- Nominal wajib diisi dan lebih dari 0
- Jatuh tempo tidak boleh sebelum tanggal catatan