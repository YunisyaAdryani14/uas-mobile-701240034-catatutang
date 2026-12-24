import 'package:flutter/foundation.dart';
import '../database/database_helper.dart';
import '../models/catatan.dart';

class CatatanProvider extends ChangeNotifier {
  List<Catatan> _semua = [];
  bool _loading = false;
  String? _error;

  bool get loading => _loading;
  String? get error => _error;

  List<Catatan> get belumLunas => _semua.where((c) => !c.lunas).toList();
  List<Catatan> get riwayat => _semua.where((c) => c.lunas).toList();

  double get totalUtang => belumLunas
      .where((c) => c.jenis == 'utang')
      .fold(0.0, (sum, c) => sum + c.nominal);

  double get totalPiutang => belumLunas
      .where((c) => c.jenis == 'piutang')
      .fold(0.0, (sum, c) => sum + c.nominal);

  Catatan? cariById(int id) {
    for (final c in _semua) {
      if (c.id == id) return c;
    }
    return null;
  }

  Future<void> muatData() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _semua = await DatabaseHelper.instance.getAll();
    } catch (e) {
      _error = 'Gagal memuat data: $e';
    }
    _loading = false;
    notifyListeners();
  }

  Future<void> tambah(Catatan c) async {
    await DatabaseHelper.instance.insert(c);
    await muatData();
  }

  Future<void> ubah(Catatan c) async {
    await DatabaseHelper.instance.update(c);
    await muatData();
  }

  Future<void> hapus(int id) async {
    await DatabaseHelper.instance.delete(id);
    await muatData();
  }

  Future<void> tandaiLunas(Catatan c) async {
    await ubah(c.copyWith(lunas: true));
  }
}