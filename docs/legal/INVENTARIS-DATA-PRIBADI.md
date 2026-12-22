# Inventaris Data Pribadi — Teman Warga
**Versi:** 1.0-draft | **Tanggal:** 22 Desember 2026

## Kondisi implementasi yang terverifikasi dari kode saat ini
| Data/aktivitas | Lokasi | Tujuan | Status |
|---|---|---|---|
| Pilihan wilayah berjenjang | SharedPreferences pada perangkat | Menyimpan wilayah pilihan | Aktif lokal |
| Kategori tersimpan | SharedPreferences pada perangkat | Bookmark kategori | Aktif lokal |
| Akun/login warga | Belum ditemukan pada kode yang ditinjau | — | Belum aktif |
| Unggahan/komentar/laporan warga | Belum ditemukan pada kode yang ditinjau | — | Belum aktif |
| Sinkronisasi cloud | Belum ditemukan pada kode yang ditinjau | — | Belum aktif |

## Gerbang sebelum fitur baru
Sebelum menambah login, analitik, notifikasi, lokasi, unggahan, formulir, atau sinkronisasi:
1. Catat setiap kolom/atribut, sumber, tujuan spesifik, dasar pemrosesan, kategori subjek, penerima, prosesor, lokasi pemrosesan, retensi, dan cara penghapusan.
2. Tentukan apakah data termasuk data pribadi spesifik atau data anak.
3. Tentukan apakah persetujuan diperlukan; jangan menjadikan persetujuan sebagai satu-satunya dasar untuk semua pemrosesan.
4. Tampilkan pemberitahuan sebelum pengumpulan dan sediakan mekanisme hak subjek data.
5. Uji alur penghapusan pada perangkat, backup, log, dan vendor terkait.
6. Dokumentasikan penilaian dampak bila pemrosesan berisiko tinggi.

## Larangan desain
- Jangan meminta NIK/KK untuk sekadar memilih wilayah.
- Jangan meminta akses GPS bila pemilih wilayah manual sudah cukup.
- Jangan memublikasikan nomor telepon, alamat rumah, identitas pelapor, atau data anak.
- Jangan memasukkan token, password, secret, atau kredensial ke log, source code, maupun laporan insiden.

**Catatan:** Inventaris ini hanya mencerminkan file yang diperiksa; belum merupakan audit menyeluruh terhadap layanan pihak ketiga, konfigurasi rilis, atau backend yang mungkin ditambahkan kemudian.
