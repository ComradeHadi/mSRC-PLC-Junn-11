import 'package:flutter/material.dart';

import '../plc_models.dart';
import '../plc_theme.dart';
import '../plc_validation.dart';
import '../plc_widgets.dart';

class PlcStep7 extends StatefulWidget {
  final PlcSession session;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final VoidCallback onSaveDraft;

  const PlcStep7({
    Key? key,
    required this.session,
    required this.onNext,
    required this.onBack,
    required this.onSaveDraft,
  }) : super(key: key);

  @override
  State<PlcStep7> createState() => _PlcStep7State();
}

class _PlcStep7State extends State<PlcStep7> {
  late TextEditingController _support;

  @override
  void initState() {
    super.initState();
    _support = TextEditingController(
      text: widget.session.sisoSupportProvided ?? '',
    );
  }

  @override
  void dispose() {
    _support.dispose();
    super.dispose();
  }

  bool _validate() {
    final err = PlcValidation.validateSiso(widget.session);
    if (err != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(err)));
      return false;
    }
    return true;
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
                        step: 7,
                        total: 8,
                        title: 'SISO Presence &\nSupport'),
                    PlcCard(
                      leftBarColor: PlcTheme.primary,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                height: 38,
                                width: 38,
                                decoration: BoxDecoration(
                                  color: const Color(0xffE8EAF8),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(Icons.assignment_ind,
                                    color: PlcTheme.primary, size: 22),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: const [
                                    Text('Was a SISO present?',
                                        style: TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w700)),
                                    SizedBox(height: 4),
                                    Text(
                                      'School Improvement Support Officer attendance',
                                      style: PlcTheme.muted,
                                    ),
                                  ],
                                ),
                              ),
                              Switch(
                                value: s.sisoPresent,
                                activeColor: Colors.white,
                                activeTrackColor: PlcTheme.primary,
                                onChanged: (v) =>
                                    setState(() => s.sisoPresent = v),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          const Text('Support Provided by SISO',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700)),
                          const SizedBox(height: 8),
                          PlcTextField(
                            controller: _support,
                            maxLines: 6,
                            hint:
                                'Describe the technical assistance, guidance, or feedback provided by the SISO during the session...',
                            onChanged: (v) =>
                                s.sisoSupportProvided = v,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    _Note(
                      icon: Icons.info,
                      iconColor: PlcTheme.teal,
                      bg: const Color(0xffEAF6F8),
                      text:
                          'SISO presence is vital for validating PLC activities and ensuring alignment with national standards.',
                    ),
                    const SizedBox(height: 10),
                    _Note(
                      icon: Icons.verified,
                      iconColor: PlcTheme.success,
                      bg: const Color(0xffE6FBF3),
                      text:
                          'Documentation of support helps in tracking school-level improvements and resource allocation.',
                    ),
                    const SizedBox(height: 14),
                    Align(
                      alignment: Alignment.center,
                      child: const PlcSyncBadge(),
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

class _Note extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color bg;
  final String text;

  const _Note({
    Key? key,
    required this.icon,
    required this.iconColor,
    required this.bg,
    required this.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: PlcTheme.body),
          ),
        ],
      ),
    );
  }
}
