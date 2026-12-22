import 'package:flutter/material.dart';

void main() => runApp(const TemanWargaApp());

class TemanWargaApp extends StatelessWidget {
  const TemanWargaApp({super.key});

  @override
  Widget build(BuildContext context) {
    const emerald = Color(0xFF087B55);
    const navy = Color(0xFF0A1F44);
    const ivory = Color(0xFFFFFFF0);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TEMAN WARGA',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: ivory,
        colorScheme: ColorScheme.fromSeed(
          seedColor: emerald,
          primary: emerald,
          secondary: const Color(0xFFD4AF37),
          surface: ivory,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: navy,
          foregroundColor: ivory,
          centerTitle: false,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  static const categories = <({IconData icon, String title, String subtitle})>[
    (icon: Icons.account_balance_outlined, title: 'Layanan Publik', subtitle: 'Informasi layanan masyarakat'),
    (icon: Icons.emergency_outlined, title: 'Kontak Darurat', subtitle: 'Nomor penting dan bantuan'),
    (icon: Icons.location_city_outlined, title: 'Fasilitas Umum', subtitle: 'Cari fasilitas di sekitar wilayah'),
    (icon: Icons.campaign_outlined, title: 'Pengumuman', subtitle: 'Informasi dan kabar terverifikasi'),
    (icon: Icons.work_outline, title: 'Lowongan', subtitle: 'Peluang kerja komunitas'),
    (icon: Icons.volunteer_activism_outlined, title: 'Program Sosial', subtitle: 'Bantuan dan kegiatan sosial'),
    (icon: Icons.report_problem_outlined, title: 'Aspirasi', subtitle: 'Sampaikan masukan dengan aman'),
    (icon: Icons.info_outline, title: 'Tentang', subtitle: 'Kenali TEMAN WARGA'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('TEMAN WARGA', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1)),
            Text('Satu Aplikasi, Banyak Manfaat.', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w400)),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.place_outlined, color: Color(0xFFFFFFF0)),
            label: const Text('Pilih Wilayah', style: TextStyle(color: Color(0xFFFFFFF0))),
          ),
        ],
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: [
          _homeContent(context),
          const _PlaceholderPage(title: 'Jelajahi', message: 'Pencarian informasi wilayah akan tersedia di tahap berikutnya.'),
          const _PlaceholderPage(title: 'Tersimpan', message: 'Simpan informasi publik agar mudah dibuka kembali.'),
          const _PlaceholderPage(title: 'Akun', message: 'Akun hanya diperlukan untuk admin. Masyarakat dapat membaca tanpa login.'),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) => setState(() => selectedIndex = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Beranda'),
          NavigationDestination(icon: Icon(Icons.explore_outlined), label: 'Jelajahi'),
          NavigationDestination(icon: Icon(Icons.bookmark_border), label: 'Tersimpan'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Akun'),
        ],
      ),
    );
  }

  Widget _homeContent(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF087B55), Color(0xFF0A1F44)]),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Halo, Warga Indonesia!', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('Temukan informasi publik dan layanan komunitas dari wilayah pilihan Anda.', style: TextStyle(color: Colors.white, height: 1.4)),
              SizedBox(height: 12),
              Text('Pilih wilayah untuk mulai menjelajah.', style: TextStyle(color: Color(0xFFFFE7A3), fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const Text('Jelajahi Layanan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0A1F44))),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.25,
          ),
          itemBuilder: (context, index) {
            final item = categories[index];
            return Card(
              elevation: 0,
              color: const Color(0xFFE8F0EC),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${item.title} akan hadir pada tahap berikutnya.')),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(item.icon, color: const Color(0xFF087B55), size: 28),
                      const SizedBox(height: 9),
                      Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0A1F44))),
                      const SizedBox(height: 4),
                      Text(item.subtitle, style: const TextStyle(fontSize: 11, color: Colors.black54)),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        const Text('Informasi publik akan menampilkan sumber dan tanggal verifikasi.', style: TextStyle(fontSize: 12, color: Colors.black54)),
      ],
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.title, required this.message});
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.construction_outlined, size: 42, color: Color(0xFF087B55)),
        const SizedBox(height: 12),
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(message, textAlign: TextAlign.center),
      ]),
    ),
  );
}
