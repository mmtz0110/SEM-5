import 'package:material_ui/material_ui.dart';

import '../../core/motion.dart';

/// Status tampilan satu pilihan jawaban.
enum StatusPilihan {
  /// Belum dijawab.
  netral,

  /// Pilihan ini adalah jawaban benar.
  benar,

  /// Pilihan ini dipilih pengguna dan salah.
  salah,

  /// Pilihan lain yang tidak dipilih setelah pengguna menjawab.
  redup,
}

/// Tombol pilihan jawaban dengan perubahan warna memakai [AnimatedContainer].
class PilihanJawaban extends StatelessWidget {
  const PilihanJawaban({
    super.key,
    required this.label,
    required this.huruf,
    required this.status,
    required this.onTap,
  });

  /// Teks pilihan jawaban.
  final String label;

  /// Huruf penanda pilihan, misalnya A, B, C, atau D.
  final String huruf;

  /// Status yang menentukan warna tombol.
  final StatusPilihan status;

  /// Aksi saat tombol diketuk. `null` berarti tombol tidak bisa diketuk.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme skema = Theme.of(context).colorScheme;
    final _GayaPilihan gaya = switch (status) {
      StatusPilihan.netral => _GayaPilihan(
          latar: Colors.white,
          garis: const Color(0xFFE2E8F0),
          teks: skema.onSurface,
          latarBadge: skema.surfaceContainerHighest,
          teksBadge: skema.onSurfaceVariant,
          ikon: null,
        ),
      StatusPilihan.benar => const _GayaPilihan(
          latar: Color(0xFF16A34A),
          garis: Color(0xFF15803D),
          teks: Colors.white,
          latarBadge: Color(0xFF15803D),
          teksBadge: Colors.white,
          ikon: Icons.check_circle_rounded,
        ),
      StatusPilihan.salah => const _GayaPilihan(
          latar: Color(0xFFDC2626),
          garis: Color(0xFFB91C1C),
          teks: Colors.white,
          latarBadge: Color(0xFFB91C1C),
          teksBadge: Colors.white,
          ikon: Icons.cancel_rounded,
        ),
      StatusPilihan.redup => _GayaPilihan(
          latar: Colors.white.withValues(alpha: 0.55),
          garis: const Color(0xFFE2E8F0).withValues(alpha: 0.7),
          teks: skema.onSurface.withValues(alpha: 0.45),
          latarBadge: skema.surfaceContainerHighest.withValues(alpha: 0.5),
          teksBadge: skema.onSurfaceVariant.withValues(alpha: 0.5),
          ikon: null,
        ),
    };
    final Duration durasi = Motion.durasi(context, Motion.cepat);

    return AnimatedContainer(
      duration: durasi,
      curve: Motion.kurva,
      decoration: BoxDecoration(
        color: gaya.latar,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: gaya.garis, width: 1.5),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x0F000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: <Widget>[
                AnimatedContainer(
                  duration: durasi,
                  curve: Motion.kurva,
                  width: 34,
                  height: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: gaya.latarBadge,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    huruf,
                    style: TextStyle(
                      color: gaya.teksBadge,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AnimatedDefaultTextStyle(
                    duration: durasi,
                    curve: Motion.kurva,
                    style: TextStyle(
                      color: gaya.teks,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      height: 1.3,
                    ),
                    child: Text(label),
                  ),
                ),
                if (gaya.ikon != null) ...<Widget>[
                  const SizedBox(width: 8),
                  Icon(gaya.ikon, color: gaya.teks, size: 22),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GayaPilihan {
  const _GayaPilihan({
    required this.latar,
    required this.garis,
    required this.teks,
    required this.latarBadge,
    required this.teksBadge,
    required this.ikon,
  });

  final Color latar;
  final Color garis;
  final Color teks;
  final Color latarBadge;
  final Color teksBadge;
  final IconData? ikon;
}
