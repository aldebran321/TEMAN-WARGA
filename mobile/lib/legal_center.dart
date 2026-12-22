import 'package:material_ui/material_ui.dart';

const _navy = Color(0xFF0A1F44);
const _green = Color(0xFF087B55);
const _ivory = Color(0xFFFFFFF0);

class LegalCenterPage extends StatelessWidget {
  const LegalCenterPage({super.key});

  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Privasi & Perlindungan'),
            bottom: const TabBar(
              isScrollable: true,
              tabs: [
                Tab(text: 'Privasi'),
                Tab(text: 'Ketentuan'),
                Tab(text: 'Komunitas'),
              ],
            ),
          ),
          backgroundColor: _ivory,
          body: const TabBarView(
            children: [
              _LegalDocument(
                title: 'Kebijakan Privasi',
                intro: 'Teman Warga adalah aplikasi independen, bukan aplikasi resmi pemerintah.',
                sections: [
                  ('Data pada versi saat ini', 'Pilihan wilayah dan kategori tersimpan disimpan secara lokal pada perangkat. Fitur akun warga, unggahan, laporan publik, dan sinkronisasi cloud belum aktif menurut kode aplikasi yang diperiksa.'),
                  ('Penggunaan data', 'Data hanya boleh diproses untuk tujuan yang dijelaskan secara transparan dan berdasarkan dasar pemrosesan yang sah. Data yang tidak diperlukan tidak boleh diminta.'),
                  ('Data sensitif', 'Jangan mengirim NIK, nomor KK, data kesehatan, data anak, alamat rumah, atau lokasi presisi melalui aplikasi versi ini.'),
                  ('Hak pengguna', 'Permintaan akses, koreksi, penghapusan, penarikan persetujuan, atau pertanyaan privasi membutuhkan kanal kontak pengelola yang aktif. Kanal tersebut belum dikonfigurasi pada versi pengembangan ini.'),
                  ('Keamanan dan insiden', 'Pengelola wajib membatasi akses, melindungi data, dan menjalankan prosedur respons insiden serta pemberitahuan sesuai hukum yang berlaku.'),
                  ('Status dokumen', 'Draf v1.0. Bentuk pengelola yang dipilih adalah organisasi atau komunitas. Nama resmi, status hukum, alamat korespondensi, dan kontak resmi belum ditetapkan. Dokumen final harus ditinjau sebelum rilis publik.'),
                ],
              ),
              _LegalDocument(
                title: 'Syarat & Ketentuan',
                intro: 'Gunakan Teman Warga secara sah, bertanggung jawab, dan dengan menghormati hak warga lain.',
                sections: [
                  ('Status layanan', 'Teman Warga bukan aplikasi resmi pemerintah, bukan kanal pengaduan resmi pemerintah, dan bukan pengganti layanan darurat.'),
                  ('Informasi publik', 'Informasi dapat berubah. Pengguna harus memeriksa sumber resmi, tanggal verifikasi, dan mengonfirmasi informasi penting kepada penyedia layanan.'),
                  ('Konten pengguna', 'Jika kontribusi warga kelak diaktifkan, konten harus sah dan tidak boleh berisi penipuan, ancaman, doxing, fitnah, spam, ujaran kebencian, eksploitasi anak, atau pelanggaran hak.'),
                  ('Layanan darurat', 'Dalam keadaan darurat, hubungi layanan darurat resmi. Jangan mengandalkan aplikasi sebagai satu-satunya sumber informasi keselamatan.'),
                  ('Kontak pengelola', 'Calon pengelola adalah organisasi atau komunitas. Nama resmi, status hukum, pihak yang bertanggung jawab, dan email pengaduan belum dikonfirmasi. Ketentuan ini masih draf dan belum boleh dianggap sebagai dokumen final.'),
                ],
              ),
              _LegalDocument(
                title: 'Pedoman Komunitas',
                intro: 'Ruang komunitas harus aman, relevan, dan menghormati martabat serta privasi warga.',
                sections: [
                  ('Konten dilarang', 'Ancaman kekerasan, doxing, penyebaran data pribadi tanpa dasar sah, fitnah, pelecehan, penipuan, impersonasi instansi, hoaks berbahaya, spam, malware, dan eksploitasi anak.'),
                  ('Pelaporan', 'Fitur pelaporan publik belum terhubung ke backend. Jangan mengirim data pribadi atau bukti sensitif melalui kanal yang belum dinyatakan resmi.'),
                  ('Moderasi', 'Sebelum konten publik dibuka, pengelola harus menyediakan petugas moderator, antrean laporan, proses pemeriksaan, pencatatan keputusan, eskalasi, dan mekanisme keberatan.'),
                  ('Perlindungan pelapor', 'Identitas pelapor harus dibatasi aksesnya dan tidak boleh dipublikasikan kepada pihak yang dilaporkan tanpa dasar yang sah.'),
                  ('Status fitur', 'Komentar, chat warga, unggahan foto/video, dan laporan publik tidak boleh diaktifkan sebelum sistem moderasi dan perlindungan data siap.'),
                ],
              ),
            ],
          ),
        ),
      );
}

