import 'plc_models.dart';

/// Canonical contract constants + client-side validation for the PLC **session**
/// feature, mirroring the "PLC Session Rules To Validate Client-Side" section of
/// `validations.pdf`.
///
/// This is the single source of truth used by the per-step screens and by
/// [PlcSessionFlow] as a final guard before submit, so an invalid payload can
/// never reach `POST /api/v1/plc/sessions` — including when a previously saved
/// draft is resumed and submitted directly.
///
/// Each per-step helper returns the first blocking error message (suitable for a
/// SnackBar/toast), or `null` when that step is valid.
class PlcValidation {
  PlcValidation._();

  // ---- Contract enums -------------------------------------------------

  /// Allowed `focus_areas` values accepted by the API.
  static const Set<String> focusAreaValues = {
    'phonics',
    'stem_integration',
    'diff_learning',
    'classroom_management',
    'ncp_framework',
    'literacy',
    'numeracy',
    'assessment',
  };

  /// Allowed `implementation_status` values accepted by the API.
  static const Set<String> implementationStatusValues = {
    'not_started',
    'partial',
    'fully_implemented',
  };

  // ---- Numeric / length bounds ---------------------------------------

  static const int maxFocusAreas = 5;
  static const int minAgreedActions = 10;
  static const int maxAgreedActions = 5000;

  /// Reporting period must not exceed this many days (inclusive of both ends).
  static const int maxReportingPeriodDays = 31;

  // ---- Date helpers ---------------------------------------------------

  /// Parse a `yyyy-MM-dd` string to a date-only [DateTime], or `null` when the
  /// value is missing or unparseable.
  static DateTime? _parseDate(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    final d = DateTime.tryParse(raw.trim());
    if (d == null) return null;
    return DateTime(d.year, d.month, d.day);
  }

  /// Today, truncated to date precision (local time).
  static DateTime _today() {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day);
  }

  /// Inclusive day count between two date-only values (same day == 1).
  static int _inclusiveDays(DateTime start, DateTime end) =>
      end.difference(start).inDays + 1;

  // ---- Per-step validators (return first error, or null when valid) ---

  /// Step 1 — reporting period + session identity.
  static String? validateGeneralInfo(PlcSession s) {
    final today = _today();

    // reporting_period_start: required, valid date, not in the future.
    if (s.reportingPeriodStart == null ||
        s.reportingPeriodStart!.trim().isEmpty) {
      return 'Reporting period start is required.';
    }
    final start = _parseDate(s.reportingPeriodStart);
    if (start == null) {
      return 'Reporting period start is not a valid date.';
    }
    if (start.isAfter(today)) {
      return 'Reporting period start cannot be in the future.';
    }

    // reporting_period_end: required, valid date, on or after start.
    if (s.reportingPeriodEnd == null || s.reportingPeriodEnd!.trim().isEmpty) {
      return 'Reporting period end is required.';
    }
    final end = _parseDate(s.reportingPeriodEnd);
    if (end == null) {
      return 'Reporting period end is not a valid date.';
    }
    if (end.isBefore(start)) {
      return 'Reporting period end must be on or after the start date.';
    }

    // Period must not exceed 31 days.
    if (_inclusiveDays(start, end) > maxReportingPeriodDays) {
      return 'Reporting period must not exceed $maxReportingPeriodDays days.';
    }

    // session_number: required, >= 1.
    if (s.sessionNumber == null || s.sessionNumber! < 1) {
      return 'Enter a valid session number (must be 1 or greater).';
    }

    // session_date: required, valid date, within the reporting period.
    if (s.sessionDate == null || s.sessionDate!.trim().isEmpty) {
      return 'Session date is required.';
    }
    final session = _parseDate(s.sessionDate);
    if (session == null) {
      return 'Session date is not a valid date.';
    }
    if (session.isBefore(start) || session.isAfter(end)) {
      return 'Session date must fall within the reporting period.';
    }

    return null;
  }

  /// Step 3 — focus areas (1..5 items, each from the allowed enum).
  static String? validateFocusAreas(PlcSession s) {
    final areas = s.focusAreas;
    if (areas.isEmpty) {
      return 'Select at least one focus area to continue.';
    }
    if (areas.length > maxFocusAreas) {
      return 'Select no more than $maxFocusAreas focus areas.';
    }
    for (final a in areas) {
      if (!focusAreaValues.contains(a)) {
        return 'Unsupported focus area: $a.';
      }
    }
    return null;
  }

  /// Step 4 — attendance + gender breakdown.
  static String? validateAttendance(PlcSession s) {
    final total = s.totalTeachers;
    final maleT = s.maleTeachers;
    final femaleT = s.femaleTeachers;
    final present = s.teachersPresent;
    final maleP = s.malePresent;
    final femaleP = s.femalePresent;

    if (total == null || total < 1) {
      return 'Enter total number of teachers (must be 1 or greater).';
    }
    if (maleT == null || maleT < 0) {
      return 'Enter the number of male teachers.';
    }
    if (femaleT == null || femaleT < 0) {
      return 'Enter the number of female teachers.';
    }
    if (maleT + femaleT != total) {
      return 'Total Teachers must equal Male + Female teachers.';
    }

    if (present == null || present < 0) {
      return 'Enter the number of teachers present.';
    }
    if (present > total) {
      return 'Teachers present cannot exceed Total Teachers.';
    }
    if (maleP == null || maleP < 0) {
      return 'Enter the number of male teachers present.';
    }
    if (femaleP == null || femaleP < 0) {
      return 'Enter the number of female teachers present.';
    }
    if (maleP + femaleP != present) {
      return 'Total Present must equal Male Present + Female Present.';
    }

    return null;
  }

  /// Step 6 — agreed actions (10..5000 characters, trimmed).
  static String? validateAgreedActions(PlcSession s) {
    final actions = (s.agreedActions ?? '').trim();
    if (actions.isEmpty) {
      return 'Session resolutions and implementation plan are required.';
    }
    if (actions.length < minAgreedActions) {
      return 'Agreed actions must be at least $minAgreedActions characters.';
    }
    if (actions.length > maxAgreedActions) {
      return 'Agreed actions must be at most $maxAgreedActions characters.';
    }
    return null;
  }

  /// Step 7 — SISO presence + support. `siso_support_provided` becomes required
  /// when `siso_present == true`.
  static String? validateSiso(PlcSession s) {
    if (s.sisoPresent && (s.sisoSupportProvided ?? '').trim().isEmpty) {
      return 'Describe the support provided by the SISO.';
    }
    return null;
  }

  /// Step 8 — implementation status (required + allowed enum).
  static String? validateImplementation(PlcSession s) {
    final status = s.implementationStatus;
    if (status == null || status.isEmpty) {
      return 'Pick an implementation status.';
    }
    if (!implementationStatusValues.contains(status)) {
      return 'Unsupported implementation status: $status.';
    }
    return null;
  }

  // ---- Whole-session guard -------------------------------------------

  /// Run every rule and return all errors (empty list == valid). Used as the
  /// final gate before the payload is marked pending / sent.
  static List<String> validateSession(PlcSession s) {
    final errors = <String>[];
    void add(String? e) {
      if (e != null) errors.add(e);
    }

    add(validateGeneralInfo(s));
    add(validateFocusAreas(s));
    add(validateAttendance(s));
    add(validateAgreedActions(s));
    add(validateSiso(s));
    add(validateImplementation(s));
    return errors;
  }

  /// First blocking error for the whole session, or `null` when valid.
  static String? firstSessionError(PlcSession s) {
    final errors = validateSession(s);
    return errors.isEmpty ? null : errors.first;
  }
}
