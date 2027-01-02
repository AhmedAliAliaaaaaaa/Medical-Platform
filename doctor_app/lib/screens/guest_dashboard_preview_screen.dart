import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';
import 'auth/login_screen.dart';

enum GuestDashboardRole { patient, doctor }

class GuestDashboardRoleSelectionScreen extends StatelessWidget {
  const GuestDashboardRoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = context.watch<LanguageProvider>().isArabic;

    void openPreview(GuestDashboardRole role) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => GuestDashboardPreviewScreen(role: role),
        ),
      );
    }

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(isArabic ? 'الدخول كزائر' : 'Enter as a guest'),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              isArabic
                  ? 'اختر نوع اللوحة لمعاينتها دون تسجيل دخول. لا تظهر بيانات خاصة، ويتطلب استخدام الخدمات تسجيل الدخول.'
                  : 'Choose a dashboard to preview without signing in. No private data is shown, and using services requires login.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            for (final role in GuestDashboardRole.values)
              Card(
                child: ListTile(
                  leading: Icon(
                    role == GuestDashboardRole.patient
                        ? Icons.person_outline
                        : Icons.medical_services_outlined,
                  ),
                  title: Text(
                    role == GuestDashboardRole.patient
                        ? (isArabic ? 'معاينة المريض' : 'Patient preview')
                        : (isArabic ? 'معاينة الطبيب' : 'Doctor preview'),
                  ),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () => openPreview(role),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class GuestDashboardPreviewScreen extends StatelessWidget {
  const GuestDashboardPreviewScreen({
    super.key,
    required this.role,
  });

  final GuestDashboardRole role;

  @override
  Widget build(BuildContext context) {
    final isArabic = context.watch<LanguageProvider>().isArabic;
    final isPatient = role == GuestDashboardRole.patient;
    final actions = isPatient
        ? [
            (Icons.folder_open, 'حالاتي', 'My cases'),
            (Icons.add_circle_outline, 'إنشاء حالة', 'Create a case'),
            (Icons.medical_services_outlined, 'الاستشارات', 'Consultations'),
            (Icons.calendar_month, 'المواعيد', 'Appointments'),
            (Icons.chat_bubble_outline, 'الرسائل', 'Messages'),
            (Icons.person_outline, 'الملف الشخصي', 'Profile'),
          ]
        : [
            (Icons.inbox_outlined, 'الحالات المتاحة', 'Available cases'),
            (Icons.reply_outlined, 'الرد على الحالات', 'Respond to cases'),
            (Icons.calendar_month, 'المواعيد', 'Appointments'),
            (Icons.chat_bubble_outline, 'الرسائل', 'Messages'),
            (Icons.account_balance_wallet_outlined, 'الأرباح', 'Earnings'),
            (Icons.person_outline, 'الملف الشخصي', 'Profile'),
          ];

    void requireLogin() {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            isPatient
                ? (isArabic
                    ? 'معاينة لوحة المريض'
                    : 'Patient dashboard preview')
                : (isArabic
                    ? 'معاينة لوحة الطبيب'
                    : 'Doctor dashboard preview'),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  isArabic
                      ? 'هذه معاينة عامة بلا سجلات أو بيانات شخصية. اضغط على أي خدمة لتسجيل الدخول.'
                      : 'This is a public preview with no records or personal data. Tap a service to log in.',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 12),
            for (final action in actions)
              Card(
                child: ListTile(
                  leading: Icon(action.$1),
                  title: Text(isArabic ? action.$2 : action.$3),
                  trailing: const Icon(Icons.lock_outline),
                  onTap: requireLogin,
                ),
              ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: requireLogin,
              icon: const Icon(Icons.login),
              label: Text(
                  isArabic ? 'تسجيل الدخول للمتابعة' : 'Log in to continue'),
            ),
          ],
        ),
      ),
    );
  }
}
