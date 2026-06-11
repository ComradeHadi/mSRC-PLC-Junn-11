import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'plc_models.dart';

/// Tiny SharedPreferences-backed store for PLC session drafts.
///
/// We keep an index list at [_kIndexKey] so the dashboard can quickly load
/// the most recent items without scanning every key in prefs.
class PlcStorage {
  static const String _kIndexKey = 'plc_session_index';
  static const String _kEntryPrefix = 'plc_session_';

  static String _key(String localId) => '$_kEntryPrefix$localId';

  /// Save (or replace) the session and refresh its position in the index.
  static Future<void> save(PlcSession session) async {
    session.updatedAt = DateTime.now();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key(session.localId), session.encode());

    final index = await _loadIndex(prefs);
    index.remove(session.localId);
    index.insert(0, session.localId); // most recent first
    await prefs.setStringList(_kIndexKey, index);
  }

  /// Update only the status / submissionError without rewriting form data.
  static Future<void> updateStatus(
    String localId, {
    required String status,
    String? error,
    int? sessionId,
  }) async {
    final existing = await load(localId);
    if (existing == null) return;
    existing.status = status;
    existing.submissionError = error;
    if (sessionId != null) existing.sessionId = sessionId;
    await save(existing);
  }

  static Future<PlcSession?> load(String localId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key(localId));
    if (raw == null) return null;
    try {
      return PlcSession.decode(raw);
    } catch (_) {
      return null;
    }
  }

  /// All locally stored sessions, most recent first.
  static Future<List<PlcSession>> loadAll() async {
    final prefs = await SharedPreferences.getInstance();
    final ids = await _loadIndex(prefs);
    final out = <PlcSession>[];
    for (final id in ids) {
      final raw = prefs.getString(_key(id));
      if (raw == null) continue;
      try {
        out.add(PlcSession.decode(raw));
      } catch (_) {
        // ignore malformed entries
      }
    }
    return out;
  }

  /// Sessions still needing to be sent (status pending or failed).
  static Future<List<PlcSession>> loadUnsynced() async {
    final all = await loadAll();
    return all
        .where((s) =>
            s.status == PlcStatus.pending || s.status == PlcStatus.failed)
        .toList();
  }

  static Future<void> delete(String localId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key(localId));
    final index = await _loadIndex(prefs);
    index.remove(localId);
    await prefs.setStringList(_kIndexKey, index);
  }

  static Future<List<String>> _loadIndex(SharedPreferences prefs) async {
    final stored = prefs.getStringList(_kIndexKey);
    if (stored != null) return List<String>.from(stored);
    // Backwards-compat: discover entries by scanning keys, then persist index.
    final discovered = prefs
        .getKeys()
        .where((k) => k.startsWith(_kEntryPrefix))
        .map((k) => k.substring(_kEntryPrefix.length))
        .toList();
    discovered.sort((a, b) => b.compareTo(a));
    await prefs.setStringList(_kIndexKey, discovered);
    return discovered;
  }

  /// Convenience: count locally stored sessions for the dashboard counter.
  static Future<int> countAll() async {
    final all = await loadAll();
    return all.length;
  }

  /// Aggregate stats used by the dashboard cards.
  static Future<PlcDashboardStats> computeStats() async {
    final all = await loadAll();
    int totalSessions = all.length;
    int totalTeachers = 0;
    int totalPresent = 0;
    int sisoSessions = 0;
    int sisoPresent = 0;
    for (final s in all) {
      totalTeachers += s.totalTeachers ?? 0;
      totalPresent += s.teachersPresent ?? 0;
      sisoSessions += 1;
      if (s.sisoPresent) sisoPresent += 1;
    }
    final avgAttendance = totalTeachers == 0
        ? 0.0
        : ((totalPresent / totalTeachers).clamp(0.0, 1.0) * 100.0).toDouble();
    final sisoRate = sisoSessions == 0
        ? 0.0
        : ((sisoPresent / sisoSessions).clamp(0.0, 1.0) * 100.0).toDouble();
    return PlcDashboardStats(
      totalSessions: totalSessions,
      avgAttendancePct: avgAttendance,
      sisoRatePct: sisoRate,
    );
  }
}

class PlcDashboardStats {
  final int totalSessions;
  final double avgAttendancePct;
  final double sisoRatePct;

  PlcDashboardStats({
    required this.totalSessions,
    required this.avgAttendancePct,
    required this.sisoRatePct,
  });
}

/// Helper for safely parsing the school id off the stored user info.
/// Falls back to 0 if no school is set so the request can still be attempted.
Future<int> getCurrentSchoolId() async {
  final prefs = await SharedPreferences.getInstance();
  final raw = prefs.getString('user_info');
  if (raw == null) return 0;
  try {
    final decoded = jsonDecode(raw);
    final school = decoded is Map ? decoded['school'] : null;
    if (school is Map && school['id'] is int) return school['id'] as int;
    if (school is Map && school['id'] != null) {
      return int.tryParse(school['id'].toString()) ?? 0;
    }
  } catch (_) {}
  return 0;
}
