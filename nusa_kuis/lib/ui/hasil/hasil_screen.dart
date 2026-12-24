import 'package:material_ui/material_ui.dart';

import '../core/motion.dart';
import '../kategori/kategori_screen.dart';
import '../kuis/kuis_screen.dart';

/// Layar hasil: skor akhir menghitung naik dari 0 dan tombol mengulang kuis.
class HasilScreen extends StatelessWidget {
  const HasilScreen({
    super.key,
    required this.kategori,
    required this.skor,
    this.skorMaksimal = 100,
  });

  final String kategori;
  final int skor;
  final int skorMaksimal;

  String get _pesan {
    final double rasio = skorMaksimal == 0 ? 0 : skor / skorMaksimal;
    if (rasio >= 0.8) return 'Luar biasa! Kamu sangat mengenal Nusa Putra.';
    if (rasio >= 0.5) return 'Bagus! Pengetahuanmu sudah cukup baik.';
    return 'Terus belajar! Coba lagi dan raih skor lebih tinggi.';
  }

  void _ulangi(BuildContext context) {
    Navigator.of(context).pushReplacement(
      Motion.rute(context, (_) => KuisScreen(kategori: kategori)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = Theme.of(context).colorScheme;
    final Color warna = warnaKategori[kategori] ?? skema.primary;
    final IconData ikon = ikonKategori[kategori] ?? Icons.quiz_rounded;

    return Scaffold(
      appBar: AppBar(title: const Text('Hasil Kuis')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
            child: Column(
              children: <Widget>[
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    color: warna.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(ikon, color: warna, size: 44),
                ),
                const SizedBox(height: 18),
                Text(
                  'Kuis $kategori Selesai!',
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                Text(
                  'Skor akhir kamu',
                  style: TextStyle(color: skema.onSurfaceVariant, fontSize: 14),
                ),
                const SizedBox(height: 8),
                TweenAnimationBuilder<double>(
                  key: const ValueKey<String>('hitung-skor'),
                  tween: Tween<double>(begin: 0, end: skor.toDouble()),
                  duration: Motion.durasi(context, Motion.hitungSkor),
                  curve: Motion.kurvaSkor,
                  builder: (BuildContext context, double nilai, Widget? child) {
                    return Text(
                      '${nilai.round()}',
                      style: TextStyle(
                        fontSize: 72,
                        fontWeight: FontWeight.w900,
                        color: warna,
                        height: 1,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 4),
                Text(
                  'dari $skorMaksimal',
                  style: TextStyle(
                    color: skema.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 22),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    children: <Widget>[
                      Icon(Icons.emoji_events_rounded, color: warna),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          _pesan,
                          style: const TextStyle(
                            height: 1.35,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 26),
                FilledButton.icon(
                  onPressed: () => _ulangi(context),
                  icon: const Icon(Icons.replay_rounded),
                  label: const Text('Ulangi Kuis'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.grid_view_rounded),
                  label: const Text('Kembali ke Kategori'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
