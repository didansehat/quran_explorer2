class TafsirAyat {
  final int ayat;
  final String teks;

  TafsirAyat({
    required this.ayat,
    required this.teks,
  });

  factory TafsirAyat.fromJson(Map<String, dynamic> json) {
    return TafsirAyat(
      ayat: json['ayat'] as int? ?? 0,
      teks: json['teks']?.toString() ?? '',
    );
  }
}

class TafsirSurat {
  final int nomor;
  final String nama;
  final String namaLatin;
  final int jumlahAyat;
  final String tempatTurun;
  final String arti;
  final List<TafsirAyat> tafsir;

  TafsirSurat({
    required this.nomor,
    required this.nama,
    required this.namaLatin,
    required this.jumlahAyat,
    required this.tempatTurun,
    required this.arti,
    required this.tafsir,
  });

  factory TafsirSurat.fromJson(Map<String, dynamic> json) {
    final rawTafsir = json['tafsir'] as List<dynamic>? ?? [];
    return TafsirSurat(
      nomor: json['nomor'] as int? ?? 0,
      nama: json['nama']?.toString() ?? '',
      namaLatin: json['namaLatin']?.toString() ?? '',
      jumlahAyat: json['jumlahAyat'] as int? ?? 0,
      tempatTurun: json['tempatTurun']?.toString() ?? '',
      arti: json['arti']?.toString() ?? '',
      tafsir: rawTafsir
          .map((item) => TafsirAyat.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}