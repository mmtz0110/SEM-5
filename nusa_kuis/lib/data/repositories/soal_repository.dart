import '../../domain/models/soal.dart';

/// Sumber data soal kuis pengetahuan kampus Universitas Nusa Putra.
class SoalRepository {
  const SoalRepository();

  /// Daftar kategori yang tampil di layar kategori.
  static const List<String> daftarKategori = <String>[
    'Fakultas',
    'Fasilitas',
    'Sejarah',
  ];

  /// Mengembalikan semua soal untuk [kategori] sesuai urutan tampil.
  List<Soal> soalUntuk(String kategori) {
    return _semuaSoal
        .where((Soal soal) => soal.kategori == kategori)
        .toList(growable: false);
  }

  static const List<Soal> _semuaSoal = <Soal>[
    // Kategori: Fakultas
    Soal(
      id: 'fak-1',
      kategori: 'Fakultas',
      pertanyaan:
          'Fakultas apa yang menaungi program studi Teknik Informatika di Universitas Nusa Putra?',
      pilihan: <String>[
        'Fakultas Teknik, Komputer, dan Desain (FTKD)',
        'Fakultas Bisnis, Hukum, dan Pendidikan (FBHP)',
        'Fakultas Keguruan dan Ilmu Pendidikan',
        'Fakultas Sains dan Teknologi',
      ],
      jawabanBenar: 0,
    ),
    Soal(
      id: 'fak-2',
      kategori: 'Fakultas',
      pertanyaan:
          'Program studi berikut yang termasuk Fakultas Bisnis, Hukum, dan Pendidikan (FBHP) adalah ...',
      pilihan: <String>[
        'Teknik Sipil',
        'Manajemen',
        'Sistem Informasi',
        'Desain Komunikasi Visual',
      ],
      jawabanBenar: 1,
    ),
    Soal(
      id: 'fak-3',
      kategori: 'Fakultas',
      pertanyaan:
          'Berapa jumlah fakultas utama yang mengelola program studi Universitas Nusa Putra pada 2025?',
      pilihan: <String>[
        'Tiga fakultas',
        'Dua fakultas',
        'Empat fakultas',
        'Lima fakultas',
      ],
      jawabanBenar: 1,
    ),
    Soal(
      id: 'fak-4',
      kategori: 'Fakultas',
      pertanyaan:
          'Program studi Desain Komunikasi Visual (DKV) berada di bawah fakultas ...',
      pilihan: <String>[
        'Fakultas Ekonomi dan Bisnis',
        'Fakultas Bisnis, Hukum, dan Pendidikan (FBHP)',
        'Fakultas Hukum',
        'Fakultas Teknik, Komputer, dan Desain (FTKD)',
      ],
      jawabanBenar: 3,
    ),

    // Kategori: Fasilitas
    Soal(
      id: 'fas-1',
      kategori: 'Fasilitas',
      pertanyaan:
          'Gedung C yang sedang dibangun di Universitas Nusa Putra direncanakan setinggi berapa lantai?',
      pilihan: <String>[
        '6 lantai',
        '8 lantai',
        '10 lantai',
        '12 lantai',
      ],
      jawabanBenar: 2,
    ),
    Soal(
      id: 'fas-2',
      kategori: 'Fasilitas',
      pertanyaan:
          'Auditorium di Gedung C Universitas Nusa Putra direncanakan dapat menampung berapa orang?',
      pilihan: <String>[
        '2.000 orang',
        '3.000 orang',
        '4.000 orang',
        '5.000 orang',
      ],
      jawabanBenar: 1,
    ),
    Soal(
      id: 'fas-3',
      kategori: 'Fasilitas',
      pertanyaan:
          'Menurut situs resminya, berapa jumlah Unit Kegiatan Mahasiswa (UKM) di Universitas Nusa Putra?',
      pilihan: <String>[
        '50+',
        '10+',
        '25+',
        '100+',
      ],
      jawabanBenar: 0,
    ),
    Soal(
      id: 'fas-4',
      kategori: 'Fasilitas',
      pertanyaan:
          'Dua gedung utama kampus Universitas Nusa Putra yang berdiri sebelum Gedung C adalah ...',
      pilihan: <String>[
        'Gedung A dan Gedung B',
        'Gedung D dan Gedung E',
        'Gedung Timur dan Gedung Barat',
        'Gedung K dan Gedung L',
      ],
      jawabanBenar: 0,
    ),

    // Kategori: Sejarah
    Soal(
      id: 'sej-1',
      kategori: 'Sejarah',
      pertanyaan:
          'Pada tanggal berapa Universitas Nusa Putra resmi berubah menjadi universitas?',
      pilihan: <String>[
        '2 Februari 2018',
        '17 Agustus 2002',
        '6 November 2007',
        '1 Juni 2015',
      ],
      jawabanBenar: 0,
    ),
    Soal(
      id: 'sej-2',
      kategori: 'Sejarah',
      pertanyaan:
          'Universitas Nusa Putra berawal pada tahun 2002 dari ...',
      pilihan: <String>[
        'Sekolah tinggi teknik',
        'Warung internet dan kursus singkat komputer',
        'Akademi keperawatan',
        'Pusat penelitian nasional',
      ],
      jawabanBenar: 1,
    ),
    Soal(
      id: 'sej-3',
      kategori: 'Sejarah',
      pertanyaan:
          'Sekolah tinggi apa yang menjadi bentuk Universitas Nusa Putra sebelum resmi menjadi universitas pada 2018?',
      pilihan: <String>[
        'Sekolah Tinggi Ilmu Ekonomi Nusa Putra',
        'Sekolah Tinggi Keguruan Nusa Putra',
        'Sekolah Tinggi Teknologi Nusa Putra',
        'Institut Teknologi Nusa Putra',
      ],
      jawabanBenar: 2,
    ),
    Soal(
      id: 'sej-4',
      kategori: 'Sejarah',
      pertanyaan: 'Di kota mana Universitas Nusa Putra berada?',
      pilihan: <String>[
        'Bandung',
        'Bogor',
        'Cianjur',
        'Sukabumi',
      ],
      jawabanBenar: 3,
    ),
  ];
}
