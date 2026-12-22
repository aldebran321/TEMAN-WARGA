import 'package:flutter/material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:teman_warga/main.dart';
import 'package:teman_warga/region_catalog.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('home screen displays TEMAN WARGA branding and region selector', (tester) async {
    await tester.pumpWidget(const TemanWargaApp());
    await tester.pumpAndSettle();
    expect(find.text('TEMAN WARGA'), findsOneWidget);
    expect(find.text('Satu Aplikasi, Banyak Manfaat.'), findsOneWidget);
    expect(find.text('Jelajahi Layanan'), findsOneWidget);
    expect(find.text('Pilih wilayah Anda'), findsOneWidget);
  });

  testWidgets('bottom navigation opens explore and saved tabs', (tester) async {
    await tester.pumpWidget(const TemanWargaApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Jelajahi').last);
    await tester.pumpAndSettle();
    expect(find.byWidgetPredicate((widget) => widget is TextField && widget.decoration?.hintText == 'Cari layanan atau informasi...'), findsOneWidget);
    await tester.tap(find.text('Tersimpan').last);
    await tester.pumpAndSettle();
    expect(find.text('Belum ada yang disimpan'), findsOneWidget);
  });

  testWidgets('category opens detail page', (tester) async {
    await tester.pumpWidget(const TemanWargaApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Layanan Publik').first);
    await tester.pumpAndSettle();
    expect(find.text('Informasi sedang disiapkan'), findsOneWidget);
  });

test('Indonesian region catalogue loads all four linked levels', () async {
  final catalogue = await RegionCatalog.load();
  expect(catalogue.provinces, isNotEmpty);
  final province = catalogue.provinces.first;
  final regencies = catalogue.regenciesFor(province.id);
  expect(regencies, isNotEmpty);
  final districts = catalogue.districtsFor(regencies.first.id);
  expect(districts, isNotEmpty);
  expect(catalogue.villagesFor(districts.first.id), isNotEmpty);
});
}
