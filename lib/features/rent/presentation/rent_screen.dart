import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/premium_card.dart';

class RentScreen extends StatefulWidget {
  const RentScreen({super.key});

  @override
  State<RentScreen> createState() => _RentScreenState();
}

class _RentScreenState extends State<RentScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Rent Management',
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_rounded),
            onPressed: () => _showQrSheet(context),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Overview'),
            Tab(text: 'Payments'),
            Tab(text: 'Tenants'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _OverviewTab(),
          _PaymentsTab(),
          _TenantsTab(),
        ],
      ),
    );
  }

  void _showQrSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.lightDivider,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text('Scan to Pay Rent', style: AppTextStyles.headlineSmall),
            const SizedBox(height: 4),
            Text('Share this QR with your tenant',
                style: AppTextStyles.bodySmall),
            const SizedBox(height: 24),
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.lightBorder),
              ),
              child: const Center(
                child: Icon(Icons.qr_code_2_rounded,
                    size: 160, color: AppColors.primary),
              ),
            ),
            const SizedBox(height: 20),
            Text('StayAI Rent Payment',
                style: AppTextStyles.titleSmall
                    .copyWith(color: AppColors.primary)),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _OverviewTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats Row
          Row(
            children: [
              Expanded(
                child: _RentStatCard(
                  title: 'Total Collected',
                  value: '₹48,500',
                  icon: Icons.account_balance_wallet_rounded,
                  gradient: AppColors.successGradient,
                  subtitle: 'This month',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _RentStatCard(
                  title: 'Pending',
                  value: '₹12,000',
                  icon: Icons.pending_actions_rounded,
                  gradient: AppColors.warningGradient,
                  subtitle: '2 tenants',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _RentStatCard(
                  title: 'Overdue',
                  value: '₹8,500',
                  icon: Icons.warning_rounded,
                  gradient: AppColors.errorGradient,
                  subtitle: '1 tenant',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _RentStatCard(
                  title: 'Total Tenants',
                  value: '12',
                  icon: Icons.people_rounded,
                  gradient: AppColors.cardGradient,
                  subtitle: '3 vacant',
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Chart
          Text('Monthly Revenue', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text('Last 6 months', style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 16),
          PremiumCard(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              height: 180,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 60000,
                  barTouchData: BarTouchData(enabled: true),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (v, _) {
                          const months = [
                            'Nov', 'Dec', 'Jan', 'Feb', 'Mar', 'Apr'
                          ];
                          return Text(
                            months[v.toInt()],
                            style: AppTextStyles.caption,
                          );
                        },
                      ),
                    ),
                    leftTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  barGroups: [
                    _bar(0, 42000),
                    _bar(1, 38000),
                    _bar(2, 45000),
                    _bar(3, 50000),
                    _bar(4, 47000),
                    _bar(5, 48500),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Due This Month
          Text('Due This Month',
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          ..._dueItems.map((item) => _DueTile(item: item)),
        ],
      ),
    );
  }

  BarChartGroupData _bar(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          gradient: AppColors.primaryGradient,
          width: 22,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
        ),
      ],
    );
  }

  final List<_DueItem> _dueItems = [
    _DueItem(
        name: 'Rahul Sharma',
        room: 'Room 101',
        amount: 12000,
        dueDate: 'May 5',
        status: 'paid'),
    _DueItem(
        name: 'Priya Patel',
        room: 'Room 204',
        amount: 8500,
        dueDate: 'May 10',
        status: 'pending'),
    _DueItem(
        name: 'Amit Kumar',
        room: 'Room 305',
        amount: 15000,
        dueDate: 'May 1',
        status: 'overdue'),
    _DueItem(
        name: 'Sneha Reddy',
        room: 'Room 102',
        amount: 9000,
        dueDate: 'May 15',
        status: 'paid'),
  ];
}

class _PaymentsTab extends StatelessWidget {
  final List<_PaymentRecord> _records = [
    _PaymentRecord(
        name: 'Rahul Sharma',
        amount: 12000,
        date: 'May 3, 2025',
        method: 'UPI',
        status: 'completed'),
    _PaymentRecord(
        name: 'Sneha Reddy',
        amount: 9000,
        date: 'May 2, 2025',
        method: 'Bank Transfer',
        status: 'completed'),
    _PaymentRecord(
        name: 'Vikram Singh',
        amount: 11000,
        date: 'Apr 30, 2025',
        method: 'Razorpay',
        status: 'completed'),
    _PaymentRecord(
        name: 'Priya Patel',
        amount: 8500,
        date: 'Apr 28, 2025',
        method: 'UPI',
        status: 'completed'),
    _PaymentRecord(
        name: 'Amit Kumar',
        amount: 15000,
        date: 'Apr 1, 2025',
        method: 'Cash',
        status: 'completed'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _records.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, i) => _PaymentTile(record: _records[i]),
    );
  }
}

