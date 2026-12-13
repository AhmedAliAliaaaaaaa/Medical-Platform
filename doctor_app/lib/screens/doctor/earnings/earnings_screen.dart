import 'package:flutter/material.dart';
import '../../../services/doctor_api_service.dart';

class EarningsScreen extends StatefulWidget {
  const EarningsScreen({super.key});

  @override
  State<EarningsScreen> createState() => _EarningsScreenState();
}

class _EarningsScreenState extends State<EarningsScreen> {
  Map<String, dynamic>? _earnings;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadEarningsAndCases();
  }

  Future<void> _loadEarningsAndCases() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      // جلب بيانات الأرباح
      final earningsData = await DoctorApiService.getEarnings();

      setState(() {
        _earnings = earningsData;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('أرباحي'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadEarningsAndCases,
            tooltip: 'تحديث',
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!))
              : RefreshIndicator(
                  onRefresh: _loadEarningsAndCases,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Card(
                        elevation: 4,
                        margin: const EdgeInsets.only(bottom: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        color: Colors.green.shade50,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.monetization_on, color: Colors.green, size: 28),
                                  SizedBox(width: 12),
                                  Text(
                                    'إجمالي الأرباح',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                '${_earnings?['total_earnings'] ?? 0} ريال',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'من قاعدة بيانات المنصة',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const Divider(),

                      ListTile(
                        leading: const Icon(Icons.account_balance_wallet_outlined),
                        title: const Text('إجمالي الأرباح (من النظام)'),
                        trailing: Text('${_earnings?['total_earnings'] ?? 0}'),
                      ),
                      const Divider(),
                      ListTile(
                        leading: const Icon(Icons.savings_outlined),
                        title: const Text('الرصيد المتاح'),
                        trailing: Text('${_earnings?['available_balance'] ?? 0}'),
                      ),
                      ListTile(
                        leading: const Icon(Icons.timelapse_outlined),
                        title: const Text('الرصيد المعلق'),
                        trailing: Text('${_earnings?['pending_balance'] ?? 0}'),
                      ),
                      const Divider(),
                      const Divider(),
                      const ListTile(
                        leading: Icon(Icons.payment_outlined),
                        title: Text('طلبات السحب'),
                      ),
                      ...((_earnings?['withdrawals'] as List<dynamic>?) ?? [])
                          .map((withdrawal) => ListTile(
                                leading: const Icon(Icons.receipt_long),
                                title: Text(
                                  '${withdrawal['amount'] ?? 0} ريال',
                                ),
                                subtitle: Text(
                                  withdrawal['status_display'] ??
                                      withdrawal['status'] ??
                                      '',
                                ),
                              )),
                    ],
                  ),
                ),
    );
  }
}
