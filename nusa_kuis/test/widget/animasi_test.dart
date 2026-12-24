import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kuis/data/repositories/soal_repository.dart';
import 'package:nusa_kuis/ui/hasil/hasil_screen.dart';
import 'package:nusa_kuis/ui/kategori/kategori_screen.dart';
import 'package:nusa_kuis/ui/kuis/kuis_screen.dart';
import 'package:nusa_kuis/ui/kuis/widgets/bar_waktu.dart';
import 'package:nusa_kuis/ui/kuis/widgets/pilihan_jawaban.dart';

const Color hijauBenar = Color(0xFF16A34A);
const Color merahSalah = Color(0xFFDC2626);

/// Membungkus layar dengan MaterialApp. Jika [tanpaAnimasi] bernilai `true`,
/// MediaQuery diberi `disableAnimations: true` seperti pengaturan perangkat.
Widget bungkus(Widget child, {bool tanpaAnimasi = false}) {
  return MaterialApp(
    home: Builder(
      builder: (BuildContext context) {
        if (!tanpaAnimasi) return child;
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: true),
          child: child,
        );
      },
    ),
  );
}

Future<void> aturLayar(WidgetTester tester) async {
  tester.view.physicalSize = const Size(412, 915);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

/// Mengambil warna target dari AnimatedContainer pilihan ke-[indeks].
Color? warnaPilihan(WidgetTester tester, int indeks) {
  final Finder kontainer = find
      .descendant(
        of: find.byKey(ValueKey<String>('pilihan-$indeks')),
        matching: find.byType(AnimatedContainer),
      )
      .first;
  final BoxDecoration dekorasi =
      tester.widget<AnimatedContainer>(kontainer).decoration! as BoxDecoration;
  return dekorasi.color;
}

void main() {
  const SoalRepository repo = SoalRepository();

  testWidgets('KategoriScreen menampilkan tiga kategori dengan ikon Hero',
      (WidgetTester tester) async {
    await aturLayar(tester);
    await tester.pumpWidget(bungkus(const KategoriScreen()));

    expect(find.text('NusaKuis'), findsOneWidget);
    for (final String nama in SoalRepository.daftarKategori) {
      expect(find.text(nama), findsOneWidget);
      expect(
        find.byWidgetPredicate((Widget w) => w is Hero && w.tag == 'ikon-$nama'),
        findsOneWidget,
      );
    }
    expect(find.byType(Hero), findsNWidgets(3));
  });

  testWidgets('Mengetuk kategori membuka KuisScreen dengan ikon Hero tujuan',
      (WidgetTester tester) async {
    await aturLayar(tester);
    await tester.pumpWidget(bungkus(const KategoriScreen()));

    await tester.tap(find.text('Sejarah'));
    await tester.pump();
    // Selama transisi, Hero sumber dan tujuan sama-sama memakai tag yang sama.
    await tester.pump(const Duration(milliseconds: 150));
    expect(
      find.byWidgetPredicate((Widget w) => w is Hero && w.tag == 'ikon-Sejarah'),
      findsNWidgets(2),
    );

    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(KuisScreen), findsOneWidget);
    expect(
      find.byWidgetPredicate((Widget w) => w is Hero && w.tag == 'ikon-Sejarah'),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
      'Jawaban benar menjadi hijau, skor berganti lewat AnimatedSwitcher, bar waktu berhenti',
      (WidgetTester tester) async {
    await aturLayar(tester);
    final soal = repo.soalUntuk('Sejarah').first;
    await tester.pumpWidget(bungkus(const KuisScreen(kategori: 'Sejarah')));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text(soal.pertanyaan), findsOneWidget);
    expect(find.byType(PilihanJawaban), findsNWidgets(4));
    expect(find.byKey(const ValueKey<int>(0)), findsOneWidget);
    for (int i = 0; i < 4; i++) {
      expect(warnaPilihan(tester, i), Colors.white);
    }

    // Bar waktu mulai berjalan saat soal tampil.
    final BarWaktuState bar = tester.state(find.byType(BarWaktu));
    expect(bar.sedangBerjalan, isTrue);
    final double progresAwal = bar.progres;
    await tester.pump(const Duration(seconds: 2));
    expect(bar.progres, greaterThan(progresAwal));

    await tester.tap(find.text(soal.pilihan[soal.jawabanBenar]));
    await tester.pump();

    // AnimatedContainer langsung menargetkan warna hijau.
    expect(warnaPilihan(tester, soal.jawabanBenar), hijauBenar);
    final AnimatedContainer akarBenar = tester.widget<AnimatedContainer>(
      find
          .descendant(
            of: find.byKey(ValueKey<String>('pilihan-${soal.jawabanBenar}')),
            matching: find.byType(AnimatedContainer),
          )
          .first,
    );
    expect(akarBenar.duration, const Duration(milliseconds: 250));

    await tester.pump(const Duration(milliseconds: 300));

    // Skor 25 muncul sebagai anak AnimatedSwitcher dengan ValueKey(skor).
    expect(find.byKey(const ValueKey<int>(25)), findsOneWidget);
    expect(
      find.ancestor(
        of: find.byKey(const ValueKey<int>(25)),
        matching: find.byType(AnimatedSwitcher),
      ),
      findsWidgets,
    );
    expect(find.text('25'), findsOneWidget);
    expect(find.text('Jawaban benar! Hebat.'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Soal Berikutnya'), findsOneWidget);

    // Bar waktu berhenti dengan stop() setelah pengguna menjawab.
    expect(bar.sedangBerjalan, isFalse);
    final double progresBerhenti = bar.progres;
    await tester.pump(const Duration(seconds: 5));
    expect(bar.progres, progresBerhenti);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Jawaban salah menjadi merah dan jawaban benar ditandai hijau',
      (WidgetTester tester) async {
    await aturLayar(tester);
    final soal = repo.soalUntuk('Sejarah').first;
    final int indeksSalah = (soal.jawabanBenar + 1) % 4;
    await tester.pumpWidget(bungkus(const KuisScreen(kategori: 'Sejarah')));
    await tester.pump();

    await tester.tap(find.text(soal.pilihan[indeksSalah]));
    await tester.pump();

    expect(warnaPilihan(tester, indeksSalah), merahSalah);
    expect(warnaPilihan(tester, soal.jawabanBenar), hijauBenar);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.textContaining('Jawaban salah'), findsOneWidget);
    expect(find.byKey(const ValueKey<int>(0)), findsOneWidget);

    // Ketukan kedua pada pilihan benar tidak menambah skor.
    await tester.tap(find.text(soal.pilihan[soal.jawabanBenar]));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const ValueKey<int>(0)), findsOneWidget);
    expect(find.byKey(const ValueKey<int>(25)), findsNothing);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Waktu habis menghentikan bar dan menandai jawaban benar',
      (WidgetTester tester) async {
    await aturLayar(tester);
    final soal = repo.soalUntuk('Fakultas').first;
    await tester.pumpWidget(bungkus(const KuisScreen(kategori: 'Fakultas')));
    await tester.pump();

    final BarWaktuState bar = tester.state(find.byType(BarWaktu));
    expect(bar.progres, 0);
    expect(find.text('15 dtk'), findsOneWidget);

    await tester.pump(const Duration(seconds: 15, milliseconds: 50));
    await tester.pump();

    expect(bar.progres, 1);
    expect(bar.sedangBerjalan, isFalse);
    expect(find.textContaining('Waktu habis!'), findsOneWidget);
    expect(warnaPilihan(tester, soal.jawabanBenar), hijauBenar);
    expect(find.byKey(const ValueKey<int>(0)), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Soal Berikutnya'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
      'Alur kuis sampai HasilScreen: skor menghitung naik dan Ulangi Kuis berfungsi',
      (WidgetTester tester) async {
    await aturLayar(tester);
    final daftar = repo.soalUntuk('Fasilitas');
    await tester.pumpWidget(bungkus(const KuisScreen(kategori: 'Fasilitas')));
    await tester.pump();

    for (int i = 0; i < daftar.length; i++) {
      final soal = daftar[i];
      await tester.tap(find.text(soal.pilihan[soal.jawabanBenar]));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      final String label =
          i == daftar.length - 1 ? 'Lihat Hasil' : 'Soal Berikutnya';
      expect(find.widgetWithText(FilledButton, label), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, label));
      await tester.pump();

      if (i < daftar.length - 1) {
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text(daftar[i + 1].pertanyaan), findsOneWidget);
        // Bar waktu mulai lagi dari awal untuk soal baru.
        final BarWaktuState barBaru = tester.state(find.byType(BarWaktu));
        expect(barBaru.progres, lessThan(0.1));
        expect(barBaru.sedangBerjalan, isTrue);
      }
    }

    // TweenAnimationBuilder mulai dari 0 lalu menghitung naik.
    await tester.pump(const Duration(milliseconds: 100));
    final Finder angka = find.descendant(
      of: find.byKey(const ValueKey<String>('hitung-skor')),
      matching: find.byType(Text),
    );
    final int nilaiTengah = int.parse(tester.widget<Text>(angka).data!);
    expect(nilaiTengah, greaterThan(0));
    expect(nilaiTengah, lessThan(100));

    await tester.pump(const Duration(milliseconds: 1300));
    expect(find.byType(HasilScreen), findsOneWidget);
    expect(find.text('100'), findsOneWidget);
    expect(find.text('dari 100'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Ulangi Kuis'), findsOneWidget);

    // Tombol Ulangi Kuis membuka KuisScreen baru dengan skor 0.
    await tester.tap(find.widgetWithText(FilledButton, 'Ulangi Kuis'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(KuisScreen), findsOneWidget);
    expect(find.byType(HasilScreen), findsNothing);
    expect(find.text(daftar.first.pertanyaan), findsOneWidget);
    expect(find.byKey(const ValueKey<int>(0)), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Durasi animasi menjadi nol saat disableAnimations bernilai true',
      (WidgetTester tester) async {
    await aturLayar(tester);
    final soal = repo.soalUntuk('Sejarah').first;
    await tester.pumpWidget(
      bungkus(const KuisScreen(kategori: 'Sejarah'), tanpaAnimasi: true),
    );
    await tester.pump();

    await tester.tap(find.text(soal.pilihan[soal.jawabanBenar]));
    await tester.pump();

    final AnimatedContainer akar = tester.widget<AnimatedContainer>(
      find
          .descendant(
            of: find.byKey(ValueKey<String>('pilihan-${soal.jawabanBenar}')),
            matching: find.byType(AnimatedContainer),
          )
          .first,
    );
    expect(akar.duration, Duration.zero);
    expect(warnaPilihan(tester, soal.jawabanBenar), hijauBenar);

    final AnimatedSwitcher switcherSkor = tester.widget<AnimatedSwitcher>(
      find
          .ancestor(
            of: find.byKey(const ValueKey<int>(25)),
            matching: find.byType(AnimatedSwitcher),
          )
          .first,
    );
    expect(switcherSkor.duration, Duration.zero);
    expect(find.text('25'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());

    // HasilScreen langsung menampilkan skor akhir tanpa menunggu animasi.
    await tester.pumpWidget(
      bungkus(
        const HasilScreen(kategori: 'Sejarah', skor: 75),
        tanpaAnimasi: true,
      ),
    );
    await tester.pump();

    final TweenAnimationBuilder<double> tween =
        tester.widget<TweenAnimationBuilder<double>>(
      find.byKey(const ValueKey<String>('hitung-skor')),
    );
    expect(tween.duration, Duration.zero);
    expect(find.text('75'), findsOneWidget);
  });
}
