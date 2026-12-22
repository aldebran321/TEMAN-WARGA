# Status Kepatuhan & Keputusan Go/No-Go — Teman Warga
**Tanggal pemeriksaan:** 22 Desember 2026
**Status keseluruhan:** BELUM SIAP UNTUK PELUNCURAN PUBLIK

## Sudah tersedia di repository
- Draf Kebijakan Privasi, Syarat dan Ketentuan, Pedoman Komunitas.
- Daftar periksa legal.
- Inventaris awal data yang tampak dari kode client.
- Baseline keamanan dan SOP respons insiden/moderasi.
- Pernyataan bahwa aplikasi independen dan bukan aplikasi resmi pemerintah.

## Keputusan bentuk pengelola
- Calon pengelola dipilih sebagai **organisasi atau komunitas**.
- Nama resmi, bentuk/status hukum, pihak yang berwenang mewakili, alamat korespondensi, dan email resmi belum dikonfirmasi.
- Jangan menyebut organisasi/komunitas sebagai badan hukum atau mengajukan pendaftaran atas namanya sebelum status dan kewenangan perwakilan diverifikasi.

## Belum dapat dinyatakan selesai
- Identitas hukum pengelola, alamat korespondensi, email privasi/pengaduan.
- Penelaahan dokumen oleh penasihat hukum Indonesia.
- Penentuan dan penyelesaian pendaftaran PSE sesuai kriteria fungsi aktual.
- Halaman legal yang sudah terintegrasi dan diuji pada aplikasi rilis.
- Backend security review; saat ini fitur akun, UGC, dan sinkronisasi cloud belum aktif menurut kode yang diperiksa.
- Mekanisme laporan publik, antrean moderasi, admin, dan audit trail yang benar-benar berfungsi.
- Pengujian keamanan, backup/restore, dan simulasi insiden.
- Pemeriksaan listing Play Store dan URL kebijakan yang stabil.

## Keputusan
**NO-GO untuk peluncuran publik dengan akun/UGC/cloud atau klaim layanan yang belum diverifikasi.**
Pengembangan internal dan uji APK terbatas dapat dilanjutkan dengan data dummy/non-sensitif. Jangan meminta warga mengirim data pribadi melalui fitur yang belum memiliki backend dan prosedur yang aman.

## Rujukan resmi
- PSE Komdigi — kriteria pendaftaran: https://pse.komdigi.go.id/panduan/kriteria-pendaftaran-pse-lingkup-privat
- PSE Komdigi — FAQ dan alur OSS: https://pse.komdigi.go.id/pertanyaan-umum
- UU 27/2022 — JDIH Komdigi: https://jdih.komdigi.go.id/produk_hukum/view/id/832/t/undangundang%20nomor%2027%20tahun%202022
- Permenkominfo 5/2020 — status/perubahan: https://peraturan.bpk.go.id/Details/203049/permenkominfo-no-5-tahun-2020

Kewajiban PSE bergantung pada fungsi yang benar-benar disediakan; portal resmi menyebut kriteria seperti layanan komunikasi/platform digital, penyediaan informasi elektronik, dan pemrosesan data pribadi untuk aktivitas transaksi elektronik. Lakukan konfirmasi sesuai model operasional dan jalur OSS.
