import 'package:catat_utang/models/catatan.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Model Catatan', () {
    test('toMap dan fromMap menghasilkan data yang sama', () {
      final asli = Catatan(
        id: 1,
        nama: 'Budi',
        nominal: 75000,
        jenis: 'utang',
        tanggal: DateTime(2026, 12, 24),
        jatuhTempo: DateTime(2026, 12, 31),
        catatan: 'Pinjam makan',
        lunas: false,
      );

      final hasil = Catatan.fromMap(asli.toMap());

      expect(hasil.id, 1);
      expect(hasil.nama, 'Budi');
      expect(hasil.nominal, 75000);
      expect(hasil.jenis, 'utang');
      expect(hasil.tanggal, DateTime(2026, 12, 24));
      expect(hasil.jatuhTempo, DateTime(2026, 12, 31));
      expect(hasil.catatan, 'Pinjam makan');
      expect(hasil.lunas, false);
    });

    test('copyWith lunas mengubah status menjadi lunas', () {
      final c = Catatan(
        nama: 'Sari',
        nominal: 20000,
        jenis: 'piutang',
        tanggal: DateTime(2026, 12, 24),
      );

      expect(c.lunas, false);
      expect(c.copyWith(lunas: true).lunas, true);
    });

    test('jatuh tempo kosong tetap aman saat disimpan dan dibaca', () {
      final c = Catatan(
        nama: 'Andi',
        nominal: 10000,
        jenis: 'utang',
        tanggal: DateTime(2026, 12, 24),
      );

      expect(Catatan.fromMap(c.toMap()).jatuhTempo, isNull);
    });
  });
}