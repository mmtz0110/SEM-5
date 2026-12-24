# NusaKuis

Aplikasi kuis pengetahuan kampus **Universitas Nusa Putra** yang dibuat dengan Flutter.
Setiap kategori berisi 4 soal, setiap soal punya waktu 15 detik, dan setiap jawaban benar bernilai 25 poin (skor maksimal 100).

## Fitur

- **3 kategori kuis**: Fakultas, Fasilitas, dan Sejarah. Setiap kategori punya ikon sendiri yang dibungkus `Hero`.
- **Umpan balik jawaban**: pilihan yang benar berubah hijau, pilihan yang salah berubah merah. Jika waktu habis, jawaban benar tetap ditandai hijau.
- **Skor langsung**: angka skor berganti dengan `AnimatedSwitcher` yang memakai `key: ValueKey(skor)`.
- **Bar waktu 15 detik**: berjalan saat soal tampil, berhenti dengan `stop()` saat pengguna menjawab, dan controller dibuang di `dispose()`. Bar mulai lagi dari awal untuk soal berikutnya.
- **Layar hasil**: skor akhir menghitung naik dari 0 memakai `TweenAnimationBuilder`, ada tombol **Ulangi Kuis** dan **Kembali ke Kategori**.
- **Menghormati pengaturan animasi**: jika `MediaQuery.disableAnimationsOf(context)` bernilai `true`, semua durasi animasi di `motion.dart` menjadi nol sehingga perubahan langsung tampil.

## Daftar animasi

| Animasi | Jenis | Lokasi |
| --- | --- | --- |
| Perubahan warna pilihan jawaban | Implisit (`AnimatedContainer`, `AnimatedDefaultTextStyle`) | `lib/ui/kuis/widgets/pilihan_jawaban.dart` |
| Pergantian angka skor | Implisit (`AnimatedSwitcher`, `key: ValueKey(skor)`) | `lib/ui/kuis/kuis_screen.dart` |
| Bar waktu 15 detik | Eksplisit (`AnimationController` + `SingleTickerProviderStateMixin`) | `lib/ui/kuis/widgets/bar_waktu.dart` |
| Terbangnya ikon kategori | `Hero` | `lib/ui/kategori/kategori_screen.dart` dan `lib/ui/kuis/kuis_screen.dart` |
| Skor akhir menghitung naik | Implisit (`TweenAnimationBuilder`) | `lib/ui/hasil/hasil_screen.dart` |
| Transisi halaman | `PageRouteBuilder` + `FadeTransition` | `lib/ui/core/motion.dart` |

Semua durasi dan kurva ada di satu file: `lib/ui/core/motion.dart`.
Durasi bar waktu 15 detik adalah aturan permainan, jadi bar tetap berjalan walaupun animasi dekoratif dimatikan.

## Struktur folder

```
lib/
├── main.dart
├── domain/
│   └── models/
│       └── soal.dart
├── data/
│   └── repositories/
│       └── soal_repository.dart
└── ui/
    ├── core/
    │   └── motion.dart
    ├── kategori/
    │   └── kategori_screen.dart
    ├── kuis/
    │   ├── kuis_view_model.dart
    │   ├── kuis_screen.dart
    │   └── widgets/
    │       ├── pilihan_jawaban.dart
    │       └── bar_waktu.dart
    └── hasil/
        └── hasil_screen.dart
test/
└── widget/
    └── animasi_test.dart
```

## Model `Soal`

```dart
class Soal {
  final String id;
  final String kategori;
  final String pertanyaan;
  final List<String> pilihan;
  final int jawabanBenar; // indeks pilihan 0..3
}
```

## Cara menjalankan

Pastikan Flutter sudah terpasang (project ini dibuat dan diuji dengan Flutter 3.50.4 / Dart 3.14.4).

```bash
flutter pub get
flutter run            # pilih emulator atau HP yang terhubung
```

Untuk build web:

```bash
flutter build web
```

## Menjalankan test

```bash
flutter test           # 7 test widget di test/widget/animasi_test.dart
flutter analyze
```

Test mengecek: daftar kategori dan `Hero`, transisi ke layar kuis, warna hijau/merah pilihan jawaban, `AnimatedSwitcher` skor dengan `ValueKey(skor)`, bar waktu berjalan dan berhenti saat menjawab, waktu habis, alur sampai layar hasil (skor menghitung naik dan tombol **Ulangi Kuis**), serta durasi nol saat `disableAnimations` bernilai `true`.

## Screenshot

Screenshot diambil dari aplikasi yang berjalan pada build web (viewport 412 × 915). Di mesin pengembang tidak ada emulator Android atau HP yang terhubung (`adb` tidak tersedia), jadi verifikasi visual dilakukan lewat browser Brave.

| Layar Kategori | Layar Kuis |
| --- | --- |
| ![Layar Kategori](docs/screenshots/kategori.png) | ![Layar Kuis](docs/screenshots/kuis.png) |

| Kuis: jawaban salah | Kuis: jawaban benar |
| --- | --- |
| ![Jawaban salah](docs/screenshots/kuis_salah.png) | ![Jawaban benar](docs/screenshots/kuis_benar.png) |

| Layar Hasil |
| --- |
| ![Layar Hasil](docs/screenshots/hasil.png) |

## Catatan isi kuis

Soal disusun dari informasi publik tentang Universitas Nusa Putra (nusaputra.ac.id, laporan tahunan 2024–2025, dan pemberitaan Gedung C): sejarah dari warung internet dan kursus komputer (2002), Sekolah Tinggi Teknologi Nusa Putra (2007), resmi menjadi universitas pada 2 Februari 2018, dua fakultas utama (FBHP dan FTKD), serta fasilitas kampus seperti perpustakaan digital, Lab, Gedung A dan B, dan Gedung C 10 lantai dengan auditorium berkapasitas 3.000 orang.
