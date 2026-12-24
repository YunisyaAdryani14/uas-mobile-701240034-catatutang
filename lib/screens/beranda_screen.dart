import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/catatan_provider.dart';
import 'detail_screen.dart';
import 'form_screen.dart';
import 'riwayat_screen.dart';

class BerandaScreen extends StatefulWidget {
  const BerandaScreen({super.key});

  @override
  State<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends State<BerandaScreen> {
  String _cari = '';
  String _filter = 'semua'; // semua, utang, piutang

  @override
  Widget build(BuildContext context) {
    final p = context.watch<CatatanProvider>();
    final rupiah = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('CatatUtang'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: 'Riwayat lunas',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const RiwayatScreen()),
            ),
          ),
        ],
      ),
      body: _isi(context, p, rupiah),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const FormScreen()),
        ),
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

    // Terapkan pencarian dan filter
    final data = p.belumLunas.where((c) {
      final cocokJenis = _filter == 'semua' || c.jenis == _filter;
      final cocokNama = c.nama.toLowerCase().contains(_cari.toLowerCase());
      return cocokJenis && cocokNama;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
          child: Row(
            children: [
              _kartuTotal('Total Utang', p.totalUtang, Colors.red, rupiah),
              const SizedBox(width: 12),
              _kartuTotal('Total Piutang', p.totalPiutang, Colors.green, rupiah),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
          child: TextField(
            decoration: const InputDecoration(
              hintText: 'Cari nama...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
              isDense: true,
            ),
            onChanged: (v) => setState(() => _cari = v),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              _chipFilter('Semua', 'semua'),
              const SizedBox(width: 8),
              _chipFilter('Utang', 'utang'),
              const SizedBox(width: 8),
              _chipFilter('Piutang', 'piutang'),
            ],
          ),
        ),
        // Keadaan 3: kosong, atau daftar
        Expanded(
          child: data.isEmpty
              ? Center(
                  child: Text(
                    p.belumLunas.isEmpty
                        ? 'Belum ada catatan.\nTekan tombol + untuk menambah.'
                        : 'Tidak ada catatan yang cocok.',
                    textAlign: TextAlign.center,
                  ),
                )
              : ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, i) {
                    final c = data[i];
                    final warna = c.jenis == 'utang' ? Colors.red : Colors.green;
                    return ListTile(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailScreen(id: c.id!),
                        ),
                      ),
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
                          color: warna,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _chipFilter(String label, String nilai) {
    return ChoiceChip(
      label: Text(label),
      selected: _filter == nilai,
      onSelected: (_) => setState(() => _filter = nilai),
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
                  color: warna,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}