import 'package:flutter/material.dart';

import '../plc_models.dart';
import '../plc_theme.dart';
import '../plc_validation.dart';
import '../plc_widgets.dart';

class PlcStep8 extends StatefulWidget {
  final PlcSession session;
  final VoidCallback onBack;
  final VoidCallback onSaveDraft;
  final Future<void> Function() onSubmit;
  final bool submitting;

  const PlcStep8({
    Key? key,
    required this.session,
    required this.onBack,
    required this.onSaveDraft,
    required this.onSubmit,
    required this.submitting,
  }) : super(key: key);

  @override
  State<PlcStep8> createState() => _PlcStep8State();
}

class _PlcStep8State extends State<PlcStep8> {
  late TextEditingController _evidence;
  late TextEditingController _support;

  @override
  void initState() {
    super.initState();
    _evidence = TextEditingController(
      text: widget.session.implementationEvidence ?? '',
    );
    _support = TextEditingController(
      text: widget.session.supportNeeded ?? '',
    );
  }

  @override
  void dispose() {
    _evidence.dispose();
    _support.dispose();
    super.dispose();
  }

  bool _validate() {
    final err = PlcValidation.validateImplementation(widget.session);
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
      appBar: AppBar(
        backgroundColor: PlcTheme.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: PlcTheme.textDark),
          onPressed: widget.submitting ? null : widget.onBack,
        ),
        title: const Text(
          'Step 8: Implementation',
          style: TextStyle(
            color: PlcTheme.textDark,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: List.generate(8, (i) {
                        final active = i == 7;
                        return Padding(
                          padding: EdgeInsets.only(right: i == 7 ? 0 : 6),
                          child: Container(
                            width: active ? 16 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: active
                                  ? PlcTheme.primary
                                  : PlcTheme.border,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Implementation Status & Evidence',
                      style: PlcTheme.h2,
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Log the final outcomes and required follow-ups for this session.',
                      style: PlcTheme.muted,
                    ),
                    const SizedBox(height: 18),
                    const PlcFieldLabel('Implementation Status'),
                    _StatusOption(
                      label: 'Not Started',
                      value: ImplementationStatus.notStarted,
                      groupValue: s.implementationStatus,
                      onChanged: (v) =>
                          setState(() => s.implementationStatus = v),
                    ),
                    const SizedBox(height: 8),
                    _StatusOption(
                      label: 'Partial',
                      value: ImplementationStatus.partial,
                      groupValue: s.implementationStatus,
                      onChanged: (v) =>
                          setState(() => s.implementationStatus = v),
                    ),
                    const SizedBox(height: 8),
                    _StatusOption(
                      label: 'Fully Implemented',
                      value: ImplementationStatus.fullyImplemented,
                      groupValue: s.implementationStatus,
                      onChanged: (v) =>
                          setState(() => s.implementationStatus = v),
                    ),
                    const SizedBox(height: 22),
                    const PlcFieldLabel('Implementation Evidence'),
                    PlcTextField(
                      controller: _evidence,
                      maxLines: 4,
                      hint: 'Describe the tangible evidence collected...',
                      onChanged: (v) => s.implementationEvidence = v,
                    ),
                    const SizedBox(height: 18),
                    const PlcFieldLabel('Support Needed'),
                    PlcTextField(
                      controller: _support,
                      maxLines: 4,
                      hint: 'Detail any further assistance or resources required...',
                      onChanged: (v) => s.supportNeeded = v,
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xffEAF6F8),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Icon(Icons.info_outline, color: PlcTheme.teal),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'On submit, the entire session is sent to the dashboard. If the network fails the draft is kept locally with status = failed and you can retry from the History screen.',
                              style: PlcTheme.body,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: widget.submitting
                            ? null
                            : () async {
                                if (_validate()) {
                                  await widget.onSubmit();
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: PlcTheme.primary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: widget.submitting
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text(
                                'Submit PLC Session',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: widget.submitting ? null : widget.onSaveDraft,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: PlcTheme.accentLight,
                          foregroundColor: PlcTheme.primary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        icon: const Icon(Icons.save_outlined, size: 18),
                        label: const Text(
                          'Save Draft',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusOption extends StatelessWidget {
  final String label;
  final String value;
  final String? groupValue;
  final ValueChanged<String> onChanged;

  const _StatusOption({
    Key? key,
    required this.label,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final selected = groupValue == value;
    return InkWell(
      onTap: () => onChanged(value),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: PlcTheme.cardBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? PlcTheme.primary : PlcTheme.border,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? PlcTheme.primary : PlcTheme.border,
                  width: 2,
                ),
              ),
              child: selected
                  ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: PlcTheme.primary,
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(
                  fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
