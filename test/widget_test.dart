import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_navigation_demo/main.dart'; // path ke main.dart

void main() {
  testWidgets('HomePage loads correctly and navigates', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const MyApp());

    // Pastikan AppBar Home Page muncul
    expect(find.text('Home Page'), findsOneWidget);

    // Pastikan tombol Detail Page ada
    expect(find.text('Go to Detail Page'), findsOneWidget);

    // Pastikan tombol Bottom Navigation Page ada
    expect(find.text('Go to Bottom Navigation Page'), findsOneWidget);

    // Klik tombol Detail Page dan cek navigasi
    await tester.tap(find.text('Go to Detail Page'));
    await tester.pumpAndSettle(); // tunggu animasi selesai

    expect(find.text('Ini halaman detail'), findsOneWidget);

    // Kembali ke Home Page
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Klik tombol Bottom Navigation Page dan cek navigasi
    await tester.tap(find.text('Go to Bottom Navigation Page'));
    await tester.pumpAndSettle();

    // Cek Bottom Navigation Page dan tab default
    expect(find.text('Bottom Navigation Page'), findsOneWidget);
    expect(find.text('Home Tab'), findsOneWidget);
    expect(find.text('Profile Tab'), findsNothing); // default tab 0
  });
}
