# Database — Wajib Ditinjau Sebelum Produksi

File `supabase/schema/initial_schema.sql` adalah draf awal, bukan migrasi produksi.

Sebelum dipakai:
1. Uji di proyek Supabase development terpisah.
2. Tinjau seluruh policy RLS dengan peran anon, authenticated, admin wilayah, dan admin pusat.
3. Pastikan tidak ada jalur eskalasi hak akses melalui tabel membership.
4. Pastikan identitas pelapor, audit log, dan data privat tidak terbaca publik.
5. Tambahkan validasi input, batas ukuran/MIME file, dan aturan Storage bila diperlukan.
6. Tambahkan indeks berdasarkan query nyata.
7. Buat migration versioned dan backup sebelum deployment.
8. Uji akses lintas wilayah agar admin tidak dapat mengubah wilayah lain.
