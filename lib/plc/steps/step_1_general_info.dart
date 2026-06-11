import 'package:flutter/material.dart';

import '../plc_models.dart';
import '../plc_theme.dart';
import '../plc_validation.dart';
import '../plc_widgets.dart';

class PlcStep1 extends StatefulWidget {
  final PlcSession session;
  final VoidCallback onNext;
  final VoidCallback onSaveDraft;

  const PlcStep1({
    Key? key,
    required this.session,
    required this.onNext,
    required this.onSaveDraft,
  }) : super(key: key);

  @override
  State<PlcStep1> createState() => _PlcStep1State();
}

class _PlcStep1State extends State<PlcStep1> {
  late TextEditingController _sessionNumber;

  @override
  void initState() {
    super.initState();
    _sessionNumber = TextEditingController(
      text: widget.session.sessionNumber?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _sessionNumber.dispose();
    super.dispose();
  }

  bool _validate() {
    final err = PlcValidation.validateGeneralInfo(widget.session);
    if (err != null) {
      _err(err);
      return false;
    }
    return true;
  }

  void _err(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.session;
    return Scaffold(
      backgroundColor: PlcTheme.background,
      appBar: AppBar(
        backgroundColor: PlcTheme.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: PlcTheme.textDark),
        title: const Text(
          'New PLC Session - General Information',
          style: TextStyle(
            color: PlcTheme.textDark,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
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
                    const PlcStepHeader(step: 1, total: 8, title: 'General Info'),
                    PlcCard(
                      color: PlcTheme.cardMuted,
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Reporting Period Start',
                              style: TextStyle(
                                  fontWeight: FontWeight.w700, fontSize: 14)),
                          const SizedBox(height: 8),
                          PlcDateField(
                            value: s.reportingPeriodStart,
                            onPicked: (v) {
                              setState(() => s.reportingPeriodStart = v);
                            },
                          ),
                          const SizedBox(height: 18),
                          const Text('Reporting Period End',
                              style: TextStyle(
                                  fontWeight: FontWeight.w700, fontSize: 14)),
                          const SizedBox(height: 8),
                          PlcDateField(
                            value: s.reportingPeriodEnd,
                            onPicked: (v) {
                              setState(() => s.reportingPeriodEnd = v);
                            },
                          ),
                          const SizedBox(height: 18),
                          const Text('Session Number',
                              style: TextStyle(
                                  fontWeight: FontWeight.w700, fontSize: 14)),
                          const SizedBox(height: 8),
                          PlcIntField(
                            controller: _sessionNumber,
                            onChanged: (v) => s.sessionNumber = v,
                          ),
                          const SizedBox(height: 18),
                          const Text('Session Date',
                              style: TextStyle(
                                  fontWeight: FontWeight.w700, fontSize: 14)),
                          const SizedBox(height: 8),
                          PlcDateField(
                            value: s.sessionDate,
                            onPicked: (v) {
                              setState(() => s.sessionDate = v);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            PlcStepFooter(
              onSaveDraft: widget.onSaveDraft,
              onNext: () {
                if (_validate()) widget.onNext();
              },
              nextLabel: 'Next',
            ),
          ],
        ),
      ),
    );
  }
}
