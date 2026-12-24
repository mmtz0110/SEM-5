/// Satu soal kuis NusaKuis.
class Soal {
  const Soal({
    required this.id,
    required this.kategori,
    required this.pertanyaan,
    required this.pilihan,
    required this.jawabanBenar,
  }) : assert(
          jawabanBenar >= 0 && jawabanBenar < 4,
          'jawabanBenar harus berupa indeks pilihan 0 sampai 3.',
        );

  /// Identitas unik soal.
  final String id;

  /// Nama kategori, misalnya Fakultas, Fasilitas, atau Sejarah.
  final String kategori;

  /// Teks pertanyaan.
  final String pertanyaan;

  /// Empat pilihan jawaban.
  final List<String> pilihan;

  /// Indeks pilihan yang benar pada [pilihan].
  final int jawabanBenar;
}
