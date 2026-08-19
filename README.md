# Slicing App — Registrasi Proses Pendaftaran

Aplikasi Flutter yang menampilkan halaman pendaftar (dashboard) beserta proses
pendaftaran, berupa slicing/preview tampilan UI.

> [!NOTE]
> Project ini adalah hasil slicing tampilan, data masih statis/disimpan di dalam
> state (Riverpod).

## Preview

![Pendaftar Page](screenshots/result-system.JPG)

## Fitur

- Halaman utama pendaftar dengan sapaan pengguna
- Kartu jadwal ujian seleksi
- Kartu administrasi (berkas dokumen & biodata peserta)
- Proses pendaftaran bertahap (5 langkah) yang bisa diklik untuk
  menandai langkah aktif

## Teknologi

- Flutter (Dart SDK `>=3.0.0 <4.0.0`)
- [Riverpod](https://riverpod.dev) (`flutter_riverpod`) untuk state management

## Struktur Project

```
lib/
├── main.dart                        # Entry point + SlicingApp
├── models/                          # Model data
│   └── registration_step_item.dart  # RegistrationStepItem
├── providers/                       # Riverpod providers & state
│   └── registration_process_provider.dart
├── screens/                         # Halaman UI
│   └── pendaftar_page.dart          # PendaftarPage
├── widgets/                         # Widget reusable
│   ├── administration_cards.dart
│   ├── circle_icon.dart
│   ├── greeting_section.dart
│   ├── process_header.dart
│   ├── registration_process_card.dart
│   ├── schedule_card.dart
│   ├── section_title.dart
│   └── step_item.dart
└── utils/                           # Konstanta & helper
    └── colors.dart                  # Palet warna
```

## Cara Menjalankan

```bash
# Install dependencies
flutter pub get

# Jalankan di emulator Android / device (mis. MEmu)
flutter run -d 127.0.0.1:21503

# Atau di browser
flutter run -d chrome
```

## Test

```bash
flutter test
```