import 'package:flutter/material.dart';

import '../plc_models.dart';
import '../plc_theme.dart';
import '../plc_widgets.dart';

class _Activity {
  final String label;
  final IconData icon;
  const _Activity(this.label, this.icon);
}

class PlcStep5 extends StatefulWidget {
  final PlcSession session;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final VoidCallback onSaveDraft;

  const PlcStep5({
    Key? key,
    required this.session,
    required this.onNext,
    required this.onBack,
    required this.onSaveDraft,
  }) : super(key: key);

  @override
  State<PlcStep5> createState() => _PlcStep5State();
}

class _PlcStep5State extends State<PlcStep5> {
  late TextEditingController _description;

  static const List<_Activity> _activities = [
    _Activity('Curriculum Review', Icons.menu_book_outlined),
    _Activity('Peer Observation & Feedback', Icons.groups_outlined),
    _Activity('Data Analysis (Assessment)', Icons.bar_chart),
    _Activity('Instructional Strategy Workshop', Icons.psychology_outlined),
  ];

  static const int _wordLimit = 500;

  @override
  void initState() {
    super.initState();
    _description = TextEditingController(
      text: widget.session.activityDescription ?? '',
    );
  }

  @override
  void dispose() {
    _description.dispose();
    super.dispose();
  }

  void _toggle(String label) {
    setState(() {
      if (widget.session.activityCategories.contains(label)) {
        widget.session.activityCategories.remove(label);
      } else {
        widget.session.activityCategories.add(label);
      }
    });
  }

  bool _validate() {
    if (widget.session.activityCategories.isEmpty) {
      _err('Select at least one activity that was performed.');
      return false;
    }
    if ((widget.session.activityDescription ?? '').trim().isEmpty) {
      _err('Activity description is required.');
      return false;
    }
    return true;
  }

  void _err(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  int _wordCount() {
    final text = _description.text.trim();
    if (text.isEmpty) return 0;
    return text.split(RegExp(r'\s+')).length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PlcTheme.background,
      appBar: const PlcGesAppBar(),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: PlcTheme.border),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: PlcTheme.success,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text('SYNC STATUS: ONLINE',
                                  style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.1)),
                            ],
                          ),
                          const Text('DRAFT SAVED 2M AGO',
                              style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: PlcTheme.textMuted,
                                  letterSpacing: 1.1)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('SECTION 05', style: PlcTheme.eyebrow),
                        Text('05/08',
                            style: TextStyle(
                                color: Color(0x55111827),
                                fontSize: 22,
                                fontWeight: FontWeight.w700)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text('Activities\nConducted',
                        style: PlcTheme.h1),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: const LinearProgressIndicator(
                        value: 5 / 8,
                        minHeight: 5,
                        backgroundColor: PlcTheme.border,
                        valueColor:
                            AlwaysStoppedAnimation(PlcTheme.primary),
                      ),
                    ),
                    const SizedBox(height: 18),
                    PlcCard(
                      leftBarColor: PlcTheme.primary,
                      color: PlcTheme.cardMuted,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('ACTIVITY CATEGORIZATION',
                              style: PlcTheme.label),
                          const SizedBox(height: 6),
                          const Text(
                              'Select all activities that were performed during this PLC session.',
                              style: PlcTheme.muted),
                          const SizedBox(height: 14),
                          ..._activities.map((a) {
                            final on = widget.session.activityCategories
                                .contains(a.label);
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: _ActivityRow(
                                  activity: a,
                                  selected: on,
                                  onTap: () => _toggle(a.label)),
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    PlcCard(
                      leftBarColor: PlcTheme.primary,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text('ACTIVITY DESCRIPTION', style: PlcTheme.label),
                              Text('REQUIRED',
                                  style: TextStyle(
                                      color: PlcTheme.teal,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.1)),
                            ],
                          ),
                          const SizedBox(height: 10),
                          PlcTextField(
                            controller: _description,
                            maxLines: 6,
                            hint:
                                'Provide a detailed narrative of the activities conducted, including specific topics covered, tools used, and the level of engagement from participants...',
                            onChanged: (v) {
                              widget.session.activityDescription = v;
                              setState(() {});
                            },
                          ),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              'WORD COUNT: ${_wordCount()} / $_wordLimit',
                              style: const TextStyle(
                                  color: PlcTheme.textMuted,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.1),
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

class _ActivityRow extends StatelessWidget {
  final _Activity activity;
  final bool selected;
  final VoidCallback onTap;

  const _ActivityRow({
    Key? key,
    required this.activity,
    required this.selected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: PlcTheme.cardBackground,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: PlcTheme.border),
        ),
        child: Row(
          children: [
            Icon(activity.icon, size: 20, color: PlcTheme.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                activity.label,
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w600),
              ),
            ),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? PlcTheme.primary : Colors.transparent,
                border: Border.all(
                  color: selected ? PlcTheme.primary : PlcTheme.border,
                  width: 2,
                ),
              ),
              child: selected
                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
