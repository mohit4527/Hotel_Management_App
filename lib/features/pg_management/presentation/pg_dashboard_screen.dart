import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/premium_card.dart';

class PgDashboardScreen extends StatefulWidget {
  const PgDashboardScreen({super.key});

  @override
  State<PgDashboardScreen> createState() => _PgDashboardScreenState();
}

class _PgDashboardScreenState extends State<PgDashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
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
        title: 'PG Management',
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            onPressed: () => _showAddSheet(context),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Dashboard'),
            Tab(text: 'Rooms'),
            Tab(text: 'Attendance'),
            Tab(text: 'Complaints'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _DashboardTab(),
          _RoomsTab(),
          _AttendanceTab(
            focusedDay: _focusedDay,
            selectedDay: _selectedDay,
            onDaySelected: (s, f) =>
                setState(() {
                  _selectedDay = s;
                  _focusedDay = f;
                }),
          ),
          _ComplaintsTab(),
        ],
      ),
    );
  }

  void _showAddSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Quick Add', style: AppTextStyles.headlineSmall),
            const SizedBox(height: 20),
            Row(
              children: [
                _QuickAddBtn(
                    icon: Icons.person_add_rounded,
                    label: 'Add Tenant',
                    color: AppColors.primary),
                const SizedBox(width: 12),
                _QuickAddBtn(
                    icon: Icons.bed_rounded,
                    label: 'Add Room',
                    color: AppColors.secondary),
                const SizedBox(width: 12),
                _QuickAddBtn(
                    icon: Icons.report_problem_rounded,
                    label: 'Complaint',
                    color: AppColors.warning),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _DashboardTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: [
              _PgStatCard(
                  title: 'Total Rooms',
                  value: '24',
                  icon: Icons.meeting_room_rounded,
                  color: AppColors.primary),
              _PgStatCard(
                  title: 'Occupied',
                  value: '18',
                  icon: Icons.people_rounded,
                  color: AppColors.success),
              _PgStatCard(
                  title: 'Vacant',
                  value: '6',
                  icon: Icons.door_front_door_rounded,
                  color: AppColors.warning),
              _PgStatCard(
                  title: 'Complaints',
                  value: '3',
                  icon: Icons.report_problem_rounded,
                  color: AppColors.error),
            ],
          ),

          const SizedBox(height: 24),

          // Occupancy Bar
          Text('Occupancy Rate',
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          PremiumCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('18/24 Rooms Occupied',
                        style: AppTextStyles.titleSmall),
                    Text('75%',
                        style: AppTextStyles.headlineSmall
                            .copyWith(color: AppColors.primary)),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: 0.75,
                    minHeight: 10,
                    backgroundColor: AppColors.lightDivider,
                    valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _LegendDot(color: AppColors.primary, label: 'Occupied (18)'),
                    const SizedBox(width: 16),
                    _LegendDot(color: AppColors.lightDivider, label: 'Vacant (6)'),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Recent Activity
          Text('Recent Activity',
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          ..._activities.map((a) => _ActivityTile(activity: a)),
        ],
      ),
    );
  }

  final List<_Activity> _activities = [
    _Activity(
        icon: Icons.person_add_rounded,
        color: AppColors.primary,
        title: 'New tenant checked in',
        subtitle: 'Rahul Sharma - Room 204',
        time: '2h ago'),
    _Activity(
        icon: Icons.payment_rounded,
        color: AppColors.success,
        title: 'Rent payment received',
        subtitle: '₹12,000 from Priya Patel',
        time: '5h ago'),
    _Activity(
        icon: Icons.report_problem_rounded,
        color: AppColors.warning,
        title: 'Maintenance request',
        subtitle: 'AC not working - Room 305',
        time: 'Yesterday'),
    _Activity(
        icon: Icons.exit_to_app_rounded,
        color: AppColors.error,
        title: 'Tenant checked out',
        subtitle: 'Amit Kumar - Room 101',
        time: '2 days ago'),
  ];
}

