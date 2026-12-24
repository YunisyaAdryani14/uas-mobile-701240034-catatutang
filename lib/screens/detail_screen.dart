import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/catatan.dart';
import '../providers/catatan_provider.dart';
import 'form_screen.dart';

class DetailScreen extends StatelessWidget {
  final int id;
  const DetailScreen({super.key, required this.id});

  Future<void> _hapus(BuildContext context, Catatan c) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus catatan?'),
        content: Text('Catatan "${c.nama}" akan dihapus permanen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    final provider = context.read<CatatanProvider>();
    final navigator = Navigator.of(context);
    await provider.hapus(c.id!);
    navigator.pop();
  }

  Future<void> _lunas(BuildContext context, Catatan c) async {
    final provider = context.read<CatatanProvider>();
    final navigator = Navigator.of(context);
    await provider.tandaiLunas(c);
    navigator.pop();
  }

  Widget _baris(String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(label, style: const TextStyle(color: Colors.grey)),
          ),
          Expanded(child: Text(nilai)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.watch<CatatanProvider>().cariById(id);
    if (c == null) {
      return Scaffold(appBar: AppBar(), body: const SizedBox());
    }

    final rupiah = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    final fmt = DateFormat('dd/MM/yyyy');
    final warna = c.jenis == 'utang' ? Colors.red : Colors.green;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Catatan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _hapus(context, c),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    c.jenis == 'utang' ? 'UTANG' : 'PIUTANG',
                    style: TextStyle(color: warna, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rupiah.format(c.nominal),
                    style: TextStyle(
                      color: warna,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Chip(label: Text(c.lunas ? 'Lunas' : 'Belum lunas')),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          _baris('Nama', c.nama),
          _baris('Tanggal', fmt.format(c.tanggal)),
          _baris(
            'Jatuh tempo',
            c.jatuhTempo == null ? '-' : fmt.format(c.jatuhTempo!),
          ),
          _baris('Catatan', c.catatan.isEmpty ? '-' : c.catatan),
          const SizedBox(height: 24),
          if (!c.lunas)
            FilledButton.icon(
              onPressed: () => _lunas(context, c),
              icon: const Icon(Icons.check),
              label: const Text('Tandai Lunas'),
            ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => FormScreen(catatan: c)),
            ),
            icon: const Icon(Icons.edit),
            label: const Text('Ubah'),
          ),
        ],
      ),
    );
  }
}