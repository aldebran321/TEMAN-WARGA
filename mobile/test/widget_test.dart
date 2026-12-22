import 'package:flutter_test/flutter_test.dart';
import 'package:teman_warga/main.dart';

void main() {
  testWidgets('home screen displays TEMAN WARGA branding', (tester) async {
    await tester.pumpWidget(const TemanWargaApp());
    expect(find.text('TEMAN WARGA'), findsOneWidget);
    expect(find.text('Satu Aplikasi, Banyak Manfaat.'), findsOneWidget);
    expect(find.text('Layanan Publik'), findsOneWidget);
  });
}
