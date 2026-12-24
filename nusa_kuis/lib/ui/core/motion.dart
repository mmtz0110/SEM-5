import 'package:material_ui/material_ui.dart';

/// Pusat durasi dan kurva animasi NusaKuis.
///
/// Semua layar mengambil durasi dan kurva dari kelas ini. Jika pengguna
/// mematikan animasi ([MediaQuery.disableAnimationsOf] bernilai `true`),
/// [durasi] mengembalikan [Duration.zero] agar animasi langsung selesai.
class Motion {
  Motion._();

  /// Durasi perubahan warna pilihan jawaban.
  static const Duration cepat = Duration(milliseconds: 250);

  /// Durasi pergantian angka skor dan umpan balik.
  static const Duration sedang = Duration(milliseconds: 350);

  /// Durasi skor akhir menghitung naik dari 0.
  static const Duration hitungSkor = Duration(milliseconds: 1200);

  /// Durasi transisi halaman dan terbangnya Hero.
  static const Duration halaman = Duration(milliseconds: 450);

  /// Batas waktu menjawab satu soal. Ini aturan permainan, bukan animasi.
  static const Duration waktuSoal = Duration(seconds: 15);

  /// Kurva umum untuk perubahan warna dan transisi.
  static const Curve kurva = Curves.easeOutCubic;

  /// Kurva untuk skor akhir yang menghitung naik.
  static const Curve kurvaSkor = Curves.easeOutCubic;

  /// Kurva untuk bar waktu.
  static const Curve kurvaWaktu = Curves.linear;

  /// Mengembalikan [durasi], atau nol jika animasi dimatikan di perangkat.
  static Duration durasi(BuildContext context, Duration durasi) {
    return MediaQuery.disableAnimationsOf(context) ? Duration.zero : durasi;
  }

  /// Membuat rute halaman dengan transisi fade sepanjang [halaman].
  ///
  /// Durasi transisi menjadi nol jika animasi dimatikan, sehingga Hero dan
  /// halaman baru langsung tampil.
  static Route<T> rute<T>(BuildContext context, WidgetBuilder builder) {
    final Duration d = durasi(context, halaman);
    return PageRouteBuilder<T>(
      transitionDuration: d,
      reverseTransitionDuration: d,
      pageBuilder: (
        BuildContext context,
        Animation<double> animation,
        Animation<double> secondaryAnimation,
      ) {
        return builder(context);
      },
      transitionsBuilder: (
        BuildContext context,
        Animation<double> animation,
        Animation<double> secondaryAnimation,
        Widget child,
      ) {
        if (d == Duration.zero) return child;
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: kurva),
          child: child,
        );
      },
    );
  }
}
