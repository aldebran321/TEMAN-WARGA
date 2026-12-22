# TEMAN WARGA
**Satu Aplikasi, Banyak Manfaat.**

TEMAN WARGA adalah aplikasi informasi dan layanan komunitas untuk masyarakat Indonesia. Akses informasi publik dirancang terbuka tanpa akun; akun hanya diperlukan untuk admin.

## Status
Starter project v0.1.0. Kerangka awal ini belum terhubung ke Supabase dan belum dinyatakan siap produksi.

## Struktur
- `mobile/` — aplikasi Android Flutter.
- `admin-web/` — rancangan awal dashboard admin.
- `supabase/schema/` — draf skema database.
- `docs/` — keputusan produk, arsitektur, roadmap, dan catatan keamanan.

## Menjalankan aplikasi
```bash
cd mobile
flutter pub get
flutter analyze
flutter test
flutter run
```

## Prinsip penting
- Informasi publik harus mencantumkan sumber dan waktu verifikasi.
- Pengguna publik dapat membaca tanpa login.
- Admin pusat dan admin wilayah harus memiliki otorisasi berbasis keanggotaan wilayah.
- Data identitas pelapor harus privat.
- Jangan pernah menaruh Supabase service-role key di aplikasi klien.
- SQL dalam starter ini adalah draf untuk ditinjau dan diuji, bukan migrasi produksi.

## CI
GitHub Actions menjalankan analyze, test, dan debug APK ketika kode Flutter berubah.
