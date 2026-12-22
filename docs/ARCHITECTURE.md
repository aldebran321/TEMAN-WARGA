# Arsitektur Awal

## Komponen
1. Flutter Android untuk masyarakat.
2. Supabase Postgres sebagai sumber data.
3. Supabase Auth untuk admin.
4. Supabase Storage untuk aset yang memang perlu disimpan.
5. Edge Functions untuk operasi tepercaya.
6. Dashboard web admin untuk pengelolaan konten.

## Aturan keamanan
- Aktifkan RLS pada seluruh tabel yang terekspos.
- Akses admin ditentukan oleh membership aktif dan cakupan wilayah.
- Jangan pernah mengirim service-role key ke aplikasi mobile atau web publik.
- Data pelapor dan audit sensitif tidak boleh dapat dibaca anonim.
- Perubahan membership admin dilakukan melalui proses server-side tepercaya.
- Terapkan validasi, moderasi, rate limit, dan audit log pada fitur kiriman masyarakat.

## Offline
Cache hanya konten publik yang aman. Beri label waktu sinkronisasi dan jangan menyajikan data kedaluwarsa seolah-olah baru diverifikasi.
