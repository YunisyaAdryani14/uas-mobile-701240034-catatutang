import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/catatan_provider.dart';
import 'detail_screen.dart';

class RiwayatScreen extends StatelessWidget {
  const RiwayatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<CatatanProvider>();
    final rupiah = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    final data = p.riwayat;

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Lunas')),
      body: data.isEmpty
          ? const Center(child: Text('Belum ada catatan yang lunas.'))
          : ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, i) {
                final c = data[i];
                return ListTile(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DetailScreen(id: c.id!)),
                  ),
                  leading: const CircleAvatar(child: Icon(Icons.check)),
                  title: Text(c.nama),
                  subtitle: Text(
                    '${c.jenis == 'utang' ? 'Utang' : 'Piutang'} • '
                    '${DateFormat('dd/MM/yyyy').format(c.tanggal)}',
                  ),
                  trailing: Text(rupiah.format(c.nominal)),
                );
              },
            ),
    );
  }
}