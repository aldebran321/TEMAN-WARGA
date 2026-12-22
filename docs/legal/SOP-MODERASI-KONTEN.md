# SOP Moderasi dan Penanganan Laporan — Teman Warga
**Versi:** 1.0-draft

## Status
Fitur kontribusi publik belum boleh diaktifkan hanya dengan adanya dokumen ini. Sistem harus memiliki antrean laporan, petugas, kontrol akses, dan jejak audit.

## Kategori prioritas
- **P0 — keselamatan/ancaman langsung:** ancaman kekerasan, eksploitasi anak, doxing yang membahayakan, atau indikasi keadaan darurat. Eskalasi segera.
- **P1 — risiko tinggi:** data pribadi, penipuan aktif, impersonasi instansi, malware, atau hoaks berbahaya. Batasi penyebaran secara proporsional sambil meninjau.
- **P2 — pelanggaran umum:** spam, iklan tidak relevan, pelecehan, atau pelanggaran aturan lain.

## Alur kerja
1. Buat ID kasus dan cap waktu.
2. Simpan referensi konten, kategori laporan, uraian, dan bukti minimum yang diperlukan.
3. Lindungi identitas pelapor dan batasi akses kasus.
4. Tinjau konteks, bukti, dan kemungkinan laporan palsu.
5. Ambil keputusan dengan alasan: tidak melanggar, peringatan, pembatasan, penyembunyian, atau penghapusan.
6. Beri notifikasi yang proporsional kepada pihak terkait.
7. Sediakan kanal keberatan dan peninjauan kedua.
8. Terapkan retensi terbatas dan penghapusan aman untuk bukti kasus.

## Persyaratan teknis sebelum aktivasi
- Tombol lapor pada setiap konten buatan pengguna.
- Formulir tidak meminta NIK/KK atau data berlebihan.
- Rate limit dan perlindungan spam.
- Role moderator terpisah dari admin teknis.
- Audit log untuk keputusan dan perubahan.
- Prosedur permintaan otoritas yang sah.
- Uji skenario P0/P1/P2 dan waktu respons internal.

Jangan menampilkan badge “terverifikasi” tanpa bukti sumber, identitas pemeriksa, dan tanggal pemeriksaan.
