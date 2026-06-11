import 'dart:convert';

/// Sync status of a locally persisted PLC session draft.
class PlcStatus {
  /// User has begun filling the form but has not yet finished step 8.
  static const String draft = 'draft';

  /// Form is complete; queued for submission.
  static const String pending = 'pending';

  /// A submission attempt failed and is awaiting retry.
  static const String failed = 'failed';

  /// Successfully submitted to the server.
  static const String sent = 'sent';
}

/// Allowed values for `implementation_status` on the API.
class ImplementationStatus {
  static const String notStarted = 'not_started';
  static const String partial = 'partial';
  static const String fullyImplemented = 'fully_implemented';

  static String label(String? value) {
    switch (value) {
      case notStarted:
        return 'Not Started';
      case partial:
        return 'Partial';
      case fullyImplemented:
        return 'Fully Implemented';
      default:
        return '—';
    }
  }
}

class PlcSession {
  /// Local-only identifier used as the key in SharedPreferences.
  String localId;

  /// Server-assigned ID returned after a successful submission.
  int? sessionId;

  // ---- Step 1 — General Information ------------------------------------
  String? reportingPeriodStart; // YYYY-MM-DD
  String? reportingPeriodEnd;
  int? sessionNumber;
  String? sessionDate;

  // ---- Step 2 — Session Details (UI extras, kept locally) --------------
  String? sessionTopic;
  String? facilitatorName;

  // ---- Step 3 — Focus Areas --------------------------------------------
  List<String> focusAreas;

  // ---- Step 4 — Attendance ---------------------------------------------
  int? totalTeachers;
  int? maleTeachers;
  int? femaleTeachers;
  int? teachersPresent;
  int? malePresent;
  int? femalePresent;

  // ---- Step 5 — Activities ---------------------------------------------
  List<String> activityCategories; // local extra
  String? activityDescription; // mapped to API `challenges`

  // ---- Step 6 — Agreed Actions -----------------------------------------
  String? agreedActions;
  String? collectiveGoal; // local extra
  String? nextReviewDate; // local extra

  // ---- Step 7 — SISO Presence ------------------------------------------
  bool sisoPresent;
  String? sisoSupportProvided;

  // ---- Step 8 — Implementation -----------------------------------------
  String? implementationStatus; // not_started | partial | fully_implemented
  String? implementationEvidence;
  String? supportNeeded;

  // ---- Sync metadata ---------------------------------------------------
  String status;
  String? submissionError;
  DateTime createdAt;
  DateTime updatedAt;