class _RoomsTab extends StatelessWidget {
  final List<_RoomItem> _rooms = [
    _RoomItem(
        number: '101',
        type: 'Single',
        tenant: 'Rahul Sharma',
        rent: 12000,
        status: 'occupied'),
    _RoomItem(
        number: '102',
        type: 'Double',
        tenant: 'Priya Patel',
        rent: 8500,
        status: 'occupied'),
    _RoomItem(
        number: '103',
        type: 'Single',
        tenant: null,
        rent: 10000,
        status: 'vacant'),
    _RoomItem(
        number: '201',
        type: 'Triple',
        tenant: 'Vikram Singh',
        rent: 7000,
        status: 'occupied'),
    _RoomItem(
        number: '202',
        type: 'Single',
        tenant: null,
        rent: 11000,
        status: 'maintenance'),
    _RoomItem(
        number: '203',
        type: 'Double',
        tenant: 'Sneha Reddy',
        rent: 9000,
        status: 'occupied'),
    _RoomItem(
        number: '204',
        type: 'Single',
        tenant: null,
        rent: 10500,
        status: 'vacant'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _rooms.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, i) => _RoomTile(room: _rooms[i]),
    );
  }
}

class _AttendanceTab extends StatelessWidget {
  final DateTime focusedDay;
  final DateTime? selectedDay;
  final Function(DateTime, DateTime) onDaySelected;

  const _AttendanceTab({
    required this.focusedDay,
    required this.selectedDay,
    required this.onDaySelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2024, 1, 1),
            lastDay: DateTime.utc(2026, 12, 31),
            focusedDay: focusedDay,
            selectedDayPredicate: (d) => isSameDay(selectedDay, d),
            onDaySelected: onDaySelected,
            calendarStyle: CalendarStyle(
              selectedDecoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
              ),
              todayDecoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              todayTextStyle:
                  AppTextStyles.bodyMedium.copyWith(color: AppColors.primary),
            ),
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
              titleTextStyle: AppTextStyles.titleLarge,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Attendance for ${selectedDay?.day ?? 'Today'}',
                    style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 12),
                ..._attendees.map((a) => _AttendanceTile(item: a)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<_AttendeeItem> get _attendees => [
    _AttendeeItem(name: 'Rahul Sharma', room: '101', present: true),
    _AttendeeItem(name: 'Priya Patel', room: '102', present: true),
    _AttendeeItem(name: 'Vikram Singh', room: '201', present: false),
    _AttendeeItem(name: 'Sneha Reddy', room: '203', present: true),
    _AttendeeItem(name: 'Ananya Gupta', room: '301', present: true),
  ];
}

class _ComplaintsTab extends StatelessWidget {
  final List<_Complaint> _complaints = [
    _Complaint(
        title: 'AC not working',
        room: 'Room 305',
        by: 'Amit Kumar',
        date: 'May 10',
        status: 'open',
        priority: 'high'),
    _Complaint(
        title: 'Water leakage in bathroom',
        room: 'Room 102',
        by: 'Priya Patel',
        date: 'May 8',
        status: 'in_progress',
        priority: 'medium'),
    _Complaint(
        title: 'WiFi not working',
        room: 'Room 201',
        by: 'Vikram Singh',
        date: 'May 5',
        status: 'resolved',
        priority: 'low'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _complaints.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, i) => _ComplaintTile(complaint: _complaints[i]),
    );
  }
}

// ─── Sub-widgets ─────────────────────────────────────────────────────────────

class _PgStatCard extends StatelessWidget {
  final String title, value;
  final IconData icon;
  final Color color;

  const _PgStatCard(
      {required this.title,
      required this.value,
      required this.icon,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value,
                  style: AppTextStyles.headlineMedium.copyWith(color: color)),
              Text(title, style: AppTextStyles.caption),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}

class _ActivityTile extends StatelessWidget {
  final _Activity activity;
  const _ActivityTile({required this.activity});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: activity.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(activity.icon, color: activity.color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(activity.title, style: AppTextStyles.titleSmall),
                Text(activity.subtitle,
                    style: AppTextStyles.caption
                        .copyWith(color: AppColors.lightTextSecondary)),
              ],
            ),
          ),
          Text(activity.time,
              style: AppTextStyles.caption
                  .copyWith(color: AppColors.lightTextHint)),
        ],
      ),
    );
  }
}

