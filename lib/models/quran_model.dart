class Surah {
  final int number;
  final String name;
  final String arabicName;
  final String englishName;
  final String revelationType;
  final int numberOfAyahs;

  Surah({
    required this.number,
    required this.name,
    required this.arabicName,
    required this.englishName,
    required this.revelationType,
    required this.numberOfAyahs,
  });

  factory Surah.fromJson(Map<String, dynamic> json) {
    return Surah(
      number: json['nomor'] ?? 0,
      name: json['namaLatin'] ?? '',
      arabicName: json['nama'] ?? '',
      englishName: json['arti'] ?? '', // Using arti as englishName equivalent
      revelationType: json['tempatTurun'] ?? '',
      numberOfAyahs: json['jumlahAyat'] ?? 0,
    );
  }
}

class Ayah {
  final int number;
  final String text;
  final String translation;
  final int numberInSurah;

  Ayah({
    required this.number,
    required this.text,
    required this.translation,
    required this.numberInSurah,
  });

  factory Ayah.fromJson(Map<String, dynamic> json) {
    return Ayah(
      number: json['nomorAyat'] ?? 0,
      text: json['teksArab'] ?? '',
      translation: json['teksIndonesia'] ?? '',
      numberInSurah: json['nomorAyat'] ?? 0,
    );
  }
}