class _TenantsTab extends StatelessWidget {
  final List<_TenantItem> _tenants = [
    _TenantItem(
        name: 'Rahul Sharma',
        room: 'Room 101',
        rent: 12000,
        since: 'Jan 2025',
        status: 'active'),
    _TenantItem(
        name: 'Priya Patel',
        room: 'Room 204',
        rent: 8500,
        since: 'Mar 2025',
        status: 'active'),
    _TenantItem(
        name: 'Amit Kumar',
        room: 'Room 305',
        rent: 15000,
        since: 'Feb 2025',
        status: 'overdue'),
    _TenantItem(
        name: 'Sneha Reddy',
        room: 'Room 102',
        rent: 9000,
        since: 'Dec 2024',
        status: 'active'),
    _TenantItem(
        name: 'Vikram Singh',
        room: 'Room 201',
        rent: 11000,
        since: 'Nov 2024',
        status: 'active'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _tenants.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, i) => _TenantTile(tenant: _tenants[i]),
    );
  }
}

// ─── Sub-widgets ─────────────────────────────────────────────────────────────

class _RentStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Gradient gradient;
  final String subtitle;

  const _RentStatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.gradient,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: gradient.colors.first.withOpacity(0.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 22),
          const SizedBox(height: 10),
          Text(value,
              style: AppTextStyles.headlineMedium
                  .copyWith(color: Colors.white)),
          Text(title,
              style: AppTextStyles.caption
                  .copyWith(color: Colors.white70)),
          Text(subtitle,
              style: AppTextStyles.labelSmall
                  .copyWith(color: Colors.white60)),
        ],
      ),
    );
  }
}

class _DueTile extends StatelessWidget {
  final _DueItem item;
  const _DueTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final statusColor = item.status == 'paid'
        ? AppColors.success
        : item.status == 'overdue'
            ? AppColors.error
            : AppColors.warning;

    return PremiumCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              item.status == 'paid'
                  ? Icons.check_circle_rounded
                  : Icons.pending_rounded,
              color: statusColor,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: AppTextStyles.titleSmall),
                Text(item.room,
                    style: AppTextStyles.caption
                        .copyWith(color: AppColors.lightTextSecondary)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('₹${item.amount}',
                  style: AppTextStyles.titleSmall
                      .copyWith(color: AppColors.primary)),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  item.status.toUpperCase(),
                  style: AppTextStyles.labelSmall
                      .copyWith(color: statusColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PaymentTile extends StatelessWidget {
  final _PaymentRecord record;
  const _PaymentTile({required this.record});

  @override
  Widget build(BuildContext context) {
    return PremiumCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.successLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.check_circle_rounded,
                color: AppColors.success, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(record.name, style: AppTextStyles.titleSmall),
                Text('${record.date} • ${record.method}',
                    style: AppTextStyles.caption
                        .copyWith(color: AppColors.lightTextSecondary)),
              ],
            ),
          ),
          Text(
            '+₹${record.amount}',
            style: AppTextStyles.titleSmall
                .copyWith(color: AppColors.success),
          ),
        ],
      ),
    );
  }
}

class _TenantTile extends StatelessWidget {
  final _TenantItem tenant;
  const _TenantTile({required this.tenant});

  @override
  Widget build(BuildContext context) {
    final statusColor =
        tenant.status == 'overdue' ? AppColors.error : AppColors.success;
    return PremiumCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                tenant.name[0],
                style: AppTextStyles.headlineSmall
                    .copyWith(color: AppColors.primary),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tenant.name, style: AppTextStyles.titleSmall),
                Text('${tenant.room} • Since ${tenant.since}',
                    style: AppTextStyles.caption
                        .copyWith(color: AppColors.lightTextSecondary)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('₹${tenant.rent}/mo',
                  style: AppTextStyles.titleSmall
                      .copyWith(color: AppColors.primary)),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  tenant.status.toUpperCase(),
                  style: AppTextStyles.labelSmall
                      .copyWith(color: statusColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Data Models ─────────────────────────────────────────────────────────────
class _DueItem {
  final String name, room, dueDate, status;
  final int amount;
  _DueItem(
      {required this.name,
      required this.room,
      required this.amount,
      required this.dueDate,
      required this.status});
}

class _PaymentRecord {
  final String name, date, method, status;
  final int amount;
  _PaymentRecord(
      {required this.name,
      required this.amount,
      required this.date,
      required this.method,
      required this.status});
}

class _TenantItem {
  final String name, room, since, status;
  final int rent;
  _TenantItem(
      {required this.name,
      required this.room,
      required this.rent,
      required this.since,
      required this.status});
}
