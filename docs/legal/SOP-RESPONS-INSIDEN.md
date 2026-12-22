# SOP Respons Insiden Keamanan dan Data — Teman Warga
**Versi:** 1.0-draft

## Tujuan
Menangani dugaan akses tanpa izin, kebocoran data, akun admin diambil alih, malware, kehilangan perangkat admin, dan gangguan layanan.

## Tahapan
1. **Terima dan catat:** waktu diketahui, pelapor, sistem terdampak, gejala, bukti awal, serta tingkat urgensi. Jangan menaruh data sensitif di kanal publik.
2. **Triage:** tentukan apakah menyangkut keselamatan manusia, data pribadi, akun istimewa, atau ketersediaan layanan.
3. **Containment:** cabut sesi/token, nonaktifkan kredensial terdampak, batasi akses, isolasi komponen bila perlu. Jangan menghapus bukti.
4. **Investigasi:** simpan log yang relevan secara aman, tentukan cakupan, jenis data, subjek terdampak, waktu paparan, dan vendor yang terlibat.
5. **Mitigasi/pemulihan:** perbaiki akar masalah, rotasi rahasia, pulihkan dari backup bersih, dan uji kontrol.
6. **Pemberitahuan:** bila terjadi kegagalan pelindungan data pribadi, jalankan pemberitahuan tertulis kepada subjek data dan lembaga yang berwenang sesuai UU PDP, termasuk tenggat 3 x 24 jam apabila Pasal 46 berlaku. Isi pemberitahuan harus mengikuti ketentuan hukum.
7. **Evaluasi:** dokumentasikan akar masalah, dampak, tindakan korektif, penanggung jawab, dan tanggal penutupan.

## Eskalasi
- Ancaman keselamatan/kejahatan: hubungi otoritas/layanan darurat yang berwenang.
- Insiden data pribadi: eskalasi segera kepada pengelola dan penasihat hukum/privasi.
- Vendor: aktifkan prosedur insiden dalam kontrak dan minta bukti penanganan.

## Kontak operasional
Bentuk pengelola yang dipilih: **Organisasi atau komunitas**.
Nama resmi organisasi/komunitas: **[BELUM DITETAPKAN]**
Penanggung jawab insiden dari organisasi/komunitas: **[BELUM DITETAPKAN]**
Kontak internal darurat: **[BELUM DITETAPKAN]**
Kontak privasi publik: **[EMAIL RESMI BELUM DISEDIAKAN]**

Jangan mengumumkan bahwa tidak ada dampak sebelum investigasi cukup. SOP ini harus diuji melalui simulasi sebelum layanan publik berjalan.
