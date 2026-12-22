import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'region_catalog.dart';
import 'legal_center.dart';

void main() => runApp(const TemanWargaApp());

const emerald = Color(0xFF087B55);
const navy = Color(0xFF0A1F44);
const ivory = Color(0xFFFFFFF0);
const softGreen = Color(0xFFE8F0EC);
const gold = Color(0xFFD4AF37);

class TemanWargaApp extends StatelessWidget {
  const TemanWargaApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'TEMAN WARGA',
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: ivory,
          colorScheme: ColorScheme.fromSeed(
            seedColor: emerald,
            primary: emerald,
            secondary: gold,
            surface: ivory,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: navy,
            foregroundColor: ivory,
            centerTitle: false,
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        home: const HomePage(),
      );
}

class ServiceCategory {
  const ServiceCategory(this.title, this.subtitle, this.description, this.icon);
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
}

const categories = <ServiceCategory>[
  ServiceCategory('Layanan Publik', 'Informasi layanan masyarakat',
      'Panduan administrasi kependudukan, dokumen publik, dan akses layanan masyarakat. Informasi resmi akan dilengkapi sumber dan tanggal verifikasi.',
      Icons.account_balance_outlined),
  ServiceCategory('Kontak Darurat', 'Nomor penting dan bantuan',
      'Daftar nomor bantuan darurat yang telah diperiksa. Pastikan nomor dan cakupan layanan diverifikasi sebelum digunakan.',
      Icons.emergency_outlined),
  ServiceCategory('Fasilitas Umum', 'Cari fasilitas di wilayah',
      'Direktori fasilitas kesehatan, pendidikan, tempat ibadah, dan fasilitas publik lainnya.',
      Icons.location_city_outlined),
  ServiceCategory('Pengumuman', 'Informasi dan kabar terverifikasi',
      'Pengumuman masyarakat berdasarkan wilayah dengan sumber informasi dan waktu pembaruan.',
      Icons.campaign_outlined),
  ServiceCategory('Lowongan', 'Peluang kerja komunitas',
      'Informasi peluang kerja. Setiap lowongan perlu mencantumkan sumber dan pemeriksaan agar mengurangi risiko penipuan.',
      Icons.work_outline),
  ServiceCategory('Program Sosial', 'Bantuan dan kegiatan sosial',
      'Informasi program sosial dan kegiatan masyarakat. Aplikasi ini bukan penentu kelayakan atau penyalur bantuan.',
      Icons.volunteer_activism_outlined),
  ServiceCategory('Aspirasi', 'Sampaikan masukan dengan aman',
      'Kanal aspirasi akan dilengkapi moderasi dan perlindungan identitas sebelum dibuka untuk pengiriman publik.',
      Icons.record_voice_over_outlined),
  ServiceCategory('Tentang', 'Kenali TEMAN WARGA',
      'TEMAN WARGA adalah aplikasi informasi dan layanan komunitas independen. Aplikasi ini bukan aplikasi resmi pemerintah dan tidak mewakili instansi pemerintah.',
      Icons.info_outline),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  String region = '';
  Set<String> saved = {};
  bool ready = false;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      region = prefs.getString('active_region') ?? '';
      saved = (prefs.getStringList('saved_categories') ?? []).toSet();
      ready = true;
    });
  }

  Future<void> _setRegion(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('active_region', value);
    if (mounted) setState(() => region = value);
  }

  Future<void> _toggleSaved(String title) async {
    final next = {...saved};
    if (!next.add(title)) next.remove(title);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('saved_categories', next.toList());
    if (mounted) setState(() => saved = next);
  }

  Future<void> _chooseRegion() async {
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: ivory,
      builder: (_) => RegionPickerSheet(initialRegion: region),
    );
    if (result != null && result.isNotEmpty) await _setRegion(result);
  }

  void _openCategory(ServiceCategory item) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => CategoryDetailPage(
        category: item,
        isSaved: saved.contains(item.title),
        onToggleSaved: () => _toggleSaved(item.title),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _homeTab(),
      ExploreTab(onOpen: _openCategory),
      SavedTab(savedTitles: saved, onOpen: _openCategory),
      const AccountTab(),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('TEMAN WARGA',
                style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1)),
            Text('Satu Aplikasi, Banyak Manfaat.',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w400)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Pilih wilayah',
            onPressed: _chooseRegion,
            icon: const Icon(Icons.place_outlined),
          ),
        ],
      ),
      body: !ready
          ? const Center(child: CircularProgressIndicator(color: emerald))
          : IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) => setState(() => selectedIndex = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Beranda'),
          NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'Jelajahi'),
          NavigationDestination(icon: Icon(Icons.bookmark_border), selectedIcon: Icon(Icons.bookmark), label: 'Tersimpan'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Akun'),
        ],
      ),
    );
  }

  Widget _homeTab() => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [emerald, navy]),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Halo, Warga Indonesia!',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('Temukan informasi publik dan layanan komunitas dari wilayah pilihan Anda.',
                    style: TextStyle(color: Colors.white, height: 1.4)),
                const SizedBox(height: 16),
                InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: _chooseRegion,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(12)),
                    child: Row(children: [
                      const Icon(Icons.location_on_outlined, color: Color(0xFFFFE7A3)),
                      const SizedBox(width: 8),
                      Expanded(child: Text(region.isEmpty ? 'Pilih wilayah Anda' : region,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
                      const Icon(Icons.edit_location_alt_outlined, color: Color(0xFFFFE7A3)),
                    ]),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('Jelajahi Layanan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: navy)),
            TextButton(onPressed: () => setState(() => selectedIndex = 1), child: const Text('Lihat semua')),
          ]),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.22,
            ),
            itemBuilder: (context, index) {
              final item = categories[index];
              return Card(
                elevation: 0,
                color: softGreen,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => _openCategory(item),
                  child: Padding(
                    padding: const EdgeInsets.all(13),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                      Icon(item.icon, color: emerald, size: 27),
                      const SizedBox(height: 9),
                      Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold, color: navy)),
                      const SizedBox(height: 4),
                      Text(item.subtitle, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, color: Colors.black54)),
                    ]),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          const Text('Informasi publik akan menampilkan sumber dan tanggal verifikasi.',
              style: TextStyle(fontSize: 12, color: Colors.black54)),
        ],
      );
}

