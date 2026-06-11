import 'package:flutter/material.dart';

import '../plc_models.dart';
import '../plc_theme.dart';
import '../plc_validation.dart';
import '../plc_widgets.dart';

class PlcStep4 extends StatefulWidget {
  final PlcSession session;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final VoidCallback onSaveDraft;

  const PlcStep4({
    Key? key,
    required this.session,
    required this.onNext,
    required this.onBack,
    required this.onSaveDraft,
  }) : super(key: key);

  @override
  State<PlcStep4> createState() => _PlcStep4State();
}

class _PlcStep4State extends State<PlcStep4> {
  late TextEditingController _total;
  late TextEditingController _maleT;
  late TextEditingController _femaleT;
  late TextEditingController _totalP;
  late TextEditingController _maleP;
  late TextEditingController _femaleP;

  @override
  void initState() {
    super.initState();
    final s = widget.session;
    _total = TextEditingController(text: s.totalTeachers?.toString() ?? '');
    _maleT = TextEditingController(text: s.maleTeachers?.toString() ?? '');
    _femaleT = TextEditingController(text: s.femaleTeachers?.toString() ?? '');
    _totalP = TextEditingController(text: s.teachersPresent?.toString() ?? '');
    _maleP = TextEditingController(text: s.malePresent?.toString() ?? '');
    _femaleP = TextEditingController(text: s.femalePresent?.toString() ?? '');
  }

  @override
  void dispose() {
    _total.dispose();
    _maleT.dispose();
    _femaleT.dispose();
    _totalP.dispose();
    _maleP.dispose();
    _femaleP.dispose();
    super.dispose();
  }

  int _establishmentDelta() {
    final t = widget.session.totalTeachers ?? 0;
    final m = widget.session.maleTeachers ?? 0;
    final f = widget.session.femaleTeachers ?? 0;
    return t - (m + f);
  }

  int _attendanceDelta() {
    final t = widget.session.teachersPresent ?? 0;
    final m = widget.session.malePresent ?? 0;
    final f = widget.session.femalePresent ?? 0;
    return t - (m + f);
  }

  bool _validate() {
    final err = PlcValidation.validateAttendance(widget.session);
    if (err != null) {
      _err(err);
      return false;
    }
    return true;
  }

  void _err(String m) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(m)));
  }

  @override
  Widget build(BuildContext context) {
    final estDelta = _establishmentDelta();
    final attDelta = _attendanceDelta();
    return Scaffold(
      backgroundColor: PlcTheme.background,
      appBar: const PlcGesAppBar(
        title: 'Ghana Education Service',
        subtitle: 'PLC FIELD APP',
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('STEP 4 OF 8', style: PlcTheme.eyebrow),
                        Text('Attendance Validation',
                            style: TextStyle(
                                color: PlcTheme.textDark,
                                fontSize: 13,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: const LinearProgressIndicator(
                        value: 4 / 8,
                        minHeight: 5,
                        backgroundColor: PlcTheme.border,
                        valueColor:
                            AlwaysStoppedAnimation(PlcTheme.primary),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text('Attendance & Gender Breakdown',
                        style: PlcTheme.h2),
                    const SizedBox(height: 6),
                    const Text(
                      'Provide precise figures for the professional learning community session.',
                      style: PlcTheme.muted,
                    ),
                    const SizedBox(height: 18),
                    PlcCard(
                      leftBarColor: PlcTheme.primary,
                      color: PlcTheme.cardMuted,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Icon(Icons.groups, color: PlcTheme.primary),
                              SizedBox(width: 8),
                              Text('STAFF ESTABLISHMENT',
                                  style: PlcTheme.label),
                            ],
                          ),
                          const SizedBox(height: 14),
                          const PlcFieldLabel('Total Teachers'),
                          PlcIntField(
                            controller: _total,
                            onChanged: (v) =>
                                setState(() => widget.session.totalTeachers = v),
                          ),
                          const SizedBox(height: 14),
                          const PlcFieldLabel('Male Teachers'),
                          PlcIntField(
                            controller: _maleT,
                            onChanged: (v) =>
                                setState(() => widget.session.maleTeachers = v),
                          ),
                          const SizedBox(height: 14),
                          const PlcFieldLabel('Female Teachers'),
                          PlcIntField(
                            controller: _femaleT,
                            onChanged: (v) => setState(
                                () => widget.session.femaleTeachers = v),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    PlcCard(
                      leftBarColor: PlcTheme.accentBlue,
                      color: PlcTheme.cardMuted,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Icon(Icons.how_to_reg,
                                  color: PlcTheme.accentBlue),
                              SizedBox(width: 8),
                              Text('SESSION ATTENDANCE',
                                  style: PlcTheme.label),
                            ],
                          ),
                          const SizedBox(height: 14),
                          const PlcFieldLabel('Total Present'),
                          PlcIntField(
                            controller: _totalP,
                            onChanged: (v) => setState(
                                () => widget.session.teachersPresent = v),
                          ),
                          const SizedBox(height: 14),
                          const PlcFieldLabel('Male Present'),
                          PlcIntField(
                            controller: _maleP,
                            onChanged: (v) =>
                                setState(() => widget.session.malePresent = v),
                          ),
                          const SizedBox(height: 14),
                          const PlcFieldLabel('Female Present'),
                          PlcIntField(
                            controller: _femaleP,
                            onChanged: (v) => setState(
                                () => widget.session.femalePresent = v),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: PlcTheme.primary,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Icon(Icons.balance, color: PlcTheme.accentLight),
                              SizedBox(width: 8),
                              Text('STRICT EQUALITY VALIDATION',
                                  style: TextStyle(
                                      color: PlcTheme.accentLight,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.4)),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'All figures must align. Total Teachers must equal Male + Female, and Total Present must equal Male Present + Female Present.',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 13.5,
                                height: 1.4),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: _DeltaTile(
                                  label: 'ESTABLISHMENT DELTA',
                                  delta: estDelta,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _DeltaTile(
                                  label: 'ATTENDANCE DELTA',
                                  delta: attDelta,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            PlcStepFooter(
              onBack: widget.onBack,
              onSaveDraft: widget.onSaveDraft,
              onNext: () {
                if (_validate()) widget.onNext();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DeltaTile extends StatelessWidget {
  final String label;
  final int delta;

  const _DeltaTile({Key? key, required this.label, required this.delta})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ok = delta == 0;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: PlcTheme.primaryDark,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
                color: Colors.white70,
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.1),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Text(
                delta.toString(),
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800),
              ),
              const SizedBox(width: 8),
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ok ? PlcTheme.success : PlcTheme.danger,
                ),
                child: Icon(
                  ok ? Icons.check : Icons.priority_high,
                  size: 14,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
