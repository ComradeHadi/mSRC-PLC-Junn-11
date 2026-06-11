import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'plc_theme.dart';

/// Branded app bar matching the mock-up: navy background, white school name,
/// optional sync icon on the right.
class PlcGesAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onSyncTap;

  const PlcGesAppBar({
    Key? key,
    this.title = 'Ghana Education Service',
    this.subtitle = 'Professional Learning Community',
    this.onSyncTap,
  }) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: PlcTheme.primary,
      elevation: 0,
      automaticallyImplyLeading: false,
      toolbarHeight: 72,
      titleSpacing: 16,
      title: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: Image.asset('assets/images/app_icon.png'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onSyncTap,
            icon: const Icon(Icons.sync_alt, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

/// Eyebrow + headline + thin progress bar used at the top of every step page.
class PlcStepHeader extends StatelessWidget {
  final int step;
  final int total;
  final String title;

  const PlcStepHeader({
    Key? key,
    required this.step,
    required this.total,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final pct = (step / total * 100).round();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'STEP ${step.toString().padLeft(2, '0')} OF ${total.toString().padLeft(2, '0')}',
              style: PlcTheme.eyebrow,
            ),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Text(title, style: PlcTheme.h1),
            ),
            const SizedBox(width: 8),
            Text(
              '$pct%',
              style: TextStyle(
                color: PlcTheme.primary.withOpacity(0.35),
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: step / total,
            minHeight: 6,
            backgroundColor: PlcTheme.border,
            valueColor: const AlwaysStoppedAnimation(PlcTheme.primary),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

/// White rounded card used for grouping form sections.
class PlcCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final Color? color;
  final Color? leftBarColor;

  const PlcCard({
    Key? key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.color,
    this.leftBarColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color ?? PlcTheme.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: PlcTheme.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: leftBarColor != null
          ? IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 4,
                    decoration: BoxDecoration(
                      color: leftBarColor,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(14),
                        bottomLeft: Radius.circular(14),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(padding: padding, child: child),
                  ),
                ],
              ),
            )
          : Padding(padding: padding, child: child),
    );
  }
}

/// Field label rendered in caps above an input.
class PlcFieldLabel extends StatelessWidget {
  final String text;
  final String? trailing;
  const PlcFieldLabel(this.text, {Key? key, this.trailing}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text.toUpperCase(), style: PlcTheme.label),
          if (trailing != null)
            Text(
              trailing!.toUpperCase(),
              style: TextStyle(
                color: PlcTheme.teal,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
        ],
      ),
    );
  }
}

/// Standard-styled text field used across all steps.
class PlcTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final TextInputType keyboardType;
  final int maxLines;
  final int? maxLength;
  final ValueChanged<String>? onChanged;
  final List<TextInputFormatter>? inputFormatters;

  const PlcTextField({
    Key? key,
    required this.controller,
    this.hint = '',
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.maxLength,
    this.onChanged,
    this.inputFormatters,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      maxLength: maxLength,
      onChanged: onChanged,
      inputFormatters: inputFormatters,
      style: const TextStyle(fontSize: 15, color: PlcTheme.textDark),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: PlcTheme.textMuted, fontSize: 15),
        filled: true,
        fillColor: const Color(0xffEDEFF4),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        counterText: '',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

/// Simple int input that clamps to non-negative numbers.
class PlcIntField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<int>? onChanged;

  const PlcIntField({Key? key, required this.controller, this.onChanged})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PlcTextField(
      controller: controller,
      keyboardType: TextInputType.number,
      hint: '0',
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: (v) {
        if (onChanged != null) onChanged!(int.tryParse(v) ?? 0);
      },
    );
  }
}

/// Date picker that shows mm/dd/yyyy as a tappable, read-only field.
class PlcDateField extends StatelessWidget {
  /// ISO yyyy-MM-dd value, or null when unset.
  final String? value;
  final ValueChanged<String> onPicked;
  final String? hint;

  const PlcDateField({
    Key? key,
    required this.value,
    required this.onPicked,
    this.hint,
  }) : super(key: key);

  String _display() {
    if (value == null || value!.isEmpty) return hint ?? 'mm/dd/yyyy';
    final parts = value!.split('-');
    if (parts.length != 3) return value!;
    return '${parts[1]}/${parts[2]}/${parts[0]}';
  }

  Future<void> _pick(BuildContext context) async {
    final initial = DateTime.tryParse(value ?? '') ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      final iso =
          '${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      onPicked(iso);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasValue = value != null && value!.isNotEmpty;
    return InkWell(
      onTap: () => _pick(context),
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xffEDEFF4),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                _display(),
                style: TextStyle(
                  fontSize: 15,
                  color: hasValue ? PlcTheme.textDark : PlcTheme.textMuted,
                ),
              ),
            ),
            const Icon(Icons.calendar_today_outlined,
                size: 20, color: PlcTheme.textMuted),
          ],
        ),
      ),
    );
  }
}

/// Bottom-bar action row: Back / Save Draft / Next Step or Submit.
class PlcStepFooter extends StatelessWidget {
  final VoidCallback? onBack;
  final VoidCallback? onSaveDraft;
  final VoidCallback? onNext;
  final String nextLabel;
  final bool primary;

  const PlcStepFooter({
    Key? key,
    this.onBack,
    this.onSaveDraft,
    this.onNext,
    this.nextLabel = 'Next Step',
    this.primary = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                if (onBack != null)
                  Expanded(
                    flex: 1,
                    child: OutlinedButton.icon(
                      onPressed: onBack,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(color: PlcTheme.border),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        backgroundColor: const Color(0xffEEF1F8),
                      ),
                      icon: const Icon(Icons.arrow_back,
                          color: PlcTheme.primary, size: 18),
                      label: const Text('Back',
                          style: TextStyle(
                              color: PlcTheme.primary,
                              fontWeight: FontWeight.w600)),
                    ),
                  ),
                if (onBack != null) const SizedBox(width: 10),
                if (onNext != null)
                  Expanded(
                    flex: onBack != null ? 2 : 3,
                    child: ElevatedButton.icon(
                      onPressed: onNext,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: primary
                            ? PlcTheme.primaryDark
                            : PlcTheme.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: const SizedBox.shrink(),
                      label: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(nextLabel,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w700, fontSize: 15)),
                          const SizedBox(width: 8),
                          const Icon(Icons.arrow_forward, size: 18),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            if (onSaveDraft != null) ...[
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: onSaveDraft,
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
          ],
        ),
      ),
    );
  }
}

/// "Sync status" banner shown at the top of step pages once a draft has been
/// persisted at least once.
class PlcSyncBadge extends StatelessWidget {
  final bool online;
  final String text;

  const PlcSyncBadge({
    Key? key,
    this.online = true,
    this.text = 'CHANGES SAVED LOCALLY',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: online ? PlcTheme.success : PlcTheme.warning,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              color: PlcTheme.textDark,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}
