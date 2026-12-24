import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/catatan.dart';
import '../providers/catatan_provider.dart';

class FormScreen extends StatefulWidget {
  // Kalau catatan null = mode TAMBAH. Kalau ada isinya = mode UBAH.
  final Catatan? catatan;
  const FormScreen({super.key, this.catatan});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _namaCtrl;
  late final TextEditingController _nominalCtrl;
  late final TextEditingController _catatanCtrl;
  late String _jenis;
  late DateTime _tanggal;
  DateTime? _jatuhTempo;

  bool get _modeUbah => widget.catatan != null;

  @override
  void initState() {
    super.initState();
    final c = widget.catatan;
    _namaCtrl = TextEditingController(text: c?.nama ?? '');
    _nominalCtrl =
        TextEditingController(text: c == null ? '' : c.nominal.toInt().toString());
    _catatanCtrl = TextEditingController(text: c?.catatan ?? '');
    _jenis = c?.jenis ?? 'utang';
    _tanggal = c?.tanggal ?? DateTime.now();
    _jatuhTempo = c?.jatuhTempo;
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _nominalCtrl.dispose();
    _catatanCtrl.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal({required bool jatuhTempo}) async {
    final awal = jatuhTempo ? (_jatuhTempo ?? _tanggal) : _tanggal;
    final hasil = await showDatePicker(
      context: context,
      initialDate: awal,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (hasil == null) return;
    setState(() {
      if (jatuhTempo) {
        _jatuhTempo = hasil;
      } else {
        _tanggal = hasil;
      }
    });
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;

    // Jatuh tempo tidak boleh sebelum tanggal catatan
    if (_jatuhTempo != null && _jatuhTempo!.isBefore(_tanggal)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Jatuh tempo tidak boleh sebelum tanggal catatan')),
      );
      return;
    }

    final data = Catatan(
      id: widget.catatan?.id,
      nama: _namaCtrl.text.trim(),
      nominal: double.parse(_nominalCtrl.text),
      jenis: _jenis,
      tanggal: _tanggal,
      jatuhTempo: _jatuhTempo,
      catatan: _catatanCtrl.text.trim(),
      lunas: widget.catatan?.lunas ?? false,
    );

    final provider = context.read<CatatanProvider>();
    final navigator = Navigator.of(context);
    if (_modeUbah) {
      await provider.ubah(data);
    } else {
      await provider.tambah(data);
    }
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('dd/MM/yyyy');
    return Scaffold(
      appBar: AppBar(title: Text(_modeUbah ? 'Ubah Catatan' : 'Tambah Catatan')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'utang', label: Text('Utang (saya berutang)')),
                ButtonSegment(value: 'piutang', label: Text('Piutang (dipinjam)')),
              ],
              selected: {_jenis},
              onSelectionChanged: (s) => setState(() => _jenis = s.first),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _namaCtrl,
              decoration: const InputDecoration(
                labelText: 'Nama orang',
                border: OutlineInputBorder(),
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Nama wajib diisi';
                if (v.trim().length < 2) return 'Nama minimal 2 huruf';
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nominalCtrl,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Nominal',
                prefixText: 'Rp ',
                border: OutlineInputBorder(),
              ),
              validator: (v) {
                if (v == null || v.isEmpty) return 'Nominal wajib diisi';
                if (double.parse(v) <= 0) return 'Nominal harus lebih dari 0';
                return null;
              },
            ),
            const SizedBox(height: 16),
            ListTile(
              shape: RoundedRectangleBorder(
                side: const BorderSide(color: Colors.grey),
                borderRadius: BorderRadius.circular(4),
              ),
              leading: const Icon(Icons.calendar_today),
              title: const Text('Tanggal'),
              subtitle: Text(fmt.format(_tanggal)),
              onTap: () => _pilihTanggal(jatuhTempo: false),
            ),
            const SizedBox(height: 16),
            ListTile(
              shape: RoundedRectangleBorder(
                side: const BorderSide(color: Colors.grey),
                borderRadius: BorderRadius.circular(4),
              ),
              leading: const Icon(Icons.event),
              title: const Text('Jatuh tempo (opsional)'),
              subtitle: Text(
                  _jatuhTempo == null ? 'Belum diatur' : fmt.format(_jatuhTempo!)),
              trailing: _jatuhTempo == null
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () => setState(() => _jatuhTempo = null),
                    ),
              onTap: () => _pilihTanggal(jatuhTempo: true),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _catatanCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Catatan (opsional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _simpan,
              child: Text(_modeUbah ? 'Simpan Perubahan' : 'Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}