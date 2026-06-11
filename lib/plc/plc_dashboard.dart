import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/school.dart';
import '../store.dart';
import 'plc_history.dart';
import 'plc_models.dart';
import 'plc_storage.dart';
import 'plc_theme.dart';
import 'steps/plc_session_flow.dart';

class PlcDashboard extends StatefulWidget {
  const PlcDashboard({Key? key}) : super(key: key);

  @override
  State<PlcDashboard> createState() => _PlcDashboardState();
}

class _PlcDashboardState extends State<PlcDashboard> {
  PlcDashboardStats? _stats;
  List<PlcSession> _recent = [];
  School? _school;
  int _navIndex = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    School? school;
    try {
      school = await Store.getSchool();
    } catch (_) {
      school = null;
    }
    final stats = await PlcStorage.computeStats();
    final recent = await PlcStorage.loadAll();
    if (!mounted) return;
    setState(() {
      _school = school;
      _stats = stats;
      _recent = recent.take(4).toList();
    });
  }

  String _academicYear() {
    final now = DateTime.now();
    final y = now.month >= 9 ? now.year : now.year - 1;
    return '$y/${y + 1}';
  }

  @override
  Widget build(BuildContext context) {
    final stats = _stats;
    return Scaffold(
      backgroundColor: PlcTheme.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _load,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  children: [
                    const Text('Term Overview', style: PlcTheme.h1),
                    const SizedBox(height: 4),
                    Text(
                      'Headteacher Dashboard — Academic Year ${_academicYear()}',
                      style: PlcTheme.muted,
                    ),
                    const SizedBox(height: 22),
                    _StatCard(
                      eyebrow: 'TOTAL PLC SESSIONS',
                      value: (stats?.totalSessions ?? 0).toString(),
                      suffix: 'this term',
                      footerLabel: _onTrackLabel(stats?.totalSessions ?? 0),
                      footerColor: PlcTheme.success,
                      footerIcon: Icons.verified,
                      barColor: PlcTheme.success,
                    ),
                    const SizedBox(height: 14),
                    _StatCard(
                      eyebrow: 'AVG. TEACHER ATTENDANCE',
                      value: '${(stats?.avgAttendancePct ?? 0).toStringAsFixed(0)}%',
                      footerLabel: _attendanceLabel(stats?.avgAttendancePct ?? 0),
                      footerColor: _attendanceColor(stats?.avgAttendancePct ?? 0),
                      footerIcon: Icons.verified,
                      barColor: _attendanceColor(stats?.avgAttendancePct ?? 0),
                    ),
                    const SizedBox(height: 14),
                    _StatCard(
                      eyebrow: 'SISO PRESENCE RATE',
                      value: '${(stats?.sisoRatePct ?? 0).toStringAsFixed(0)}%',
                      footerLabel: _sisoLabel(stats?.sisoRatePct ?? 0),
                      footerColor: _sisoColor(stats?.sisoRatePct ?? 0),
                      footerIcon: Icons.shield,
                      barColor: _sisoColor(stats?.sisoRatePct ?? 0),
                    ),
                    const SizedBox(height: 28),
                    const Text('Quick Actions', style: PlcTheme.h2),
                    const SizedBox(height: 14),
                    _QuickAction(
                      label: 'New PLC Session',
                      icon: Icons.add_circle,
                      background: PlcTheme.primary,
                      foreground: Colors.white,
                      onTap: _startNewSession,
                    ),
                    const SizedBox(height: 12),
                    _QuickAction(
                      label: 'View History',
                      icon: Icons.history,
                      background: PlcTheme.accentLight,
                      foreground: PlcTheme.primary,
                      onTap: _openHistory,
                    ),
                    const SizedBox(height: 22),
                    _RecentLogsSection(
                      sessions: _recent,
                      onSeeAll: _openHistory,
                      onTap: _openSession,
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
            _buildBottomNav(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final schoolName = _school?.name ?? 'Your School';
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: const BoxDecoration(color: PlcTheme.primary),
      child: Row(
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: Image.asset('assets/images/app_icon.png'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Ghana Education Service',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  schoolName,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: _load,
            icon: const Icon(Icons.sync_alt, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(0, Icons.home_filled, 'HOME', () {
                setState(() => _navIndex = 0);
              }),
              _navItem(1, Icons.history, 'HISTORY', () {
                setState(() => _navIndex = 1);
                _openHistory();
              }),
              _navItem(2, Icons.settings, 'SETTINGS', () {
                setState(() => _navIndex = 2);
                Navigator.of(context).pop();
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(int idx, IconData icon, String label, VoidCallback onTap) {
    final active = _navIndex == idx;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: active ? PlcTheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                color: active ? Colors.white : PlcTheme.textMuted, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: active ? Colors.white : PlcTheme.textMuted,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.0,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _startNewSession() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PlcSessionFlow()),
    );
    await _load();
  }

  Future<void> _openSession(PlcSession session) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlcSessionFlow(existing: session),
      ),
    );
    await _load();
  }

  Future<void> _openHistory() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PlcHistory()),
    );
    await _load();
  }

  String _onTrackLabel(int sessions) =>
      sessions >= 4 ? 'On Track' : (sessions == 0 ? 'No sessions yet' : 'Below Target');
  String _attendanceLabel(double v) =>
      v >= 90 ? 'Excellent' : (v >= 75 ? 'Good' : 'Needs Attention');
  Color _attendanceColor(double v) =>
      v >= 90 ? PlcTheme.success : (v >= 75 ? PlcTheme.warning : PlcTheme.danger);
  String _sisoLabel(double v) =>
      v >= 100 ? 'Fully Compliant' : (v >= 75 ? 'Mostly Compliant' : 'Below Target');
  Color _sisoColor(double v) =>
      v >= 100 ? PlcTheme.success : (v >= 75 ? PlcTheme.warning : PlcTheme.danger);
}

class _StatCard extends StatelessWidget {
  final String eyebrow;
  final String value;
  final String? suffix;
  final String footerLabel;
  final Color footerColor;
  final IconData footerIcon;
  final Color barColor;

  const _StatCard({
    Key? key,
    required this.eyebrow,
    required this.value,
    this.suffix,
    required this.footerLabel,
    required this.footerColor,
    required this.footerIcon,
    required this.barColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: PlcTheme.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: PlcTheme.border),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 4,
              decoration: BoxDecoration(
                color: barColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(14),
                  bottomLeft: Radius.circular(14),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      eyebrow,
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.4,
                          color: PlcTheme.textMuted),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          value,
                          style: const TextStyle(
                            color: PlcTheme.primary,
                            fontSize: 38,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -1,
                          ),
                        ),
                        if (suffix != null) ...[
                          const SizedBox(width: 8),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Text(
                              suffix!,
                              style: const TextStyle(
                                  color: PlcTheme.textMuted, fontSize: 14),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(footerIcon, size: 16, color: footerColor),
                        const SizedBox(width: 6),
                        Text(
                          footerLabel,
                          style: TextStyle(
                            color: footerColor,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color background;
  final Color foreground;
  final VoidCallback onTap;

  const _QuickAction({
    Key? key,
    required this.label,
    required this.icon,
    required this.background,
    required this.foreground,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              height: 36,
              width: 36,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: foreground, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: foreground,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Icon(Icons.arrow_forward, color: foreground, size: 22),
          ],
        ),
      ),
    );
  }
}

class _RecentLogsSection extends StatelessWidget {
  final List<PlcSession> sessions;
  final VoidCallback onSeeAll;
  final ValueChanged<PlcSession> onTap;

  const _RecentLogsSection({
    Key? key,
    required this.sessions,
    required this.onSeeAll,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xffEEF1F8),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Recent Logs', style: PlcTheme.h2),
              TextButton(
                onPressed: onSeeAll,
                child: const Text('SEE ALL',
                    style: TextStyle(
                        color: PlcTheme.teal,
                        fontSize: 12,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          if (sessions.isEmpty)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 24),
              alignment: Alignment.center,
              child: const Text('No sessions yet. Start a new PLC session.',
                  style: PlcTheme.muted),
            )
          else
            ...sessions.map((s) => _RecentLogTile(
                  session: s,
                  onTap: () => onTap(s),
                )),
        ],
      ),
    );
  }
}

