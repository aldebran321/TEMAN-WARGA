# Baseline Keamanan Teknis — Teman Warga
**Versi:** 1.0-draft

## Android client
- Minta izin Android hanya saat fitur memerlukannya; jelaskan tujuan sebelum permintaan izin.
- Hindari izin lokasi, kontak, SMS, kamera, mikrofon, dan penyimpanan jika tidak diperlukan.
- Jangan menyimpan token rahasia atau kredensial admin di APK.
- Gunakan HTTPS untuk semua komunikasi jaringan.
- Jangan menulis data pribadi atau token ke log.
- Validasi input dan batasi ukuran/jenis file sebelum upload.
- Terapkan pembaruan dependency dan pemeriksaan kerentanan sebelum rilis.
- Gunakan backup/penyimpanan lokal secara sadar; data lokal yang sensitif harus dilindungi.

## Backend (wajib sebelum akun/UGC/sinkronisasi diaktifkan)
- Terapkan autentikasi dan otorisasi di server; jangan percaya role dari client.
- Terapkan prinsip least privilege dan isolasi data berdasarkan wilayah/tenant.
- RLS harus aktif dan diuji untuk setiap tabel yang memuat data pengguna.
- Bucket file privat secara default; signed URL berumur pendek bila diperlukan.
- Batasi MIME, ukuran file, dan jenis file; lakukan pemeriksaan malware bila sesuai.
- Pisahkan akun admin, wajibkan MFA bila tersedia, dan audit tindakan admin.
- Rate limit login, pembuatan laporan, komentar, dan endpoint publik.
- Backup terenkripsi, uji pemulihan, monitoring, dan retensi terdefinisi.
- Rahasia hanya di secret manager/environment aman; rotasi bila terpapar.
- Uji akses lintas akun/wilayah, IDOR, privilege escalation, dan kebocoran data sebelum rilis.

## Gerbang go-live
Tidak boleh membuka pendaftaran, UGC, atau upload sampai arsitektur backend, RLS, audit log, penghapusan, backup, dan incident response telah diuji. Checklist ini bukan bukti bahwa kontrol tersebut sudah diterapkan.
