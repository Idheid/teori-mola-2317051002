
import 'package:flutter_test/flutter_test.dart';

import 'package:myapp/main.dart';

void main() {
  testWidgets('Renders Login Page', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the login page is rendered.
    expect(find.text('Selamat Datang'), findsOneWidget);
    expect(find.text('Masuk ke akun StyleMate Anda'), findsOneWidget);
  });
}