class _LegalDocument extends StatelessWidget {
  const _LegalDocument({
    required this.title,
    required this.intro,
    required this.sections,
  });

  final String title;
  final String intro;
  final List<(String, String)> sections;

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.shield_outlined, color: _green, size: 42),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: _navy)),
          const SizedBox(height: 8),
          Text(intro, style: const TextStyle(height: 1.5)),
          const SizedBox(height: 12),
          const Card(
            elevation: 0,
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: _green),
                  SizedBox(width: 8),
                  Expanded(child: Text('DOKUMEN DRAF — calon pengelola: organisasi/komunitas. Nama resmi, status hukum, alamat, dan kanal kontak belum dikonfirmasi. Ini bukan bukti kepatuhan hukum.')),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          ...sections.map((section) => Card(
                elevation: 0,
                child: ExpansionTile(
                  title: Text(section.$1, style: const TextStyle(fontWeight: FontWeight.w600, color: _navy)),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: [Align(alignment: Alignment.centerLeft, child: Text(section.$2, style: const TextStyle(height: 1.5)))],
                ),
              )),
          const SizedBox(height: 12),
          const Text('Rujukan: UU No. 27 Tahun 2022 tentang Pelindungan Data Pribadi; PP No. 71 Tahun 2019; Permenkominfo No. 5 Tahun 2020 sebagaimana diubah dengan Permenkominfo No. 10 Tahun 2021. Periksa ketentuan terbaru sebelum peluncuran.', style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.5)),
        ],
      );
}

class ReportReadinessPage extends StatelessWidget {
  const ReportReadinessPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Pusat Pelaporan')),
        backgroundColor: _ivory,
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: const [
            Icon(Icons.report_gmailerrorred_outlined, color: _green, size: 48),
            SizedBox(height: 12),
            Text('Pelaporan publik belum aktif', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: _navy)),
            SizedBox(height: 8),
            Text('Aplikasi saat ini belum memiliki backend penerimaan laporan, antrean moderator, atau alamat pengaduan resmi. Tombol kirim laporan tidak ditampilkan agar laporan warga tidak hilang atau terkirim ke tempat yang tidak aman.', style: TextStyle(height: 1.5)),
            SizedBox(height: 16),
            Card(
              elevation: 0,
              child: Padding(
                padding: EdgeInsets.all(14),
                child: Text('Jika menghadapi keadaan darurat atau ancaman langsung, hubungi layanan darurat/otoritas resmi setempat. Jangan memasukkan NIK, nomor KK, alamat rumah, data anak, atau bukti sensitif ke aplikasi pengembangan ini.'),
              ),
            ),
            SizedBox(height: 12),
            Text('Sebelum fitur ini dibuka, pengelola harus menyiapkan kontak pengaduan aktif, autentikasi petugas, pelacakan nomor kasus, moderasi, perlindungan identitas pelapor, retensi, dan jalur eskalasi.', style: TextStyle(height: 1.5)),
          ],
        ),
      );
}
