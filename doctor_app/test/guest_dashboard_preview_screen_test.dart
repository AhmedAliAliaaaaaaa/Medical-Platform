import 'package:doctor_app/providers/language_provider.dart';
import 'package:doctor_app/screens/auth/login_screen.dart';
import 'package:doctor_app/screens/guest_dashboard_preview_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('guest role selection opens the selected preview',
      (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => LanguageProvider(),
        child: const MaterialApp(home: GuestDashboardRoleSelectionScreen()),
      ),
    );

    await tester.tap(find.text('معاينة المريض'));
    await tester.pumpAndSettle();

    expect(find.text('معاينة لوحة المريض'), findsOneWidget);
    expect(find.textContaining('بلا سجلات أو بيانات شخصية'), findsOneWidget);
  });

  for (final role in GuestDashboardRole.values) {
    testWidgets('$role preview sends service taps to login', (tester) async {
      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => LanguageProvider(),
          child: MaterialApp(
            home: GuestDashboardPreviewScreen(role: role),
          ),
        ),
      );

      expect(find.textContaining('بلا سجلات أو بيانات شخصية'), findsOneWidget);
      await tester.tap(find.byType(ListTile).first);
      await tester.pumpAndSettle();

      expect(find.byType(LoginScreen), findsOneWidget);
    });
  }
}
