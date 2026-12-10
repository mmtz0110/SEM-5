import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:nusa_kas/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('menambah dua transaksi lalu memeriksa saldo', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    // Transaksi pertama: pemasukan Rp 200.000.
    await tester.tap(find.byKey(const Key('tombol_tambah')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('input_keterangan')),
      'Iuran anggota',
    );
    await tester.enterText(find.byKey(const Key('input_nominal')), '200000');
    await tester.tap(find.byKey(const Key('tombol_simpan')));
    await tester.pumpAndSettle();

    // Transaksi kedua: pemasukan Rp 50.000.
    await tester.tap(find.byKey(const Key('tombol_tambah')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('input_keterangan')),
      'Donasi',
    );
    await tester.enterText(find.byKey(const Key('input_nominal')), '50000');
    await tester.tap(find.byKey(const Key('tombol_simpan')));
    await tester.pumpAndSettle();

    expect(find.text('Iuran anggota'), findsOneWidget);
    expect(find.text('Donasi'), findsOneWidget);
    final teksSaldo = tester.widget<Text>(
      find.byKey(const Key('teks_saldo')),
    );
    expect(teksSaldo.data, 'Rp 250.000');
  });
}
