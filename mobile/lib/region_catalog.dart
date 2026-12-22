import 'package:flutter/services.dart';

class RegionOption {
  const RegionOption({required this.id, required this.name, required this.parentId});
  final String id;
  final String name;
  final String? parentId;
}

class RegionCatalog {
  const RegionCatalog({
    required this.provinces,
    required this.regencies,
    required this.districts,
    required this.villages,
  });

  final List<RegionOption> provinces;
  final List<RegionOption> regencies;
  final List<RegionOption> districts;
  final List<RegionOption> villages;

  static Future<RegionCatalog> load() async {
    Future<List<RegionOption>> read(String path, {required bool hasParent}) async {
      final source = await rootBundle.loadString(path);
      final lines = source.split(RegExp(r'\r?\n')).where((line) => line.trim().isNotEmpty).toList();
      return lines.skip(1).map((line) {
        final columns = line.split(',');
        return RegionOption(
          id: columns[0].trim(),
          parentId: hasParent ? columns[1].trim() : null,
          name: columns[hasParent ? 2 : 1].trim(),
        );
      }).toList(growable: false);
    }

    final values = await Future.wait([
      read('assets/wilayah/provinces.csv', hasParent: false),
      read('assets/wilayah/regencies.csv', hasParent: true),
      read('assets/wilayah/districts.csv', hasParent: true),
      read('assets/wilayah/villages.csv', hasParent: true),
    ]);
    return RegionCatalog(
      provinces: values[0],
      regencies: values[1],
      districts: values[2],
      villages: values[3],
    );
  }

  List<RegionOption> regenciesFor(String? provinceId) =>
      regencies.where((item) => item.parentId == provinceId).toList(growable: false);

  List<RegionOption> districtsFor(String? regencyId) =>
      districts.where((item) => item.parentId == regencyId).toList(growable: false);

  List<RegionOption> villagesFor(String? districtId) =>
      villages.where((item) => item.parentId == districtId).toList(growable: false);
}
