import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/catatan.dart';
import '../providers/catatan_provider.dart';

class BerandaScreen extends StatelessWidget {
  const BerandaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<CatatanProvider>();
    final rupiah = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('CatatUtang')),
      body: _isi(context, p, rupiah),
      floatingActionButton: FloatingActionButton(
        // SEMENTARA: tombol ini menambah data contoh.
        // Nanti diganti membuka form tambah data.
        onPressed: () {
          final jumlah = p.belumLunas.length;
          context.read<CatatanProvider>().tambah(
                Catatan(
                  nama: 'Contoh ${jumlah + 1}',
                  nominal: 50000.0 * (jumlah + 1),
                  jenis: jumlah % 2 == 0 ? 'utang' : 'piutang',
                  tanggal: DateTime.now(),
                ),
              );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _isi(BuildContext context, CatatanProvider p, NumberFormat rupiah) {
    // Keadaan 1: memuat
    if (p.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    // Keadaan 2: galat
    if (p.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 12),
              Text(p.error!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => context.read<CatatanProvider>().muatData(),
                child: const Text('Coba lagi'),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        // Ringkasan total
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              _kartuTotal('Total Utang', p.totalUtang, Colors.red, rupiah),
              const SizedBox(width: 12),
              _kartuTotal('Total Piutang', p.totalPiutang, Colors.green, rupiah),
            ],
          ),
        ),
        // Keadaan 3: kosong, atau daftar
        Expanded(
          child: p.belumLunas.isEmpty
              ? const Center(
                  child: Text('Belum ada catatan.\nTekan tombol + untuk menambah.',
                      textAlign: TextAlign.center),
                )
              : ListView.builder(
                  itemCount: p.belumLunas.length,
                  itemBuilder: (context, i) {
                    final c = p.belumLunas[i];
                    final warna = c.jenis == 'utang' ? Colors.red : Colors.green;
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: warna.withValues(alpha: 0.15),
                        child: Icon(
                          c.jenis == 'utang'
                              ? Icons.arrow_upward
                              : Icons.arrow_downward,
                          color: warna,
                        ),
                      ),
                      title: Text(c.nama),
                      subtitle: Text(DateFormat('dd/MM/yyyy').format(c.tanggal)),
                      trailing: Text(
                        rupiah.format(c.nominal),
                        style: TextStyle(
                            color: warna, fontWeight: FontWeight.bold),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _kartuTotal(
      String judul, double nilai, Color warna, NumberFormat rupiah) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(judul, style: const TextStyle(fontSize: 12)),
              const SizedBox(height: 4),
              Text(
                rupiah.format(nilai),
                style: TextStyle(
                    color: warna, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}