# NusaKas

Aplikasi Flutter sederhana untuk mencatat pemasukan dan pengeluaran kas himpunan.
Data disimpan di memori saat aplikasi berjalan.

## Fitur

- Melihat saldo, total pemasukan, dan total pengeluaran.
- Melihat daftar transaksi dengan `ListView`.
- Menghapus transaksi dengan geser (`Dismissible`).
- Menambah transaksi lewat form dengan validasi `GlobalKey<FormState>`.

## Halaman

### Home Screen

Menampilkan saldo kas, total pemasukan, total pengeluaran, dan daftar transaksi.
Geser satu transaksi ke kiri untuk menghapusnya.

![Home Screen](docs/screenshots/home_screen.png)

### Tambah Transaksi

Form berisi keterangan, nominal, dan jenis transaksi.
Tombol **Simpan** memeriksa input sebelum menyimpan.

![Tambah Transaksi](docs/screenshots/tambah_transaksi_screen.png)

## Struktur folder

```
lib/
├── main.dart
├── domain/
│   ├── kas_calculator.dart
│   └── models/
│       └── transaksi.dart
├── data/
│   └── repositories/
│       └── transaksi_repository.dart
└── ui/
    └── kas/
        ├── kas_view_model.dart
        ├── home_screen.dart
        └── tambah_transaksi_screen.dart
test/
├── unit/
│   └── kas_calculator_test.dart
└── widget/
    └── tambah_transaksi_screen_test.dart
integration_test/
└── app_test.dart
```

## Aturan validasi

`KasCalculator.validasiTambah()` menolak input berikut:

- Nominal nol.
- Nominal negatif.
- Pengeluaran yang lebih besar dari saldo.

Pengeluaran yang tepat sama dengan saldo tetap diterima.

## Cara menjalankan

```bash
flutter pub get
flutter run
```

## Hasil test

### Unit test dan widget test

11 unit test di `test/unit/` dan 3 widget test di `test/widget/`.
Semua test lulus.

![Hasil flutter test](docs/screenshots/hasil_unit_widget_test.png)

```bash
flutter test
```

### Integration test

Satu integration test di `integration_test/app_test.dart`.
Test ini menambah dua transaksi, lalu memeriksa saldo `Rp 250.000`.

![Hasil integration test](docs/screenshots/hasil_integration_test.png)

```bash
flutter test integration_test -d linux
```

Pada mesin ini tidak ada emulator atau HP yang terhubung, jadi integration test
dijalankan pada perangkat **Linux desktop**. Di emulator atau HP, ganti `linux`
dengan id perangkat Anda:

```bash
flutter test integration_test -d <device-id>
```

## Catatan tentang screenshot

- Gambar halaman dibuat dari render widget asli aplikasi dengan ukuran layar
  ponsel (420 x 880). Skripnya ada di `tool/screenshot_test.dart`, dan tidak ikut
  berjalan saat `flutter test` karena berada di luar folder `test/`:

  ```bash
  flutter test tool/screenshot_test.dart
  ```

- Gambar hasil test dibuat dari keluaran asli perintah `flutter test` di atas.
