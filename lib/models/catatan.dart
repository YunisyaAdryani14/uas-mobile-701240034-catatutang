class Catatan {
  final int? id;
  final String nama;
  final double nominal;
  final String jenis; // 'utang' atau 'piutang'
  final DateTime tanggal;
  final DateTime? jatuhTempo;
  final String catatan;
  final bool lunas;

  Catatan({
    this.id,
    required this.nama,
    required this.nominal,
    required this.jenis,
    required this.tanggal,
    this.jatuhTempo,
    this.catatan = '',
    this.lunas = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'nominal': nominal,
      'jenis': jenis,
      'tanggal': tanggal.toIso8601String(),
      'jatuh_tempo': jatuhTempo?.toIso8601String(),
      'catatan': catatan,
      'lunas': lunas ? 1 : 0,
    };
  }

  factory Catatan.fromMap(Map<String, dynamic> map) {
    return Catatan(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      nominal: (map['nominal'] as num).toDouble(),
      jenis: map['jenis'] as String,
      tanggal: DateTime.parse(map['tanggal'] as String),
      jatuhTempo: map['jatuh_tempo'] == null
          ? null
          : DateTime.parse(map['jatuh_tempo'] as String),
      catatan: (map['catatan'] ?? '') as String,
      lunas: map['lunas'] == 1,
    );
  }

  Catatan copyWith({bool? lunas}) {
    return Catatan(
      id: id,
      nama: nama,
      nominal: nominal,
      jenis: jenis,
      tanggal: tanggal,
      jatuhTempo: jatuhTempo,
      catatan: catatan,
      lunas: lunas ?? this.lunas,
    );
  }
}