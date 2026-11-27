# NusaKantin

Aplikasi katalog menu kantin kampus dan pemesanan sederhana berbasis **Flutter** dengan desain responsif Material 3 untuk perangkat HP (portrait & landscape) maupun tablet/layar lebar.

## Fitur Utama

- **Navigasi Adaptif**: Menggunakan `NavigationBar` pada layar `compact` (`< 600 dp`) dan `NavigationRail` pada layar `medium` (`600–839 dp`) serta `expanded` (`>= 840 dp`) berdasarkan `MediaQuery.sizeOf(context)`.
- **Menu Screen Responsif**:
  - **HP (`compact`)**: Menampilkan daftar menu dengan `ListView.builder`, filter kategori menggunakan `Wrap` (`ChoiceChip`), serta detail menu melalui modal bottom sheet.
  - **Tablet / Layar Lebar (`medium` & `expanded`)**: Menampilkan grid menu menggunakan `GridView.builder` dengan `SliverGridDelegateWithMaxCrossAxisExtent` dan panel detail menu (`MenuDetail`) di samping daftar.
- **Panel Detail Adaptif (`LayoutBuilder`)**: `MenuDetail` menyesuaikan susunan horizontal/vertikal berdasarkan ruang dari induknya.
- **Pesanan Screen**: Menampilkan daftar menu yang dipesan, pengatur jumlah porsi, dan ringkasan total harga yang tetap rapi pada mode portrait, landscape, dan tablet.
- **Aksesibilitas & SafeArea**: Seluruh halaman dibungkus `SafeArea` dan bebas overflow pada orientasi landscape maupun skala teks **200%**.

## Struktur Folder

```text
lib/
├── main.dart
├── domain/
│   └── models/
│       └── menu_item.dart
├── data/
│   └── repositories/
│       └── menu_repository.dart
└── ui/
    ├── core/
    │   └── window_size.dart
    ├── menu/
    │   ├── menu_view_model.dart
    │   ├── menu_screen.dart
    │   └── widgets/
    │       ├── menu_list.dart
    │       ├── menu_grid.dart
    │       └── menu_detail.dart
    └── pesanan/
        └── pesanan_screen.dart
test/
└── widget/
    └── responsive_layout_test.dart
```

## Screenshot Aplikasi

### 1. Ukuran HP Portrait (`390 × 844`)

| Menu Screen (`ListView.builder`) | Detail Menu (Bottom Sheet) | Pesanan Screen |
| :---: | :---: | :---: |
| ![HP Portrait Menu](screenshots/hp_portrait_menu.png) | ![HP Portrait Detail](screenshots/hp_portrait_detail.png) | ![HP Portrait Pesanan](screenshots/hp_portrait_pesanan.png) |

### 2. Ukuran HP Landscape (`844 × 390`)

| Menu Screen (Landscape) | Pesanan Screen (Landscape) |
| :---: | :---: |
| ![HP Landscape Menu](screenshots/hp_landscape_menu.png) | ![HP Landscape Pesanan](screenshots/hp_landscape_pesanan.png) |

### 3. Ukuran Tablet (`1024 × 768`)

| Menu Screen (`SliverGridDelegateWithMaxCrossAxisExtent` + `MenuDetail`) | Pesanan Screen (`NavigationRail` + 2 Kolom) |
| :---: | :---: |
| ![Tablet Menu](screenshots/tablet_menu.png) | ![Tablet Pesanan](screenshots/tablet_pesanan.png) |

## Menjalankan Aplikasi & Pengujian

```bash
# Mengambil dependencies
flutter pub get

# Analisis statis
flutter analyze

# Menjalankan widget test responsif
flutter test

# Menjalankan aplikasi
flutter run
```

## Hasil Widget Test (`test/widget/responsive_layout_test.dart`)

Pengujian menggunakan `tester.view.physicalSize` memastikan:
1. Breakpoint `WindowSizeClass`: `compact` (`< 600`), `medium` (`600–839`), dan `expanded` (`>= 840`).
2. Ukuran HP portrait (`390 × 844`) menampilkan `NavigationBar`, `MenuList` (`ListView.builder`), `Wrap` kategori, bottom sheet `MenuDetail`, dan halaman `Pesanan`.
3. Ukuran tablet (`1024 × 768`) menampilkan `NavigationRail`, `MenuGrid` (`SliverGridDelegateWithMaxCrossAxisExtent`), dan panel `MenuDetail` secara berdampingan.
4. Ukuran HP landscape (`844 × 390`) berjalan tanpa error overflow di kedua halaman.
5. Pengujian `textScaler: TextScaler.linear(2.0)` (200%) di ukuran `390×844`, `560×360`, `844×390`, `700×1024`, dan `1024×768` seluruhnya lulus tanpa overflow.
