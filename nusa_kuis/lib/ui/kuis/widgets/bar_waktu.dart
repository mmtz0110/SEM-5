import 'package:material_ui/material_ui.dart';

/// Bar waktu untuk satu soal.
///
/// Bar mulai berjalan saat widget pertama kali tampil. Saat [berjalan]
/// berubah menjadi `false` (pengguna sudah menjawab), bar berhenti dengan
/// `stop()`. Controller dibuang di `dispose()`. Untuk memulai ulang bar
/// pada soal baru, beri [key] yang berbeda.
class BarWaktu extends StatefulWidget {
  const BarWaktu({
    super.key,
    required this.durasi,
    required this.berjalan,
    required this.onWaktuHabis,
  });

  /// Batas waktu satu soal, misalnya 15 detik.
  final Duration durasi;

  /// `true` selama pengguna belum menjawab.
  final bool berjalan;

  /// Dipanggil sekali saat waktu habis.
  final VoidCallback onWaktuHabis;

  @override
  State<BarWaktu> createState() => BarWaktuState();
}

class BarWaktuState extends State<BarWaktu>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  /// Untuk pengujian: apakah bar masih berjalan.
  bool get sedangBerjalan => _controller.isAnimating;

  /// Untuk pengujian: progres bar dari 0 (penuh) sampai 1 (habis).
  double get progres => _controller.value;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.durasi,
    )..addStatusListener(_tanganiStatus);
    if (widget.berjalan) {
      _controller.forward();
    }
  }

  void _tanganiStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      widget.onWaktuHabis();
    }
  }

  @override
  void didUpdateWidget(covariant BarWaktu oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.durasi != oldWidget.durasi) {
      _controller.duration = widget.durasi;
    }
    if (widget.berjalan != oldWidget.berjalan) {
      if (widget.berjalan) {
        _controller.forward();
      } else {
        _controller.stop();
      }
    }
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_tanganiStatus);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = Theme.of(context).colorScheme;

    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        final double sisa = (1 - _controller.value).clamp(0.0, 1.0);
        final int detikTersisa =
            (widget.durasi.inMilliseconds * sisa / 1000).ceil();
        final Color warna = sisa > 0.5
            ? Color.lerp(Colors.amber, const Color(0xFF16A34A), (sisa - 0.5) * 2)!
            : Color.lerp(const Color(0xFFDC2626), Colors.amber, sisa * 2)!;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(
                  Icons.timer_outlined,
                  size: 18,
                  color: skema.onSurfaceVariant,
                ),
                const SizedBox(width: 6),
                Text(
                  'Sisa waktu',
                  style: TextStyle(
                    color: skema.onSurfaceVariant,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                Text(
                  '$detikTersisa dtk',
                  key: const ValueKey<String>('detik-tersisa'),
                  style: TextStyle(
                    color: skema.onSurfaceVariant,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                height: 10,
                child: Stack(
                  fit: StackFit.expand,
                  children: <Widget>[
                    ColoredBox(color: skema.surfaceContainerHighest),
                    FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: sisa,
                      child: ColoredBox(
                        key: const ValueKey<String>('bar-waktu-isi'),
                        color: warna,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