class RegionPickerSheet extends StatefulWidget {
  const RegionPickerSheet({super.key, required this.initialRegion});
  final String initialRegion;
  @override
  State<RegionPickerSheet> createState() => _RegionPickerSheetState();
}

class _RegionPickerSheetState extends State<RegionPickerSheet> {
  late final Future<RegionCatalog> catalogFuture;
  String? provinceId;
  String? regencyId;
  String? districtId;
  String? villageId;

  @override
  void initState() {
    super.initState();
    catalogFuture = RegionCatalog.load();
  }

  Widget _dropdown({
    required String label,
    required List<RegionOption> items,
    required String? value,
    required ValueChanged<String?> onChanged,
    bool enabled = true,
  }) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: DropdownButtonFormField<String>(
          initialValue: value,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: label,
            prefixIcon: const Icon(Icons.location_on_outlined),
          ),
          hint: Text('Pilih $label'),
          items: items.map((item) => DropdownMenuItem(
            value: item.id,
            child: Text(item.name, overflow: TextOverflow.ellipsis),
          )).toList(),
          onChanged: enabled ? onChanged : null,
        ),
      );

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20, 18, 20, MediaQuery.of(context).viewInsets.bottom + 20),
          child: FutureBuilder<RegionCatalog>(
            future: catalogFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Padding(
                  padding: EdgeInsets.all(36),
                  child: Center(child: CircularProgressIndicator(color: emerald)),
                );
              }
              if (snapshot.hasError || !snapshot.hasData) {
                return Column(mainAxisSize: MainAxisSize.min, children: [
                  const Text('Katalog wilayah belum dapat dimuat. Periksa data aplikasi lalu coba kembali.'),
                  TextButton(onPressed: () => Navigator.pop(context), child: const Text('Tutup')),
                ]);
              }

              final catalog = snapshot.data!;
              final regencies = catalog.regenciesFor(provinceId);
              final districts = catalog.districtsFor(regencyId);
              final villages = catalog.villagesFor(districtId);
              return SingleChildScrollView(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                  Row(children: [
                    const Expanded(child: Text('Pilih Wilayah', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: navy))),
                    IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
                  ]),
                  const Text('Pilih wilayah secara bertingkat. Daftar tersedia dari katalog wilayah Indonesia dan tidak memerlukan GPS.'),
                  const SizedBox(height: 16),
                  _dropdown(
                    label: 'Provinsi',
                    items: catalog.provinces,
                    value: provinceId,
                    onChanged: (value) => setState(() {
                      provinceId = value;
                      regencyId = null;
                      districtId = null;
                      villageId = null;
                    }),
                  ),
                  _dropdown(
                    label: 'Kabupaten/Kota',
                    items: regencies,
                    value: regencyId,
                    enabled: provinceId != null,
                    onChanged: (value) => setState(() {
                      regencyId = value;
                      districtId = null;
                      villageId = null;
                    }),
                  ),
                  _dropdown(
                    label: 'Kecamatan',
                    items: districts,
                    value: districtId,
                    enabled: regencyId != null,
                    onChanged: (value) => setState(() {
                      districtId = value;
                      villageId = null;
                    }),
                  ),
                  _dropdown(
                    label: 'Desa/Kelurahan',
                    items: villages,
                    value: villageId,
                    enabled: districtId != null,
                    onChanged: (value) => setState(() => villageId = value),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(width: double.infinity, child: FilledButton(
                    onPressed: provinceId != null && regencyId != null && districtId != null && villageId != null
                        ? () {
                          final names = [
                            catalog.provinces.firstWhere((item) => item.id == provinceId).name,
                            regencies.firstWhere((item) => item.id == regencyId).name,
                            districts.firstWhere((item) => item.id == districtId).name,
                            villages.firstWhere((item) => item.id == villageId).name,
                          ];
                          Navigator.pop(context, names.join(' • '));
                        }
                        : null,
                    child: const Text('Simpan Wilayah'),
                  )),
                  const SizedBox(height: 8),
                  const Text('Pilihan wilayah disimpan di perangkat. Sinkronisasi dengan Supabase akan dilakukan pada tahap integrasi backend.',
                      style: TextStyle(fontSize: 11, color: Colors.black54)),
                ]),
              );
            },
          ),
        ),
      );
}
class ExploreTab extends StatefulWidget {
  const ExploreTab({super.key, required this.onOpen});
  final ValueChanged<ServiceCategory> onOpen;
  @override
  State<ExploreTab> createState() => _ExploreTabState();
}

