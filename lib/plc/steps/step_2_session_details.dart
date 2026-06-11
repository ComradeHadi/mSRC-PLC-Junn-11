import 'package:flutter/material.dart';

import '../plc_models.dart';
import '../plc_theme.dart';
import '../plc_widgets.dart';

class PlcStep2 extends StatefulWidget {
  final PlcSession session;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final VoidCallback onSaveDraft;

  const PlcStep2({
    Key? key,
    required this.session,
    required this.onNext,
    required this.onBack,
    required this.onSaveDraft,
  }) : super(key: key);

  @override
  State<PlcStep2> createState() => _PlcStep2State();
}

class _PlcStep2State extends State<PlcStep2> {
  late TextEditingController _facilitator;

  static const List<String> _topics = [
    'Phonics',
    'Reading Comprehension',
    'Numeracy Foundations',
    'Differentiated Instruction',
    'Formative Assessment',
    'Classroom Management',
    'STEM Integration',
    'Social-Emotional Learning',
    'Inclusive Education',
    'Curriculum Review',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    _facilitator = TextEditingController(
      text: widget.session.facilitatorName ?? '',
    );
  }

  @override
  void dispose() {
    _facilitator.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.session;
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
                    const PlcStepHeader(
                        step: 2, total: 8, title: 'Session Details'),
                    PlcCard(
                      leftBarColor: PlcTheme.teal,
                      color: PlcTheme.cardMuted,
                      child: const Text(
                        'Specify the core focus area of this session. This metadata is essential for regional tracking of teacher competency development.',
                        style: PlcTheme.body,
                      ),
                    ),
                    const SizedBox(height: 22),
                    const PlcFieldLabel('Session Topic'),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: const Color(0xffEDEFF4),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          hint: const Text('Select a Topic',
                              style: TextStyle(
                                  fontSize: 15, color: PlcTheme.textDark)),
                          value: _topics.contains(s.sessionTopic)
                              ? s.sessionTopic
                              : null,
                          icon: const Icon(Icons.keyboard_arrow_down),
                          style: const TextStyle(
                              fontSize: 15, color: PlcTheme.textDark),
                          items: _topics
                              .map((t) => DropdownMenuItem(
                                    value: t,
                                    child: Text(t),
                                  ))
                              .toList(),
                          onChanged: (v) =>
                              setState(() => s.sessionTopic = v),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const PlcFieldLabel('Session Facilitator Name'),
                    PlcTextField(
                      controller: _facilitator,
                      hint: 'Enter full name of facilitator',
                      onChanged: (v) => s.facilitatorName = v,
                    ),
                    const SizedBox(height: 22),
                    PlcCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Icon(Icons.verified,
                                  color: PlcTheme.teal, size: 26),
                            ],
                          ),
                          const SizedBox(height: 14),
                          const Text('Official NCP Alignment',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 6),
                          const Text(
                            'All topics are vetted against the National Core Programme.',
                            style: PlcTheme.muted,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [PlcTheme.primary, PlcTheme.primaryDark],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Need Support?',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700)),
                          const SizedBox(height: 6),
                          const Text(
                            'Contact your District Education Officer for login assistance.',
                            style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                                height: 1.4),
                          ),
                          const SizedBox(height: 14),
                          OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white24,
                              side:
                                  const BorderSide(color: Colors.transparent),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 18, vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text('Get Help',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600)),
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
              onNext: widget.onNext,
            ),
          ],
        ),
      ),
    );
  }
}