  PlcSession({
    required this.localId,
    this.sessionId,
    this.reportingPeriodStart,
    this.reportingPeriodEnd,
    this.sessionNumber,
    this.sessionDate,
    this.sessionTopic,
    this.facilitatorName,
    List<String>? focusAreas,
    this.totalTeachers,
    this.maleTeachers,
    this.femaleTeachers,
    this.teachersPresent,
    this.malePresent,
    this.femalePresent,
    List<String>? activityCategories,
    this.activityDescription,
    this.agreedActions,
    this.collectiveGoal,
    this.nextReviewDate,
    this.sisoPresent = false,
    this.sisoSupportProvided,
    this.implementationStatus,
    this.implementationEvidence,
    this.supportNeeded,
    this.status = PlcStatus.draft,
    this.submissionError,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : focusAreas = focusAreas ?? [],
        activityCategories = activityCategories ?? [],
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  /// Build a fresh draft using the timestamp as a unique id.
  factory PlcSession.newDraft() {
    final now = DateTime.now();
    return PlcSession(
      localId: 'plc_${now.microsecondsSinceEpoch}',
      createdAt: now,
      updatedAt: now,
    );
  }

  /// Combine support_needed + implementation_evidence into a single labelled
  /// payload. The user explicitly opted to surface evidence inside
  /// `support_needed` since the API has no dedicated field for it.
  String? buildSupportPayload() {
    final ev = (implementationEvidence ?? '').trim();
    final sn = (supportNeeded ?? '').trim();
    if (ev.isEmpty && sn.isEmpty) return null;
    if (ev.isEmpty) return sn;
    if (sn.isEmpty) return 'Implementation Evidence:\n$ev';
    return 'Implementation Evidence:\n$ev\n\nSupport Needed:\n$sn';
  }

  /// Map a [PlcSession] to the exact body the `/sessions` endpoint expects.
  Map<String, dynamic> toApiPayload() {
    return {
      'reporting_period_start': reportingPeriodStart,
      'reporting_period_end': reportingPeriodEnd,
      'session_number': sessionNumber ?? 0,
      'session_date': sessionDate,
      'total_teachers': totalTeachers ?? 0,
      'male_teachers': maleTeachers ?? 0,
      'female_teachers': femaleTeachers ?? 0,
      'teachers_present': teachersPresent ?? 0,
      'male_present': malePresent ?? 0,
      'female_present': femalePresent ?? 0,
      'focus_areas': focusAreas,
      'agreed_actions': (agreedActions ?? '').trim(),
      'implementation_status':
          implementationStatus ?? ImplementationStatus.notStarted,
      'siso_present': sisoPresent,
      'siso_support_provided': (sisoSupportProvided ?? '').trim(),
      'support_needed': buildSupportPayload() ?? '',
      'challenges': (activityDescription ?? '').trim(),
    };
  }

  /// Full local persistence representation (includes meta + UI extras).
  Map<String, dynamic> toJson() => {
        'localId': localId,
        'sessionId': sessionId,
        'reporting_period_start': reportingPeriodStart,
        'reporting_period_end': reportingPeriodEnd,
        'session_number': sessionNumber,
        'session_date': sessionDate,
        'session_topic': sessionTopic,
        'facilitator_name': facilitatorName,
        'focus_areas': focusAreas,
        'total_teachers': totalTeachers,
        'male_teachers': maleTeachers,
        'female_teachers': femaleTeachers,
        'teachers_present': teachersPresent,
        'male_present': malePresent,
        'female_present': femalePresent,
        'activity_categories': activityCategories,
        'activity_description': activityDescription,
        'agreed_actions': agreedActions,
        'collective_goal': collectiveGoal,
        'next_review_date': nextReviewDate,
        'siso_present': sisoPresent,
        'siso_support_provided': sisoSupportProvided,
        'implementation_status': implementationStatus,
        'implementation_evidence': implementationEvidence,
        'support_needed': supportNeeded,
        'status': status,
        'submissionError': submissionError,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory PlcSession.fromJson(Map<String, dynamic> j) {
    List<String> stringList(dynamic v) {
      if (v == null) return [];
      if (v is List) return v.map((e) => e.toString()).toList();
      return [];
    }

    return PlcSession(
      localId: j['localId']?.toString() ?? 'plc_${DateTime.now().microsecondsSinceEpoch}',
      sessionId: j['sessionId'] is int ? j['sessionId'] as int : null,
      reportingPeriodStart: j['reporting_period_start']?.toString(),
      reportingPeriodEnd: j['reporting_period_end']?.toString(),
      sessionNumber:
          j['session_number'] is int ? j['session_number'] as int : null,
      sessionDate: j['session_date']?.toString(),
      sessionTopic: j['session_topic']?.toString(),
      facilitatorName: j['facilitator_name']?.toString(),
      focusAreas: stringList(j['focus_areas']),
      totalTeachers:
          j['total_teachers'] is int ? j['total_teachers'] as int : null,
      maleTeachers:
          j['male_teachers'] is int ? j['male_teachers'] as int : null,
      femaleTeachers:
          j['female_teachers'] is int ? j['female_teachers'] as int : null,
      teachersPresent:
          j['teachers_present'] is int ? j['teachers_present'] as int : null,
      malePresent: j['male_present'] is int ? j['male_present'] as int : null,
      femalePresent:
          j['female_present'] is int ? j['female_present'] as int : null,
      activityCategories: stringList(j['activity_categories']),
      activityDescription: j['activity_description']?.toString(),
      agreedActions: j['agreed_actions']?.toString(),
      collectiveGoal: j['collective_goal']?.toString(),
      nextReviewDate: j['next_review_date']?.toString(),
      sisoPresent: j['siso_present'] == true,
      sisoSupportProvided: j['siso_support_provided']?.toString(),
      implementationStatus: j['implementation_status']?.toString(),
      implementationEvidence: j['implementation_evidence']?.toString(),
      supportNeeded: j['support_needed']?.toString(),
      status: j['status']?.toString() ?? PlcStatus.draft,
      submissionError: j['submissionError']?.toString(),
      createdAt: DateTime.tryParse(j['createdAt']?.toString() ?? '') ??
          DateTime.now(),
      updatedAt: DateTime.tryParse(j['updatedAt']?.toString() ?? '') ??
          DateTime.now(),
    );
  }

  String encode() => jsonEncode(toJson());

  static PlcSession decode(String raw) =>
      PlcSession.fromJson(jsonDecode(raw) as Map<String, dynamic>);

  /// Human-readable single-line summary used by the dashboard "Recent Logs".
  String shortLabel() {
    if (sessionTopic != null && sessionTopic!.trim().isNotEmpty) {
      return sessionTopic!.trim();
    }
    if (focusAreas.isNotEmpty) {
      return focusAreas.first;
    }
    return sessionNumber != null
        ? 'PLC Session #$sessionNumber'
        : 'PLC Session';
  }
}

/// Minimal representation of a remote session as returned by `/sessions/{id}`.
class PlcRemoteSession {
  final int? sessionId;
  final String? sessionTopic;
  final String? sessionDate;
  final String? status; // verified | pending | flagged | etc.
  final String? implementationStatus;
  final List<String> focusAreas;

  PlcRemoteSession({
    this.sessionId,
    this.sessionTopic,
    this.sessionDate,
    this.status,
    this.implementationStatus,
    this.focusAreas = const [],
  });

  factory PlcRemoteSession.fromJson(Map<String, dynamic> j) {
    List<String> stringList(dynamic v) {
      if (v == null) return [];
      if (v is List) return v.map((e) => e.toString()).toList();
      return [];
    }

    return PlcRemoteSession(
      sessionId: j['session_id'] is int
          ? j['session_id'] as int
          : (j['id'] is int ? j['id'] as int : null),
      sessionTopic: j['session_topic']?.toString() ??
          j['topic']?.toString() ??
          j['title']?.toString(),
      sessionDate: j['session_date']?.toString(),
      status: j['status']?.toString(),
      implementationStatus: j['implementation_status']?.toString(),
      focusAreas: stringList(j['focus_areas']),
    );
  }
}
