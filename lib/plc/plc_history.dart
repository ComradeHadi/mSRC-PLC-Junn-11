import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'plc_api.dart';
import 'plc_models.dart';
import 'plc_storage.dart';
import 'plc_theme.dart';
import 'plc_toast.dart';
import 'steps/plc_session_flow.dart';

enum _Filter { all, verified, flagged, pending }

/// Unified entry the list renders — either backed by a remote record or a
/// local draft awaiting sync.
class _Entry {
  final String? title;
  final String? subtitle;
  final DateTime? when;
  final String displayStatus; // Verified / Pending / Flagged / Draft
  final Color statusColor;
  final PlcSession? local;
  final PlcRemoteSession? remote;

  _Entry({
    this.title,
    this.subtitle,
    this.when,
    required this.displayStatus,
    required this.statusColor,
    this.local,
    this.remote,
  });

  bool matches(_Filter f) {
    if (f == _Filter.all) return true;
    final s = displayStatus.toLowerCase();
    switch (f) {
      case _Filter.verified:
        return s == 'verified';
      case _Filter.flagged:
        return s == 'flagged';
      case _Filter.pending:
        return s == 'pending' || s == 'draft';
      default:
        return true;
    }
  }
}

class PlcHistory extends StatefulWidget {
  const PlcHistory({Key? key}) : super(key: key);

  @override
  State<PlcHistory> createState() => _PlcHistoryState();
}

class _PlcHistoryState extends State<PlcHistory> {
  bool _loading = true;
  String? _error;
  List<_Entry> _entries = [];
  String _query = '';
  _Filter _filter = _Filter.all;
  int _navIndex = 1;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final schoolId = await getCurrentSchoolId();
    final out = <_Entry>[];

    // 1) Remote
    if (schoolId > 0) {
      final res = await PlcApi.fetchHistory(schoolId: schoolId);
      if (res.success && res.data != null) {
        for (final r in res.data!) {
          out.add(_remoteToEntry(r));
        }
      } else if (res.message != null) {
        _error = res.message;
      }
    }

    // 2) Local drafts/pending/failed (skip 'sent' to avoid duplicating
    //    rows that have already been confirmed by the server).
    final local = await PlcStorage.loadAll();
    for (final s in local) {
      if (s.status == PlcStatus.sent) continue;
      out.add(_localToEntry(s));
    }

    out.sort((a, b) {
      final ad = a.when?.millisecondsSinceEpoch ?? 0;
      final bd = b.when?.millisecondsSinceEpoch ?? 0;
      return bd.compareTo(ad);
    });