class _RoomTile extends StatelessWidget {
  final _RoomItem room;
  const _RoomTile({required this.room});

  @override
  Widget build(BuildContext context) {
    final statusColor = room.status == 'occupied'
        ? AppColors.success
        : room.status == 'vacant'
            ? AppColors.primary
            : AppColors.warning;

    return PremiumCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(
                room.number,
                style: AppTextStyles.titleLarge.copyWith(color: statusColor),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Room ${room.number} • ${room.type}',
                    style: AppTextStyles.titleSmall),
                Text(
                  room.tenant ?? 'Vacant',
                  style: AppTextStyles.caption.copyWith(
                    color: room.tenant != null
                        ? AppColors.lightTextSecondary
                        : AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('₹${room.rent}/mo',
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
                  room.status.toUpperCase(),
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

class _AttendanceTile extends StatelessWidget {
  final _AttendeeItem item;
  const _AttendanceTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(item.name[0],
                  style: AppTextStyles.titleSmall
                      .copyWith(color: AppColors.primary)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: AppTextStyles.titleSmall),
                Text('Room ${item.room}', style: AppTextStyles.caption),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: item.present
                  ? AppColors.successLight
                  : AppColors.errorLight,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              item.present ? 'Present' : 'Absent',
              style: AppTextStyles.labelSmall.copyWith(
                color: item.present ? AppColors.success : AppColors.error,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ComplaintTile extends StatelessWidget {
  final _Complaint complaint;
  const _ComplaintTile({required this.complaint});

  @override
  Widget build(BuildContext context) {
    final priorityColor = complaint.priority == 'high'
        ? AppColors.error
        : complaint.priority == 'medium'
            ? AppColors.warning
            : AppColors.success;
    final statusColor = complaint.status == 'resolved'
        ? AppColors.success
        : complaint.status == 'in_progress'
            ? AppColors.warning
            : AppColors.error;

    return PremiumCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(complaint.title, style: AppTextStyles.titleSmall),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: priorityColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  complaint.priority.toUpperCase(),
                  style: AppTextStyles.labelSmall
                      .copyWith(color: priorityColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(Icons.meeting_room_outlined,
                  size: 14, color: AppColors.lightTextSecondary),
              const SizedBox(width: 4),
              Text(complaint.room, style: AppTextStyles.caption),
              const SizedBox(width: 12),
              Icon(Icons.person_outline_rounded,
                  size: 14, color: AppColors.lightTextSecondary),
              const SizedBox(width: 4),
              Text(complaint.by, style: AppTextStyles.caption),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  complaint.status.replaceAll('_', ' ').toUpperCase(),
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

class _QuickAddBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _QuickAddBtn(
      {required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: color.withOpacity(0.2)),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 26),
              const SizedBox(height: 6),
              Text(label,
                  style: AppTextStyles.caption.copyWith(color: color),
                  textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Data Models ─────────────────────────────────────────────────────────────
class _Activity {
  final IconData icon;
  final Color color;
  final String title, subtitle, time;
  _Activity(
      {required this.icon,
      required this.color,
      required this.title,
      required this.subtitle,
      required this.time});
}

class _RoomItem {
  final String number, type, status;
  final String? tenant;
  final int rent;
  _RoomItem(
      {required this.number,
      required this.type,
      this.tenant,
      required this.rent,
      required this.status});
}

class _AttendeeItem {
  final String name, room;
  final bool present;
  _AttendeeItem(
      {required this.name, required this.room, required this.present});
}

class _Complaint {
  final String title, room, by, date, status, priority;
  _Complaint(
      {required this.title,
      required this.room,
      required this.by,
      required this.date,
      required this.status,
      required this.priority});
}
