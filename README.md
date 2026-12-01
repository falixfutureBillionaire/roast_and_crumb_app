# Roast & Crumb — Artisan Coffee & Bakery App

Project **Ujian Tengah Semester (UTS) Pemrograman Mobile 2** — Universitas Teknologi Bandung.

## Identitas Mahasiswa
- **Nama:** Falix Iqbal Wahyudi
- **NIM:** 24552011175
- **Kelas:** TIF RM 24B
- **Mata Kuliah:** Pemrograman Mobile 2 (3 SKS)
- **Dosen Pengampu:** Andri Nugraha Ramdhon, S.Kom., M.Kom.

## Deskripsi Singkat
**Roast & Crumb** adalah aplikasi katalog mobile *Single Screen* bertema **Food & Beverage (Coffee & Artisan Bakery)** menggunakan data dummy lokal yang dirancang dengan estetika *Warm Espresso & Artisan Cream*.

## Implementasi Ketentuan & Nilai Tambah
1. **Single Screen Architecture:** Seluruh eksplorasi menu, pencarian, filter kategori, filter favorit, hingga pratinjau detail ukuran sajian (*Modal BottomSheet*) berjalan pada satu halaman utama tanpa perpindahan halaman.
2. **Widget Flutter yang Diterapkan:**
   - `Container`, `Row`, `Column`, dan `Stack` (`Positioned`)
   - `Expanded` dan `Flexible`
   - `ListView` (`ListView` utama & `ListView.separated` horizontal) dan `GridView.builder` (2 kolom)
   - `Image.asset`, `Card`, `Text`, `ChoiceChip`, `TextField`, `SnackBar`, dan `ModalBottomSheet`
3. **Fitur Interaktif:**
   - **Live Search:** Pencarian menu secara *real-time* berdasarkan nama, deskripsi singkat, atau kategori.
   - **Category Filter:** Filter instan antar kategori (*All Menu*, *Signature Coffee*, *Cold Brew*, *Non-Coffee*, *Artisan Pastry*).
   - **Favorite Toggle & Filter:** Menandai item favorit pada setiap kartu sekaligus memfilter daftar khusus menu favorit disertai indikator jumlah favorit.
   - **Interactive Serving Sheet:** Memilih ukuran sajian (*Regular* / *Large*) dengan kalkulasi harga otomatis.
4. **Clean Architecture & Riverpod State Management (Nilai Tambah):**
   - `lib/core/` — Tema warna, konfigurasi `ThemeData`, dan Dart `extension` pemformatan Rupiah.
   - `lib/domain/` — `MenuItemEntity`, kontrak abstrak `MenuRepository`, dan `GetMenuItemsUseCase`.
   - `lib/data/` — `MenuItemModel`, `MenuLocalDataSource` (data dummy), dan `MenuRepositoryImpl`.
   - `lib/presentation/` — State management menggunakan `flutter_riverpod` (`NotifierProvider`) serta pemisahan halaman dan komponen widget.

## Cara Menjalankan
```bash
flutter pub get
flutter run
```
