import 'package:material_ui/material_ui.dart';

import '../../data/repositories/soal_repository.dart';
import '../core/motion.dart';
import '../kuis/kuis_screen.dart';

/// Ikon untuk setiap kategori kuis.
const Map<String, IconData> ikonKategori = <String, IconData>{
  'Fakultas': Icons.account_balance_rounded,
  'Fasilitas': Icons.apartment_rounded,
  'Sejarah': Icons.history_edu_rounded,
};

/// Warna utama untuk setiap kategori kuis.
const Map<String, Color> warnaKategori = <String, Color>{
  'Fakultas': Color(0xFF1D4ED8),
  'Fasilitas': Color(0xFF0F766E),
  'Sejarah': Color(0xFFB45309),
};

/// Deskripsi singkat untuk setiap kategori kuis.
const Map<String, String> deskripsiKategori = <String, String>{
  'Fakultas': 'Kenali fakultas dan program studi di Nusa Putra.',
  'Fasilitas': 'Jelajahi gedung dan fasilitas kampus.',
  'Sejarah': 'Telusuri perjalanan Nusa Putra dari awal berdiri.',
};

/// Layar pertama: daftar kategori kuis.
class KategoriScreen extends StatelessWidget {
  const KategoriScreen({
    super.key,
    this.repository = const SoalRepository(),
  });

  final SoalRepository repository;

  void _bukaKuis(BuildContext context, String kategori) {
    Navigator.of(context).push(
      Motion.rute(
        context,
        (_) => KuisScreen(kategori: kategori, repository: repository),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = Theme.of(context).colorScheme;
    const List<String> kategori = SoalRepository.daftarKategori;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: skema.primary,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.school_rounded,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'NusaKuis',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: skema.onSurface,
                          ),
                    ),
                    Text(
                      'Kuis Pengetahuan Kampus',
                      style: TextStyle(
                        color: skema.onSurfaceVariant,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 26),
            Text(
              'Pilih Kategori',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              'Uji pengetahuanmu tentang Universitas Nusa Putra. Setiap soal punya waktu 15 detik.',
              style: TextStyle(
                color: skema.onSurfaceVariant,
                height: 1.4,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 18),
            for (final String nama in kategori)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _KartuKategori(
                  nama: nama,
                  jumlahSoal: repository.soalUntuk(nama).length,
                  onTap: () => _bukaKuis(context, nama),
                ),
              ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                'Universitas Nusa Putra • Sukabumi',
                style: TextStyle(color: skema.onSurfaceVariant, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KartuKategori extends StatelessWidget {
  const _KartuKategori({
    required this.nama,
    required this.jumlahSoal,
    required this.onTap,
  });

  final String nama;
  final int jumlahSoal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = Theme.of(context).colorScheme;
    final Color warna = warnaKategori[nama] ?? skema.primary;
    final IconData ikon = ikonKategori[nama] ?? Icons.quiz_rounded;

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Row(
            children: <Widget>[
              Hero(
                tag: 'ikon-$nama',
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: warna,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(ikon, color: Colors.white, size: 30),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      nama,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      deskripsiKategori[nama] ?? '',
                      style: TextStyle(
                        color: skema.onSurfaceVariant,
                        fontSize: 13,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '$jumlahSoal soal',
                      style: TextStyle(
                        color: warna,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: skema.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}
