import 'package:flutter/material.dart';

import '../plc_models.dart';
import '../plc_theme.dart';
import '../plc_validation.dart';
import '../plc_widgets.dart';

class _FocusOption {
  final String label;
  final String description;
  final IconData icon;
  final String slug;
  const _FocusOption(this.slug, this.label, this.description, this.icon);
}

class PlcStep3 extends StatefulWidget {
  final PlcSession session;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final VoidCallback onSaveDraft;

  const PlcStep3({
    Key? key,
    required this.session,
    required this.onNext,
    required this.onBack,
    required this.onSaveDraft,
  }) : super(key: key);

  @override
  State<PlcStep3> createState() => _PlcStep3State();
}

class _PlcStep3State extends State<PlcStep3> {
  static const List<_FocusOption> _options = [
    _FocusOption(
      'literacy',
      'Literacy & Language',
      'Reading comprehension, phonics, and creative writing strategies across various grade levels.',
      Icons.menu_book,
    ),
    _FocusOption(
      'numeracy',
      'Numeracy',
      'Mathematical reasoning, problem solving, and computational fluency in early and middle years.',
      Icons.calculate_outlined,
    ),
    _FocusOption(
      'diff_learning',
      'Differentiated Instruction',
      'Tailoring teaching methods to meet individual student needs and learning styles.',
      Icons.psychology_outlined,
    ),
    _FocusOption(
      'stem_integration',
      'STEM Integration',
      'Cross-curricular application of science, technology, engineering, and mathematics.',
      Icons.science_outlined,
    ),
    _FocusOption(
      'classroom_management',
      'Classroom Management',
      'Routines, behaviour support, and a positive, well-managed classroom environment.',
      Icons.manage_accounts_outlined,
    ),
    _FocusOption(
      'assessment',
      'Assessment Literacy',
      'Effective use of formative and summative data to inform instructional decisions.',
      Icons.bar_chart,
    ),
  ];

  void _toggle(String slug) {
    setState(() {
      final areas = widget.session.focusAreas;
      if (areas.contains(slug)) {
        areas.remove(slug);
      } else {
        if (areas.length >= PlcValidation.maxFocusAreas) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                  'You can select up to ${PlcValidation.maxFocusAreas} focus areas.'),
            ),
          );
          return;
        }
        areas.add(slug);
      }
    });
  }

  bool _validate() {
    final err = PlcValidation.validateFocusAreas(widget.session);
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
                    Align(
                      alignment: Alignment.topRight,
                      child: const PlcSyncBadge(),
                    ),
                    const SizedBox(height: 12),
                    const PlcStepHeader(
                        step: 3, total: 8, title: 'Focus Areas'),
                    const Text('Identify Core Competencies',
                        style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: PlcTheme.textDark)),
                    const SizedBox(height: 6),
                    const Text(
                      'Select the primary instructional focus areas for this PLC cycle. You may choose multiple categories that align with your departmental goals.',
                      style: PlcTheme.muted,
                    ),
                    const SizedBox(height: 18),
                    ..._options.map((opt) {
                      final selected =
                          widget.session.focusAreas.contains(opt.slug);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _FocusTile(
                          option: opt,
                          selected: selected,
                          onTap: () => _toggle(opt.slug),
                        ),
                      );
                    }).toList(),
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

class _FocusTile extends StatelessWidget {
  final _FocusOption option;
  final bool selected;
  final VoidCallback onTap;

  const _FocusTile({
    Key? key,
    required this.option,
    required this.selected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: PlcTheme.cardBackground,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? PlcTheme.primary : PlcTheme.border,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 38,
              width: 38,
              decoration: BoxDecoration(
                color: const Color(0xffE8EAF8),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(option.icon, color: PlcTheme.primary, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    option.label,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(option.description, style: PlcTheme.muted),
                ],
              ),
            ),
            const SizedBox(width: 10),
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