    if (!mounted) return;
    setState(() {
      _entries = out;
      _loading = false;
    });
  }

  _Entry _remoteToEntry(PlcRemoteSession r) {
    final status = (r.status ?? 'verified').toLowerCase();
    String display;
    Color color;
    switch (status) {
      case 'flagged':
      case 'failed':
      case 'rejected':
        display = 'Flagged';
        color = PlcTheme.danger;
        break;
      case 'pending':
      case 'draft':
        display = 'Pending';
        color = PlcTheme.accentBlue;
        break;
      default:
        display = 'Verified';
        color = PlcTheme.success;
    }
    DateTime? when;
    if (r.sessionDate != null) {
      when = DateTime.tryParse(r.sessionDate!);
    }
    return _Entry(
      title: r.sessionTopic ??
          (r.sessionId != null ? 'Session #${r.sessionId}' : 'PLC Session'),
      subtitle: r.focusAreas.isNotEmpty
          ? r.focusAreas.join(', ')
          : ImplementationStatus.label(r.implementationStatus),
      when: when,
      displayStatus: display,
      statusColor: color,
      remote: r,
    );
  }

  _Entry _localToEntry(PlcSession s) {
    String display;
    Color color;
    switch (s.status) {
      case PlcStatus.sent:
        display = 'Verified';
        color = PlcTheme.success;
        break;
      case PlcStatus.failed:
        display = 'Flagged';
        color = PlcTheme.danger;
        break;
      case PlcStatus.pending:
        display = 'Pending';
        color = PlcTheme.accentBlue;
        break;
      default:
        display = 'Draft';
        color = PlcTheme.warning;
    }
    return _Entry(
      title: s.shortLabel(),
      subtitle: s.facilitatorName ??
          (s.focusAreas.isNotEmpty ? s.focusAreas.join(', ') : 'Saved locally'),
      when: s.updatedAt,
      displayStatus: display,
      statusColor: color,
      local: s,
    );
  }

  List<_Entry> _visible() {
    return _entries.where((e) {
      if (!e.matches(_filter)) return false;
      if (_query.isEmpty) return true;
      final q = _query.toLowerCase();
      return (e.title?.toLowerCase().contains(q) ?? false) ||
          (e.subtitle?.toLowerCase().contains(q) ?? false);
    }).toList();
  }

  Future<void> _onTap(_Entry e) async {
    final local = e.local;
    if (local == null) {
      // Remote-only: nothing to retry, just inform.
      PlcToast.info(context, 'Remote sessions are read-only here.');
      return;
    }
    if (local.status == PlcStatus.failed ||
        local.status == PlcStatus.pending ||
        local.status == PlcStatus.draft) {
      await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => PlcSessionFlow(existing: local)),
      );
      await _load();
    } else {
      PlcToast.info(context, 'Already submitted.');
    }
  }

  @override
  Widget build(BuildContext context) {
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
                    _buildSearch(),
                    const SizedBox(height: 14),
                    _buildFilters(),
                    const SizedBox(height: 14),
                    if (_loading)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 40),
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else if (_error != null && _entries.isEmpty)
                      _buildError()
                    else
                      ..._buildList(),
                    const SizedBox(height: 24),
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
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 14),
      decoration: const BoxDecoration(color: PlcTheme.background),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back, color: PlcTheme.textDark),
          ),
          const Expanded(
            child: Text(
              'Submission History',
              style: TextStyle(
                color: PlcTheme.textDark,
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          IconButton(
            onPressed: _load,
            icon: const Icon(Icons.refresh, color: PlcTheme.textDark),
          ),
        ],
      ),
    );
  }

  Widget _buildSearch() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: PlcTheme.border),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: PlcTheme.textMuted, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'Search submissions...',
                hintStyle: TextStyle(color: PlcTheme.textMuted),
                contentPadding: EdgeInsets.symmetric(vertical: 14),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    Widget chip(String label, _Filter f) {
      final active = _filter == f;
      return Padding(
        padding: const EdgeInsets.only(right: 8),
        child: InkWell(
          onTap: () => setState(() => _filter = f),
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: active ? PlcTheme.primary : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: active ? PlcTheme.primary : PlcTheme.border,
              ),
            ),
            child: Text(
              label,
              style: TextStyle(
                color: active ? Colors.white : PlcTheme.textDark,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          chip('All', _Filter.all),
          chip('Verified', _Filter.verified),
          chip('Flagged', _Filter.flagged),
          chip('Pending', _Filter.pending),
        ],
      ),
    );
  }

  Widget _buildError() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xffFFE9E9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.error_outline, color: PlcTheme.danger),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              _error ?? 'Could not load remote history.',
              style: const TextStyle(color: PlcTheme.textDark, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildList() {
    final list = _visible();
    if (list.isEmpty) {
      return [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 40),
          alignment: Alignment.center,
          child: const Text(
            'No submissions match your filters.',
            style: PlcTheme.muted,
          ),
        ),
      ];
    }
    return list.map((e) => _HistoryTile(entry: e, onTap: () => _onTap(e))).toList();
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
                Navigator.of(context).pop();
              }),
              _navItem(1, Icons.history, 'HISTORY', () {
                setState(() => _navIndex = 1);
              }),
              _navItem(2, Icons.settings, 'SETTINGS', () {
                setState(() => _navIndex = 2);
                Navigator.of(context).popUntil((route) => route.isFirst);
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
}

class _HistoryTile extends StatelessWidget {
  final _Entry entry;
  final VoidCallback onTap;

  const _HistoryTile({Key? key, required this.entry, required this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dateLabel = entry.when != null
        ? DateFormat('MMM d, yyyy').format(entry.when!)
        : '—';
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: PlcTheme.border),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: const Color(0xffEEF1F8),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.assignment_outlined,
                  color: PlcTheme.primary, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          entry.title ?? 'PLC Session',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w700),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: entry.statusColor.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          entry.displayStatus,
                          style: TextStyle(
                            color: entry.statusColor,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  if (entry.subtitle != null)
                    Text(
                      entry.subtitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: PlcTheme.muted,
                    ),
                  const SizedBox(height: 4),
                  Text(dateLabel,
                      style: const TextStyle(
                          color: PlcTheme.textMuted, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
