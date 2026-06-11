import 'package:flutter/material.dart';

import '../plc_models.dart';
import '../plc_theme.dart';
import '../plc_validation.dart';
import '../plc_widgets.dart';

class PlcStep6 extends StatefulWidget {
  final PlcSession session;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final VoidCallback onSaveDraft;

  const PlcStep6({
    Key? key,
    required this.session,
    required this.onNext,
    required this.onBack,
    required this.onSaveDraft,
  }) : super(key: key);

  @override
  State<PlcStep6> createState() => _PlcStep6State();
}

class _PlcStep6State extends State<PlcStep6> {
  late TextEditingController _actions;
  late TextEditingController _goal;

  @override
  void initState() {
    super.initState();
    _actions = TextEditingController(text: widget.session.agreedActions ?? '');
    _goal = TextEditingController(text: widget.session.collectiveGoal ?? '');
  }

  @override
  void dispose() {
    _actions.dispose();
    _goal.dispose();
    super.dispose();
  }

  bool _validate() {
    final err = PlcValidation.validateAgreedActions(widget.session);
    if (err != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(err)));
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PlcTheme.background,
      appBar: const PlcGesAppBar(title: 'Ghana Education Service', subtitle: 'PLC Form Submission'),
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
                      children: [
                        const Text('STEP 6 OF 8', style: PlcTheme.eyebrow),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: PlcTheme.border),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 7,
                                height: 7,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: PlcTheme.success,
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Text('LIVE SYNCING',
                                  style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.1)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Expanded(
                          child: Text('Agreed Actions', style: PlcTheme.h1),
                        ),
                        const SizedBox(width: 10),
                        Text('75% Complete',
                            style: TextStyle(
                              color: PlcTheme.primary.withOpacity(0.55),
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            )),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _SegmentedProgress(active: 6, total: 8),
                    const SizedBox(height: 18),
                    PlcCard(
                      leftBarColor: PlcTheme.primary,
                      color: PlcTheme.cardMuted,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Post-Session Commitments',
                              style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: PlcTheme.textDark)),
                          const SizedBox(height: 8),
                          const Text(
                            "Document the specific pedagogical changes or administrative tasks that members of the Professional Learning Community have collectively committed to implement before the next session.",
                            style: PlcTheme.muted,
                          ),
                          const SizedBox(height: 14),
                          const Text('SESSION RESOLUTIONS & IMPLEMENTATION PLAN',
                              style: PlcTheme.label),
                          const SizedBox(height: 8),
                          PlcTextField(
                            controller: _actions,
                            maxLines: 7,
                            hint:
                                "Example: By the next meeting, all Primary 4 teachers will have implemented the 'Think-Pair-Share' strategy during Mathematics periods...",
                            onChanged: (v) =>
                                widget.session.agreedActions = v,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.info,
                                  color: PlcTheme.textMuted, size: 18),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Ensure actions are SMART (Specific, Measurable, Achievable, Relevant, Time-bound).',
                                  style: PlcTheme.muted
                                      .copyWith(fontStyle: FontStyle.italic),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    PlcCard(
                      leftBarColor: PlcTheme.accentBlue,
                      child: Row(
                        children: [
                          Container(
                            height: 38,
                            width: 38,
                            decoration: BoxDecoration(
                              color: const Color(0xffE8F0FE),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.groups,
                                color: PlcTheme.accentBlue, size: 22),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('COLLECTIVE GOAL',
                                    style: PlcTheme.label),
                                const SizedBox(height: 6),
                                PlcTextField(
                                  controller: _goal,
                                  hint:
                                      'Improve Grade 4 numeracy through collaborative peer-observation.',
                                  maxLines: 2,
                                  onChanged: (v) =>
                                      widget.session.collectiveGoal = v,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    PlcCard(
                      leftBarColor: PlcTheme.success,
                      child: Row(
                        children: [
                          Container(
                            height: 38,
                            width: 38,
                            decoration: BoxDecoration(
                              color: const Color(0xffE6FBF3),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.calendar_month,
                                color: PlcTheme.success, size: 22),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('NEXT REVIEW DATE',
                                    style: PlcTheme.label),
                                const SizedBox(height: 6),
                                PlcDateField(
                                  value: widget.session.nextReviewDate,
                                  onPicked: (v) => setState(
                                      () => widget.session.nextReviewDate = v),
                                ),
                              ],
                            ),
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

class _SegmentedProgress extends StatelessWidget {
  final int active;
  final int total;
  const _SegmentedProgress({Key? key, required this.active, required this.total})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(total, (i) {
        Color color;
        if (i < active - 1) {
          color = PlcTheme.primary;
        } else if (i == active - 1) {
          color = PlcTheme.accentBlue;
        } else {
          color = PlcTheme.border;
        }
        return Expanded(
          child: Container(
            height: 5,
            margin: EdgeInsets.only(right: i == total - 1 ? 0 : 6),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        );
      }),
    );
  }
}