class _ExploreTabState extends State<ExploreTab> {
  String query = '';
  @override
  Widget build(BuildContext context) {
    final results = categories.where((item) =>
        item.title.toLowerCase().contains(query.toLowerCase()) ||
        item.subtitle.toLowerCase().contains(query.toLowerCase())).toList();
    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: TextField(
          onChanged: (value) => setState(() => query = value),
          decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Cari layanan atau informasi...'),
        ),
      ),
      Expanded(child: results.isEmpty
          ? const Center(child: Text('Tidak ada kategori yang cocok.'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: results.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final item = results[index];
                return Card(
                  elevation: 0, color: softGreen,
                  child: ListTile(
                    leading: CircleAvatar(backgroundColor: Colors.white, child: Icon(item.icon, color: emerald)),
                    title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold, color: navy)),
                    subtitle: Text(item.subtitle),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => widget.onOpen(item),
                  ),
                );
              },
            )),
    ]);
  }
}

class SavedTab extends StatelessWidget {
  const SavedTab({super.key, required this.savedTitles, required this.onOpen});
  final Set<String> savedTitles;
  final ValueChanged<ServiceCategory> onOpen;
  @override
  Widget build(BuildContext context) {
    final items = categories.where((e) => savedTitles.contains(e.title)).toList();
    if (items.isEmpty) {
      return const Center(child: Padding(
        padding: EdgeInsets.all(28),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.bookmark_border, size: 48, color: emerald),
          SizedBox(height: 12),
          Text('Belum ada yang disimpan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: navy)),
          SizedBox(height: 6),
          Text('Buka kategori layanan lalu tekan ikon simpan agar mudah ditemukan kembali.', textAlign: TextAlign.center),
        ]),
      ));
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Informasi Tersimpan', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: navy)),
        const SizedBox(height: 10),
        ...items.map((item) => Card(
          elevation: 0, color: softGreen,
          child: ListTile(
            leading: Icon(item.icon, color: emerald),
            title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(item.subtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => onOpen(item),
          ),
        )),
      ],
    );
  }
}