class _RecentLogTile extends StatelessWidget {
  final PlcSession session;
  final VoidCallback onTap;

  const _RecentLogTile({Key? key, required this.session, required this.onTap})
      : super(key: key);

  String _statusText() {
    switch (session.status) {
      case PlcStatus.sent:
        return 'Submitted';
      case PlcStatus.pending:
        return 'Pending sync';
      case PlcStatus.failed:
        return 'Sync failed';
      default:
        return 'Draft';
    }
  }

  Color _statusColor() {
    switch (session.status) {
      case PlcStatus.sent:
        return PlcTheme.success;
      case PlcStatus.failed:
        return PlcTheme.danger;
      case PlcStatus.pending:
        return PlcTheme.accentBlue;
      default:
        return PlcTheme.warning;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: PlcTheme.cardBackground,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: const Color(0xffE7F8EE),
                borderRadius: BorderRadius.circular(8),
              ),
              child:
                  const Icon(Icons.groups, color: PlcTheme.success, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    session.shortLabel(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${_statusText()} • ${DateFormat.yMMMd().format(session.updatedAt)}',
                    style: PlcTheme.muted,
                  ),
                ],
              ),
            ),
            Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.symmetric(horizontal: 6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _statusColor(),
              ),
            ),
            const Icon(Icons.chevron_right, color: PlcTheme.textMuted),
          ],
        ),
      ),
    );
  }
}
