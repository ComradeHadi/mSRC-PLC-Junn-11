import 'package:flutter/material.dart';

import '../plc_api.dart';
import '../plc_models.dart';
import '../plc_storage.dart';
import '../plc_toast.dart';
import '../plc_validation.dart';
import 'step_1_general_info.dart';
import 'step_2_session_details.dart';
import 'step_3_focus_areas.dart';
import 'step_4_attendance.dart';
import 'step_5_activities.dart';
import 'step_6_agreed_actions.dart';
import 'step_7_siso.dart';
import 'step_8_implementation.dart';

/// Hosts all 8 PLC step screens and orchestrates draft persistence + final
/// submission. The session is auto-saved between every step transition so
/// data survives if the user backgrounds the app mid-flow.
class PlcSessionFlow extends StatefulWidget {
  /// Optional pre-existing draft to resume.
  final PlcSession? existing;

  const PlcSessionFlow({Key? key, this.existing}) : super(key: key);

  @override
  State<PlcSessionFlow> createState() => _PlcSessionFlowState();
}

class _PlcSessionFlowState extends State<PlcSessionFlow> {
  late PlcSession _session;
  int _step = 1;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _session = widget.existing ?? PlcSession.newDraft();
  }

  Future<void> _persist({String? status}) async {
    if (status != null) _session.status = status;
    await PlcStorage.save(_session);
  }

  Future<void> _saveDraft() async {
    await _persist(status: PlcStatus.draft);
    if (!mounted) return;
    PlcToast.info(context, 'Draft saved locally.');
  }

  Future<void> _next() async {
    await _persist(status: PlcStatus.draft);
    if (!mounted) return;
    final next = _step + 1;
    setState(() => _step = next > 8 ? 8 : next);
  }

  void _back() {
    final prev = _step - 1;
    setState(() => _step = prev < 1 ? 1 : prev);
  }

  Future<bool> _onWillPop() async {
    if (_step > 1) {
      _back();
      return false;
    }
    // From step 1 — confirm exit so users don't lose their work.
    if (!mounted) return true;
    final exit = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Leave PLC session?'),
        content: const Text(
            'Your draft will be saved locally. You can resume from the History screen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await _persist(status: PlcStatus.draft);
              if (mounted) Navigator.pop(ctx, true);
            },
            child: const Text('Leave'),
          ),
        ],
      ),
    );
    return exit ?? false;
  }

  Future<void> _submit() async {
    // Final guard: re-validate the whole session against every contract rule
    // before sending. This covers paths that bypass the step-by-step gating —
    // e.g. resuming a saved draft and submitting directly from step 8 — so an
    // invalid payload can never reach POST /api/v1/plc/sessions.
    final blocking = PlcValidation.firstSessionError(_session);
    if (blocking != null) {
      if (!mounted) return;
      PlcToast.error(context, blocking);
      return;
    }

    setState(() => _submitting = true);
    // Mark as pending before sending so the local copy reflects intent.
    _session.status = PlcStatus.pending;
    _session.submissionError = null;
    await PlcStorage.save(_session);

    final result = await PlcApi.submitSession(_session);

    if (result.success) {
      _session.status = PlcStatus.sent;
      _session.sessionId = result.data;
      _session.submissionError = null;
      await PlcStorage.save(_session);
      if (!mounted) return;
      PlcToast.success(
        context,
        result.message ?? 'PLC session submitted successfully.',
      );
      Navigator.of(context).pop(true);
    } else {
      _session.status = PlcStatus.failed;
      _session.submissionError = result.message;
      await PlcStorage.save(_session);
      if (!mounted) return;
      setState(() => _submitting = false);
      PlcToast.error(
        context,
        result.message ?? 'Submission failed. Saved locally for retry.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: _buildStep(),
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case 1:
        return PlcStep1(
          session: _session,
          onNext: _next,
          onSaveDraft: _saveDraft,
        );
      case 2:
        return PlcStep2(
          session: _session,
          onNext: _next,
          onBack: _back,
          onSaveDraft: _saveDraft,
        );
      case 3:
        return PlcStep3(
          session: _session,
          onNext: _next,
          onBack: _back,
          onSaveDraft: _saveDraft,
        );
      case 4:
        return PlcStep4(
          session: _session,
          onNext: _next,
          onBack: _back,
          onSaveDraft: _saveDraft,
        );
      case 5:
        return PlcStep5(
          session: _session,
          onNext: _next,
          onBack: _back,
          onSaveDraft: _saveDraft,
        );
      case 6:
        return PlcStep6(
          session: _session,
          onNext: _next,
          onBack: _back,
          onSaveDraft: _saveDraft,
        );
      case 7:
        return PlcStep7(
          session: _session,
          onNext: _next,
          onBack: _back,
          onSaveDraft: _saveDraft,
        );
      case 8:
      default:
        return PlcStep8(
          session: _session,
          onBack: _back,
          onSaveDraft: _saveDraft,
          onSubmit: _submit,
          submitting: _submitting,
        );
    }
  }
}