class CategoryDetailPage extends StatefulWidget {
  const CategoryDetailPage({super.key, required this.category, required this.isSaved, required this.onToggleSaved});
  final ServiceCategory category;
  final bool isSaved;
  final VoidCallback onToggleSaved;
  @override
  State<CategoryDetailPage> createState() => _CategoryDetailPageState();
}

class _CategoryDetailPageState extends State<CategoryDetailPage> {
  late bool isSaved;
  @override
  void initState() {
    super.initState();
    isSaved = widget.isSaved;
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(widget.category.title),
      actions: [IconButton(
        tooltip: isSaved ? 'Hapus dari tersimpan' : 'Simpan kategori',
        onPressed: () { widget.onToggleSaved(); setState(() => isSaved = !isSaved); },
        icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border),
      )],
    ),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      CircleAvatar(radius: 34, backgroundColor: softGreen, child: Icon(widget.category.icon, color: emerald, size: 34)),
      const SizedBox(height: 18),
      Text(widget.category.title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: navy)),
      const SizedBox(height: 8),
      Text(widget.category.description, style: const TextStyle(height: 1.5)),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: softGreen, borderRadius: BorderRadius.circular(16)),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [Icon(Icons.info_outline, color: emerald), SizedBox(width: 8), Text('Informasi sedang disiapkan', style: TextStyle(fontWeight: FontWeight.bold, color: navy))]),
          SizedBox(height: 8),
          Text('Konten layanan wilayah belum dipublikasikan. Kami tidak menampilkan nomor, alamat, atau pengumuman yang belum diverifikasi.'),
          SizedBox(height: 10),
          Text('Sumber: belum tersedia  •  Verifikasi: menunggu data resmi', style: TextStyle(fontSize: 11, color: Colors.black54)),
        ]),
      ),
    ]),
  );
}

class AccountTab extends StatelessWidget {
  const AccountTab({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const CircleAvatar(
            radius: 34,
            backgroundColor: softGreen,
            child: Icon(Icons.people_outline, color: emerald, size: 34),
          ),
          const SizedBox(height: 16),
          const Text('Tentang Aplikasi',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 8),
          const Text(
            'Masyarakat dapat membaca informasi publik tanpa membuat akun. Login akan disediakan khusus untuk admin pusat dan admin wilayah.',
          ),
          const SizedBox(height: 16),
          const Card(
            elevation: 0,
            color: softGreen,
            child: ListTile(
              leading: Icon(Icons.verified_user_outlined, color: emerald),
              title: Text('Bukan aplikasi resmi pemerintah',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('TEMAN WARGA merupakan platform informasi komunitas independen.'),
            ),
          ),
          const SizedBox(height: 8),
          const ListTile(
            leading: Icon(Icons.offline_pin_outlined),
            title: Text('Ramah koneksi terbatas'),
            subtitle: Text('Wilayah dan kategori tersimpan secara lokal pada perangkat.'),
          ),
          ListTile(
            leading: const Icon(Icons.shield_outlined, color: emerald),
            title: const Text('Privasi, Ketentuan & Pedoman Komunitas'),
            subtitle: const Text('Baca kebijakan dan aturan penggunaan Teman Warga.'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const LegalCenterPage()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.report_outlined, color: emerald),
            title: const Text('Pusat Pelaporan'),
            subtitle: const Text('Lihat status dan kesiapan kanal pengaduan.'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ReportReadinessPage()),
            ),
          ),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Versi aplikasi'),
            subtitle: Text('0.2.0 — Regional & Navigation'),
          ),
        ],
      );
}
