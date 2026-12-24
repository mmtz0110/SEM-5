import 'package:material_ui/material_ui.dart';

import '../../data/repositories/soal_repository.dart';
import '../../domain/models/soal.dart';
import '../core/motion.dart';
import '../hasil/hasil_screen.dart';
import '../kategori/kategori_screen.dart';
import 'kuis_view_model.dart';
import 'widgets/bar_waktu.dart';
import 'widgets/pilihan_jawaban.dart';

/// Layar kuis: satu soal, empat pilihan jawaban, skor, dan bar waktu 15 detik.
class KuisScreen extends StatefulWidget {
  const KuisScreen({
    super.key,
    required this.kategori,
    this.repository = const SoalRepository(),
  });

  final String kategori;
  final SoalRepository repository;

  @override
  State<KuisScreen> createState() => _KuisScreenState();
}

class _KuisScreenState extends State<KuisScreen> {
  late final KuisViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = KuisViewModel(
      daftarSoal: widget.repository.soalUntuk(widget.kategori),
    );
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  void _pilihJawaban(int indeks) {
    _viewModel.pilihJawaban(indeks);
  }

  void _lanjut() {
    if (_viewModel.soalTerakhir) {
      Navigator.of(context).pushReplacement(
        Motion.rute(
          context,
          (_) => HasilScreen(
            kategori: widget.kategori,
            skor: _viewModel.skor,
            skorMaksimal: _viewModel.skorMaksimal,
          ),
        ),
      );
      return;
    }
    _viewModel.lanjut();
  }

  StatusPilihan _statusPilihan(Soal soal, int indeks) {
    if (!_viewModel.sudahMenjawab) return StatusPilihan.netral;
    if (indeks == soal.jawabanBenar) return StatusPilihan.benar;
    if (indeks == _viewModel.pilihanTerpilih) return StatusPilihan.salah;
    return StatusPilihan.redup;
  }

  String _pesanUmpanBalik() {
    if (_viewModel.pilihanTerpilih == null) {
      return 'Waktu habis! Jawaban yang benar ditandai hijau.';
    }
    if (_viewModel.jawabanBenar) {
      return 'Jawaban benar! Hebat.';
    }
    return 'Jawaban salah. Jawaban yang benar ditandai hijau.';
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = Theme.of(context).colorScheme;
    final IconData ikon = ikonKategori[widget.kategori] ?? Icons.quiz_rounded;
    final Color warna = warnaKategori[widget.kategori] ?? skema.primary;

    return Scaffold(
      appBar: AppBar(title: Text('Kuis ${widget.kategori}')),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (BuildContext context, Widget? child) {
            final Soal soal = _viewModel.soalSaatIni;
            final bool sudah = _viewModel.sudahMenjawab;

            return Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                  child: Row(
                    children: <Widget>[
                      Hero(
                        tag: 'ikon-${widget.kategori}',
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
                              'Soal ${_viewModel.indeks + 1} dari ${_viewModel.jumlahSoal}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Kategori ${widget.kategori}',
                              style: TextStyle(
                                color: skema.onSurfaceVariant,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: skema.primaryContainer,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Icon(
                              Icons.stars_rounded,
                              color: skema.onPrimaryContainer,
                              size: 20,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Skor',
                              style: TextStyle(
                                color: skema.onPrimaryContainer,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 34,
                              child: ClipRect(
                                child: AnimatedSwitcher(
                                  duration: Motion.durasi(
                                    context,
                                    Motion.sedang,
                                  ),
                                  switchInCurve: Motion.kurva,
                                  switchOutCurve: Motion.kurva,
                                  transitionBuilder: (
                                    Widget child,
                                    Animation<double> animation,
                                  ) {
                                    return FadeTransition(
                                      opacity: animation,
                                      child: ScaleTransition(
                                        scale: animation,
                                        child: child,
                                      ),
                                    );
                                  },
                                  child: Text(
                                    '${_viewModel.skor}',
                                    key: ValueKey<int>(_viewModel.skor),
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: skema.onPrimaryContainer,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: BarWaktu(
                    key: ValueKey<String>('waktu-${soal.id}'),
                    durasi: Motion.waktuSoal,
                    berjalan: !sudah,
                    onWaktuHabis: _viewModel.waktuHabis,
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        Text(
                          soal.pertanyaan,
                          key: ValueKey<String>('pertanyaan-${soal.id}'),
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(
                                fontWeight: FontWeight.w700,
                                height: 1.35,
                              ),
                        ),
                        const SizedBox(height: 16),
                        for (int i = 0; i < soal.pilihan.length; i++)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: PilihanJawaban(
                              key: ValueKey<String>('pilihan-$i'),
                              huruf: String.fromCharCode(65 + i),
                              label: soal.pilihan[i],
                              status: _statusPilihan(soal, i),
                              onTap: sudah ? null : () => _pilihJawaban(i),
                            ),
                          ),
                        const SizedBox(height: 4),
                        AnimatedSwitcher(
                          duration: Motion.durasi(context, Motion.sedang),
                          switchInCurve: Motion.kurva,
                          switchOutCurve: Motion.kurva,
                          child: sudah
                              ? Container(
                                  key: ValueKey<String>(
                                    'umpan-balik-${soal.id}',
                                  ),
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: _viewModel.jawabanBenar
                                        ? const Color(0xFFDCFCE7)
                                        : const Color(0xFFFEE2E2),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Row(
                                    children: <Widget>[
                                      Icon(
                                        _viewModel.jawabanBenar
                                            ? Icons.check_circle_rounded
                                            : Icons.info_rounded,
                                        color: _viewModel.jawabanBenar
                                            ? const Color(0xFF15803D)
                                            : const Color(0xFFB91C1C),
                                        size: 22,
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          _pesanUmpanBalik(),
                                          style: TextStyle(
                                            color: _viewModel.jawabanBenar
                                                ? const Color(0xFF14532D)
                                                : const Color(0xFF7F1D1D),
                                            fontWeight: FontWeight.w600,
                                            height: 1.3,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : const SizedBox.shrink(
                                  key: ValueKey<String>('umpan-balik-kosong'),
                                ),
                        ),
                        const SizedBox(height: 16),
                        AnimatedSwitcher(
                          duration: Motion.durasi(context, Motion.sedang),
                          switchInCurve: Motion.kurva,
                          switchOutCurve: Motion.kurva,
                          child: sudah
                              ? FilledButton(
                                  key: ValueKey<String>('lanjut-${soal.id}'),
                                  onPressed: _lanjut,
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
                                  child: Text(
                                    _viewModel.soalTerakhir
                                        ? 'Lihat Hasil'
                                        : 'Soal Berikutnya',
                                  ),
                                )
                              : const SizedBox.shrink(
                                  key: ValueKey<String>('lanjut-kosong'),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
